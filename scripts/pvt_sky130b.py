#!/usr/bin/env python3
"""LC-VCO SKY130B • Python 3.9+ / ngspice. Input: Xschem pftv_tb.spice.
python3 pvt_sky130b.py
python3 pvt_sky130b.py --pvt --vctrl 0.65 0.1 1.2
python3 pvt_sky130b.py --pvt --full
Uses the netlist directory as working directory. Original files remain unchanged.
"""
import argparse
import csv
import itertools
import math
from pathlib import Path
import re
import shutil
import subprocess
from datetime import datetime

# Điểm đầu tiên là nominal. Đây là dải khảo sát đề xuất.
PROCESSES = ['tt', 'ss', 'ff', 'sf', 'fs']
SUPPLIES = [0.8, 0.72, 0.88]
TEMPS = [27, -40, 125]
MIN_SWING = 0.05  # Vpp, chỉ để loại nhiễu số
FIELDS = 'case process VDD_V temp_C VCTRL_V status f_GHz Vpp_V P_uW startup_ns note'.split()


def prepare(src):
    # Chỉ sửa bản sao trong RAM. Giữ nguyên X1, tải, thư viện và .subckt.
    def once(pattern, replacement, name):
        nonlocal src
        src, count = re.subn(pattern, replacement, src, flags=re.I | re.M)
        if count != 1:
            raise ValueError(f'Cần đúng một {name}, tìm thấy {count}. Kiểm tra netlist pftv_tb.')
    once(r'^[ \t]*\.control\b[\s\S]*?^[ \t]*\.endc\b[^\n]*', '', '.control ... .endc')
    once(r'^[ \t]*\.end[ \t]*(?:\$[^\n]*)?$', '', '.end')
    once(r'^[ \t]*V2[ \t]+(\S+)[ \t]+0[ \t]+pwl[ \t]*\([ \t]*0\s+0\s+1p\s+[\d.e+-]+\s*\)[^\n]*$',
         r'V2 \1 0 PWL(0 0 1p @SUPPLY@)', 'V2 ... 0 PWL(0 0 1p 0.8)')
    once(r'^[ \t]*VCTRL[ \t]+(\S+)[ \t]+0[ \t]+(?:DC[ \t]+)?[\d.e+-]+[ \t]*$',
         r'VCTRL \1 0 @CTRL@', 'VCTRL ... 0 0.65')
    once(r'^[ \t]*(\.lib[ \t]+[^\n]*?sky130\.lib\.spice["\x27]?)[ \t]+\S+[ \t]*$',
         r'\1 @PROC@', '.lib ...sky130.lib.spice tt')
    src = re.sub(r'(?im)^[ \t]*\.temp\b[^\n]*', '', src)
    if re.search(r'(?im)^[ \t]*\.(?:control|tran|ac|dc|op|save|meas(?:ure)?)\b', src):
        raise ValueError('Có lệnh phân tích khác bên ngoài khối .control.')
    # Nhận diện nút qua Cload_p và Cload_n, ngay cả khi Xschem đổi net3, net4.
    nodes = []
    for side in ['p', 'n']:
        caps = re.findall(r'(?im)^[ \t]*cload_'+side+r'[ \t]+(\S+)[ \t]+(\S+)', src)
        if len(caps) != 1 or caps[0].count('0') != 1:
            raise ValueError(f'Kiểm tra Cload_{side} và mass 0.')
        nodes.append(next(x for x in caps[0] if x != '0'))
    if nodes[0].lower() == nodes[1].lower():
        raise ValueError('Hai tải chung một nút.')
    return src.rstrip(), nodes


def render(body, nodes, point, stop, wave):
    proc, supply, temp, ctrl = point
    p, n = nodes
    text = body.replace('@PROC@', proc).replace('@SUPPLY@', str(supply)).replace('@CTRL@', str(ctrl))
    a, b, c = stop-30, stop-20, stop-10
    # Cửa sổ gốc tại stop=90: 60 ns, 70–80 ns, 70–90 ns.
    export = f'set wr_singlescale\nwrdata {wave} vdiff i(V2)' if wave else ''
    return text + f"""
Ikick {p} {n} PULSE(0 10u 10p 1p 1p 100p)
.temp {temp}
.control
set noaskquit
set numdgt=12
set measdgt=12
save v({p}) v({n}) i(V2)
tran 1p {stop}n
let vdiff = v({p}) - v({n})
let vabs = abs(vdiff)
meas tran pv_ass MAX vabs FROM={b}n TO={c}n
let vthreshold = 0.9*pv_ass
meas tran pv_start WHEN vabs=$&vthreshold RISE=1
meas tran pv_max MAX vdiff FROM={b}n TO={stop}n
meas tran pv_min MIN vdiff FROM={b}n TO={stop}n
meas tran pv_avg AVG i(V2) FROM={b}n TO={stop}n
meas tran pv_t20 TRIG vdiff VAL=0 RISE=1 TD={a}n TARG vdiff VAL=0 RISE=21 TD={a}n
meas tran pv_last MAX vabs FROM={c}n TO={stop}n
meas tran pv_t10 TRIG vdiff VAL=0 RISE=1 TD={c}n TARG vdiff VAL=0 RISE=11 TD={c}n
let pv_end = time[length(time)-1]
print pv_end
{export}
quit
.endc
.end
"""


def measure(log, code, supply, stop):
    vals = {key: float(v) for key, v in re.findall(
        r'(?im)^(?:stdout )?[ \t]*pv_(\w+)\s*=\s*([-+.0-9Ee]+)', log)}
    if (code or re.search(r'(?i)simulation\(s\) aborted|timestep too small|fatal error|simulation interrupted', log)
            or vals.get('end', 0) < (stop-0.001)*1e-9 or not all(map(math.isfinite, vals.values()))
            or not set('max min ass avg last'.split()) <= vals.keys()):
        return dict(status='ERROR', note='Xem log và kiểm tra transient.')
    pp = vals['max'] - vals['min']
    power = -supply * vals['avg'] * 1e6
    out = dict(Vpp_V=round(pp, 6), P_uW=round(power, 4))
    if pp < MIN_SWING or min(vals.get(k, 0) for k in ['t20', 't10', 'ass', 'start']) <= 0:
        return dict(out, status='CHECK_OSC', note='Biên độ nhỏ hoặc thiếu crossing. Kiểm tra sóng.')
    f = 20e-9 / vals['t20']
    start = vals['start'] * 1e9
    out.update(f_GHz=round(f, 8), startup_ns=round(start, 5))
    if abs(vals['last']/vals['ass']-1) > .05 or abs(10e-9/vals['t10']/f-1) > .01 or start > stop-30:
        return dict(out, status='CHECK_SETTLING', note='Tăng --stop-ns, kiểm tra dạng sóng.')
    if power <= 0:
        return dict(out, status='CHECK_POWER', note='Kiểm tra cực nguồn V2.')
    flags = []
    if start > 50:
        flags.append('startup > 50 ns')
    if power > 1500:
        flags.append('power > 1.5 mW')
    return dict(out, status='OK', note=', '.join(flags))


def summarize(rows, total, folder):
    valid = [r for r in rows if r['status']=='OK']
    lines = [f"Đã chạy {len(rows)}/{total}. Đo hợp lệ {len(valid)}. OK chỉ nói về phép đo.",
             f"Điểm hợp lệ vượt 50 ns hoặc 1.5 mW: {sum(bool(r['note']) for r in valid)}"]
    for field in ['startup_ns','P_uW','Vpp_V','f_GHz']:
        if valid:
            for fn in [min, max]:
                r = fn(valid, key=lambda x: x[field])
                lines.append(f"{fn.__name__} {field} = {r[field]} | {r['case']} "
                             f"{r['process']} {r['VDD_V']} V {r['temp_C']} °C VCTRL={r['VCTRL_V']} V")
    # Chỉ tính khoảng chung khi toàn bộ điểm đều có kết quả và quét >=2 VCTRL.
    if len(valid) == total and len(set(r['VCTRL_V'] for r in rows)) > 1:
        groups = {}
        for r in valid:
            key = (r['process'], r['VDD_V'], r['temp_C'])
            groups.setdefault(key, []).append(r['f_GHz'])
        lo = max(min(g) for g in groups.values())
        hi = min(max(g) for g in groups.values())
        lines.append('Ước lượng từ các điểm quét, giả sử chỉnh tần liên tục và có thể đổi VCTRL theo PVT.')
        lines.append(f'Khoảng chung (GHz): {lo} ... {hi}' if lo <= hi else 'Không có khoảng chung.')
        lines.append(f'Bao phủ 2.400 GHz: {lo <= 2.4 <= hi}. Bao phủ 2.35–2.55 GHz: {lo <= 2.35 and hi >= 2.55}.')
    else:
        lines.append('Không tính dải chung khi thiếu phép đo hợp lệ hoặc chỉ có một VCTRL.')
    report = '\n'.join(lines)
    print(report)
    (folder/'summary.txt').write_text(report+'\n', encoding='utf-8')


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('netlist', nargs='?', type=Path, default=Path.home()/'.xschem/simulations/pftv_tb.spice')
    ap.add_argument('--pvt', action='store_true', help='5 process × 3 VDD × 3 nhiệt độ')
    ap.add_argument('--corner', choices=PROCESSES)
    ap.add_argument('--vdd', type=float)
    ap.add_argument('--temp', type=float)
    choice = ap.add_mutually_exclusive_group()
    choice.add_argument('--vctrl', nargs='+', type=float)
    choice.add_argument('--full', action='store_true', help='23 điểm VCTRL từ 0.10 đến 1.20 V')
    ap.add_argument('--stop-ns', type=int, default=90)
    ap.add_argument('--wave', action='store_true', help='Giữ dạng sóng, chỉ nên dùng cho một vài điểm.')
    ap.add_argument('--dry-run', action='store_true', help='Chỉ sinh netlist đầu tiên.')
    args = ap.parse_args()
    if args.pvt and any(x is not None for x in (args.corner, args.vdd, args.temp)):
        ap.error('Dùng --pvt hoặc chỉ định một điểm.')
    if args.stop_ns < 60:
        ap.error('--stop-ns cần ít nhất 60 ns.')
    path = args.netlist.expanduser().resolve()
    root = path.parent
    body, nodes = prepare(path.read_text(encoding='utf-8-sig'))
    controls = [i/100 for i in range(10,121,5)] if args.full else args.vctrl or [.65]
    grid = (PROCESSES, SUPPLIES, TEMPS) if args.pvt else (
        [args.corner or 'tt'], [.8 if args.vdd is None else args.vdd], [27 if args.temp is None else args.temp])
    points = list(itertools.product(*grid, controls))
    if not args.dry_run and not shutil.which('ngspice'):
        ap.error('Không thấy ngspice trong PATH.')
    folder = root / datetime.now().strftime('pvt_%Y%m%d_%H%M%S_%f')
    folder.mkdir()
    print(f'{len(points)} điểm, VP/VN theo tải: {nodes}. Kết quả: {folder}', flush=True)
    rows = []
    with (folder/'results.csv').open('w', encoding='utf-8-sig', newline='') as stream:
        writer = csv.DictWriter(stream, fieldnames=FIELDS)
        writer.writeheader()
        for i, point in enumerate(points, 1):
            tag = f'case_{i:04d}'
            rel = folder.name + '/' + tag
            deck = rel + '.spice'
            (root/deck).write_text(render(body, nodes, point, args.stop_ns, rel+'.dat' if args.wave else ''), encoding='utf-8')
            if args.dry_run:
                print(root/deck)
                return
            print(f'[{i}/{len(points)}] {tag} {point}', flush=True)
            proc = subprocess.run(['ngspice','-b',deck], cwd=root, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            (root/(rel+'.log')).write_bytes(proc.stdout)
            result = measure(proc.stdout.decode(errors='replace'), proc.returncode, point[1], args.stop_ns)
            row = dict(zip(FIELDS[:5], (tag, *point)), **result)
            rows.append(row)
            writer.writerow(row)
            stream.flush()
            print(result, flush=True)
            if i == 1 and result['status']=='ERROR':
                print('Kiểm tra case_0001.log trước khi chạy tiếp.')
                break
    summarize(rows, len(points), folder)
    return int(any(r['status']!='OK' for r in rows))


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except (ValueError, OSError) as exc:
        raise SystemExit(str(exc))
