v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -280 -180 -230 -180 {lab=VN}
N -370 -180 -320 -180 {lab=VP}
N -320 -180 -190 -240 {lab=VP}
N -410 -240 -280 -180 {lab=VN}
N -410 -150 -410 -120 {lab=TAIL}
N -410 -120 -190 -120 {lab=TAIL}
N -190 -150 -190 -120 {lab=TAIL}
N -300 -120 -300 -110 {lab=TAIL}
N -190 -270 -190 -240 {lab=VP}
N -190 -240 -190 -220 {lab=VP}
N -190 -220 -190 -210 {lab=VP}
N -190 -360 -190 -330 {lab=VP}
N -410 -270 -410 -240 {lab=VN}
N -410 -240 -410 -210 {lab=VN}
N -300 -80 -300 -50 {lab=0}
N -490 -180 -410 -180 {lab=0}
N -490 -180 -490 -50 {lab=0}
N -190 -180 -110 -180 {lab=0}
N -110 -180 -110 -50 {lab=0}
N -300 -50 -110 -50 {lab=0}
N -190 -370 -190 -360 {lab=VP}
N -410 -370 -410 -360 {lab=VN}
N -190 -330 -190 -270 {lab=VP}
N -410 -360 -410 -270 {lab=VN}
N -570 -240 -410 -240 {lab=VN}
N -570 -240 -570 -170 {lab=VN}
N -570 -110 -570 0 {lab=#net1}
N -190 -240 -30 -240 {lab=VP}
N -30 -240 -30 -170 {lab=VP}
N -30 -110 -30 0 {lab=#net1}
N -570 0 -570 10 {lab=#net1}
N -570 10 -300 10 {lab=#net1}
N -300 10 -30 10 {lab=#net1}
N -30 0 -30 10 {lab=#net1}
N -110 -120 -70 -120 {lab=0}
N -530 -120 -490 -120 {lab=0}
N -780 -80 -780 -50 {lab=0}
N -800 -140 -800 -50 {lab=0}
N -800 -50 -780 -50 {lab=0}
N -740 -110 -740 -80 {lab=#net2}
N -780 -110 -740 -110 {lab=#net2}
N -780 -50 -490 -50 {lab=0}
N -710 -60 -710 -50 {lab=0}
N -490 -50 -490 -20 {lab=0}
N -490 -20 -360 -20 {lab=0}
N -360 -50 -360 -20 {lab=0}
N -360 -50 -300 -50 {lab=0}
N -440 -80 -340 -80 {lab=VBIAS}
N -680 -80 -440 -80 {lab=VBIAS}
N -760 -550 -410 -550 {lab=VDD}
N -780 -550 -760 -550 {lab=VDD}
N -780 -210 -780 -110 {lab=#net2}
N -800 -240 -800 -140 {lab=0}
N -780 -550 -780 -270 {lab=VDD}
N -130 -270 -130 -180 {lab=0}
N -130 -290 -130 -270 {lab=0}
N -470 -330 -470 -310 {lab=VN}
N -470 -250 -470 -180 {lab=0}
N -130 -370 -130 -350 {lab=VP}
N -470 -370 -410 -370 {lab=VN}
N -470 -370 -470 -330 {lab=VN}
N -440 -330 -300 -330 {lab=0}
N -410 -370 -360 -370 {lab=VN}
N -240 -370 -190 -370 {lab=VP}
N -110 -180 -10 -180 {lab=0}
N 30 -170 30 10 {lab=#net1}
N -30 10 30 10 {lab=#net1}
N -30 -240 30 -240 {lab=VP}
N 30 -240 30 -230 {lab=VP}
N -630 -240 -630 -230 {lab=VN}
N -630 -240 -570 -240 {lab=VN}
N -590 -180 -490 -180 {lab=0}
N -630 -170 -630 10 {lab=#net1}
N -630 10 -570 10 {lab=#net1}
N -410 -270 -330 -270 {lab=VN}
N -270 -270 -190 -270 {lab=VP}
N -930 -500 -890 -500 {lab=0}
N -930 -500 -930 -440 {lab=0}
N -930 -440 -890 -440 {lab=0}
N -890 -340 -890 -310 {lab=0}
N -440 -610 -440 -330 {lab=0}
N -440 -610 -300 -610 {lab=0}
N -410 -550 -300 -550 {lab=VDD}
N -190 -370 -130 -370 {lab=VP}
N -300 -550 -300 -410 {lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} -390 -180 0 1 {name=M1
W=126
L=0.24
nf=60 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -210 -180 0 0 {name=M2
W=126
L=0.24
nf=60 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -320 -80 0 0 {name=M3
W = 120
L=0.6
nf=50 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/cap_var_lvt.sym} -570 -140 0 1 {name=C4 model=cap_var_lvt W=1 L=0.2 VM=10 spiceprefix=X}
C {sky130_fd_pr/cap_var_lvt.sym} -30 -140 0 0 {name=C5 model=cap_var_lvt W=1 L=0.2 VM=10 spiceprefix=X}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -760 -80 0 1 {name=M6
W=1
L=0.2
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/res_high_po_0p35.sym} -780 -240 0 0 {name=R1
L=5.4
model=res_high_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} -710 -80 3 0 {name=R2
L=0.2
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} -440 -50 0 0 {name=C6 model=cap_mim_m3_1 W=8 L=0.2 MF=15 spiceprefix=X}
C {code.sym} 330 -640 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {capa.sym} -470 -280 0 0 {name=C1
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -130 -320 0 0 {name=C3
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} -300 -580 2 0 {name=V2 value=0.8 savecurrent=false}
C {vsource.sym} -300 -20 2 0 {name=V3 value=0.65 savecurrent=false}
C {gnd.sym} -250 -50 0 0 {name=l1 lab=0}
C {gnd.sym} -300 -610 2 0 {name=l2 lab=0}
C {sky130_fd_pr/ind_center_tap.sym} -300 -370 0 0 {name=X1
model=sky130_fd_pr__ind_05_125}
C {sky130_fd_pr/cap_var_hvt.sym} 30 -200 0 0 {name=C2 model=cap_var_hvt W=3 L=0.2 VM=7 spiceprefix=X}
C {sky130_fd_pr/cap_var_hvt.sym} -630 -200 0 1 {name=C7 model=cap_var_hvt W=3 L=0.2 VM=7 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} -300 -270 3 0 {name=C8 model=cap_mim_m3_1 W=4 L=2 MF=12 spiceprefix=X}
C {code_shown.sym} 150 -510 0 0 {name=s2 only_toplevel=false value=".param IPX=0
.param IPT=0
.param TP=110n

* ISF injection sources
Icross TAIL VP PULSE(0 \{IPX\} \{TP\} 1p 1p 2p 1u)
Itail 0 TAIL PULSE(0 \{IPT\} \{TP\} 1p 1p 2p 1u)

* Cross MOSFET testbench
Vxd DX 0 DC 0 AC 1
Vxg GX 0 DC 0
Vxs SX 0 DC 0
Hcross MONX 0 Vxd 1

* Tail MOSFET testbench
Vtd DT 0 DC 0 AC 1
Vtg GT 0 DC 0
Htail MONT 0 Vtd 1

.control

set numdgt=15
set measdgt=15
set sqrnoise

setplot const

* ==========================================
* 1. INITIALIZATION
* ==========================================

let npts = 12
let idx = 0
let qinj = 1.5e-15

let kb = 1.380649e-23
let tempk = 300
let df = 1e6

let lind = 6.78e-9
let rs_ind = 6.7
let rp_var = 3000

let phase_vec = vector(12)

let h_cross = vector(12)
let h_tail = vector(12)
let h_diff = vector(12)

let vp_vec = vector(12)
let vn_vec = vector(12)
let tail_vec = vector(12)
let bias_vec = vector(12)

let sw_cross = vector(12)
let sf_cross = vector(12)

let sw_tail = vector(12)
let sf_tail = vector(12)

* ==========================================
* 2. REFERENCE SIMULATION
* ==========================================

alterparam IPX = 0
alterparam IPT = 0
reset

tran 0.5p 150n 0 0.5p

let vd = v(vp)-v(vn)

meas tran t10 TRIG vd VAL=0 TD=100n RISE=1 TARG vd VAL=0 TD=100n RISE=11

let const.tper = t10/10
let const.fosc = 10/t10

* Relative time in ps

let trel0 = (time-110n)*1e12
let trel = (time-140n)*1e12

meas tran tzero FIND trel0 WHEN vd=0 TD=110n RISE=1

meas tran tref FIND trel WHEN vd=0 TD=140n RISE=1

let const.tstart = 110n+tzero*1e-12
let const.treference = tref
let const.tcheck = 140n+tref*1e-12-const.tper/2

* Output swing

meas tran vmax MAX vd from=100n to=150n
meas tran vmin MIN vd from=100n to=150n

let const.vpp = vmax-vmin

* DC power consumption

let pinst = -v(vdd)*i(V2)
meas tran pavg AVG pinst from=100n to=150n

let const.pdc = pavg

* ==========================================
* 3. SAMPLE MOSFET OPERATING POINTS
* ==========================================

let k = 0

repeat 12

    let ts = const.tstart+k*const.tper/const.npts

    meas tran vps FIND v(vp) AT=$&ts
    meas tran vns FIND v(vn) AT=$&ts
    meas tran vts FIND v(tail) AT=$&ts
    meas tran vbs FIND v(vbias) AT=$&ts

    let const.vp_vec[k] = vps
    let const.vn_vec[k] = vns
    let const.tail_vec[k] = vts
    let const.bias_vec[k] = vbs

    let const.phase_vec[k] = 360*k/const.npts

    let k = k+1

end

destroy $curplot
setplot const

* ==========================================
* 4. CROSS-COUPLED ISF
* ==========================================

let idx = 0

repeat 12

    let progress = idx+1
    echo CROSS ISF $&progress of $&npts

    let tdelay = tstart+idx*tper/npts-2e-12

    alterparam IPX = 0.0005
    alterparam IPT = 0
    alterparam TP = $&tdelay

    reset

    tran 0.5p 150n 0 0.5p

    let vd = v(vp)-v(vn)
    let trel = (time-140n)*1e12
    let tc = const.tcheck

    meas tran tnew FIND trel WHEN vd=0 TD=$&tc RISE=1

    let delta_t = (tnew-const.treference)*1e-12

    let delta_phi = -2*pi*const.fosc*delta_t

    let k = const.idx

    let const.h_cross[k] = delta_phi/const.qinj

    destroy $curplot
    setplot const

    let idx = idx+1

end

* ==========================================
* 5. TAIL ISF
* ==========================================

let idx = 0

repeat 12

    let progress = idx+1
    echo TAIL ISF $&progress of $&npts

    let tdelay = tstart+idx*tper/npts-2e-12

    alterparam IPX = 0
    alterparam IPT = 0.0005
    alterparam TP = $&tdelay

    reset

    tran 0.5p 150n 0 0.5p

    let vd = v(vp)-v(vn)
    let trel = (time-140n)*1e12
    let tc = const.tcheck

    meas tran tnew FIND trel WHEN vd=0 TD=$&tc RISE=1

    let delta_t = (tnew-const.treference)*1e-12

    let delta_phi = -2*pi*const.fosc*delta_t

    let k = const.idx

    let const.h_tail[k] = delta_phi/const.qinj

    destroy $curplot
    setplot const

    let idx = idx+1

end

alterparam IPX = 0
alterparam IPT = 0
reset

* ==========================================
* 6. CROSS MOSFET NOISE ANALYSIS
* ==========================================

let idx = 0
let fhigh = fosc

repeat 12

    echo CROSS NOISE point $&idx

    let dv = vp_vec[idx]
    let gv = vn_vec[idx]
    let sv = tail_vec[idx]

    alter Vxd dc = $&dv
    alter Vxg dc = $&gv
    alter Vxs dc = $&sv

    noise v(monx) Vxd lin 2 $&df $&fhigh

    set nint = $curplot
    setplot previous
    set nspec = $curplot

    let sw = onoise_spectrum[1]
    let sf = onoise_spectrum[0]-sw

    if sf < 0
        let sf = 0
    end

    let k = const.idx

    let const.sw_cross[k] = sw
    let const.sf_cross[k] = sf

    setplot const

    destroy $nint
    destroy $nspec

    let idx = idx+1

end

* ==========================================
* 7. TAIL MOSFET NOISE ANALYSIS
* ==========================================

let idx = 0

repeat 12

    echo TAIL NOISE point $&idx

    let dv = tail_vec[idx]
    let gv = bias_vec[idx]

    alter Vtd dc = $&dv
    alter Vtg dc = $&gv

    noise v(mont) Vtd lin 2 $&df $&fhigh

    set nint = $curplot
    setplot previous
    set nspec = $curplot

    let sw = onoise_spectrum[1]
    let sf = onoise_spectrum[0]-sw

    if sf < 0
        let sf = 0
    end

    let k = const.idx

    let const.sw_tail[k] = sw
    let const.sf_tail[k] = sf

    setplot const

    destroy $nint
    destroy $nspec

    let idx = idx+1

end

* ==========================================
* 8. RECONSTRUCT ISF
* ==========================================

let idx = 0

repeat 6

    let j = idx+6

    let h_diff[idx] = h_cross[idx]-h_cross[j]
    let h_diff[j] = -h_diff[idx]

    let idx = idx+1

end

let h_var = h_cross+h_tail

* ==========================================
* 9. NOISE PSD OF INDUCTOR AND VARACTOR
* ==========================================

let ql = 2*pi*fosc*lind/rs_ind

let rp_ind = rs_ind*(1+ql^2)

let si_ind = 4*kb*tempk/rp_ind
let si_var = 4*kb*tempk/rp_var

let dw = 2*pi*df
let den = 2*dw^2

* ==========================================
* 10. INDUCTOR PHASE NOISE
* ==========================================

let l_ind = mean(h_diff^2)*si_ind/den

* ==========================================
* 11. CROSS-COUPLED PHASE NOISE
* ==========================================

let lw_cross = 2*mean(h_cross^2*sw_cross)/den

let lf_cross = 2*mean(h_cross*sqrt(sf_cross))^2/den

let l_cross = lw_cross+lf_cross

* ==========================================
* 12. TAIL PHASE NOISE
* ==========================================

let lw_tail = mean(h_tail^2*sw_tail)/den

let lf_tail = mean(h_tail*sqrt(sf_tail))^2/den

let l_tail = lw_tail+lf_tail

* ==========================================
* 13. VARACTOR PHASE NOISE
* ==========================================

let l_var = 2*mean(h_var^2)*si_var/den

* ==========================================
* 14. TOTAL PHASE NOISE
* ==========================================

let l_total = l_ind+l_cross+l_tail+l_var

let pn_ind = 10*log10(l_ind+1e-300)
let pn_cross = 10*log10(l_cross+1e-300)
let pn_tail = 10*log10(l_tail+1e-300)
let pn_var = 10*log10(l_var+1e-300)

let pn_total = 10*log10(l_total)

* ==========================================
* 15. FIGURE OF MERIT
* ==========================================

let fom = pn_total-20*log10(fosc/df)+10*log10(pdc/1e-3)

let fosc_ghz = fosc/1e9
let pdc_mw = pdc*1000

* ==========================================
* 16. NOISE CONTRIBUTION
* ==========================================

let ind_percent = 100*l_ind/l_total
let cross_percent = 100*l_cross/l_total
let tail_percent = 100*l_tail/l_total
let var_percent = 100*l_var/l_total

* ==========================================
* 17. PRINT RESULTS
* ==========================================

print fosc_ghz vpp pdc_mw

print ql rp_ind rp_var
print si_ind si_var

print pn_ind pn_cross pn_tail pn_var

print pn_total fom

print ind_percent cross_percent
print tail_percent var_percent

* ==========================================
* 18. PHASE NOISE CURVES
* ==========================================

let offset = 10^(3+vector(501)*0.01)

let white_total = l_ind+lw_cross+lw_tail+l_var

let flicker_total = lf_cross+lf_tail

let pn_ind_curve = 10*log10(l_ind*(df/offset)^2+1e-300)

let pn_var_curve = 10*log10(l_var*(df/offset)^2+1e-300)

let pn_cross_curve = 10*log10(lw_cross*(df/offset)^2+lf_cross*(df/offset)^3+1e-300)

let pn_tail_curve = 10*log10(lw_tail*(df/offset)^2+lf_tail*(df/offset)^3+1e-300)

let pn_white_curve = 10*log10(white_total*(df/offset)^2+1e-300)

let pn_flicker_curve = 10*log10(flicker_total*(df/offset)^3+1e-300)

let pn_total_curve = 10*log10(white_total*(df/offset)^2+flicker_total*(df/offset)^3)

* ==========================================
* 19. PLOT RESULTS
* ==========================================

let hx_pc = h_cross*1e-12
let ht_pc = h_tail*1e-12
let hd_pc = h_diff*1e-12
let hv_pc = h_var*1e-12

plot hx_pc ht_pc hd_pc hv_pc vs phase_vec xlabel 'Phase (degree)' ylabel 'ISF (rad/pC)'

plot sw_cross sw_tail vs phase_vec

plot sf_cross sf_tail vs phase_vec

plot pn_total_curve pn_white_curve pn_flicker_curve vs offset xlog

plot pn_total_curve pn_ind_curve pn_cross_curve pn_tail_curve pn_var_curve vs offset xlog

.endc"}
C {lab_pin.sym} -410 -270 2 0 {name=p1 sig_type=std_logic lab=VN}
C {lab_pin.sym} -190 -270 0 0 {name=p2 sig_type=std_logic lab=VP}
C {lab_pin.sym} -390 -80 1 0 {name=p3 sig_type=std_logic lab=VBIAS}
C {lab_pin.sym} -300 -550 2 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -300 -120 1 0 {name=p5 sig_type=std_logic lab=TAIL}
C {sky130_fd_pr/nfet_01v8.sym} -870 -500 0 1 {name=M4
W=126
L=0.24
nf=40 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -910 -340 0 0 {name=M5
W = 120
L=0.6
nf=50 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {gnd.sym} -890 -310 0 0 {name=l3 lab=0}
C {gnd.sym} -890 -440 0 0 {name=l4 lab=0}
C {lab_pin.sym} -890 -530 0 0 {name=p6 sig_type=std_logic lab=DX}
C {lab_pin.sym} -850 -500 2 0 {name=p7 sig_type=std_logic lab=GX}
C {lab_pin.sym} -890 -470 2 0 {name=p8 sig_type=std_logic lab=SX}
C {lab_pin.sym} -890 -370 2 0 {name=p9 sig_type=std_logic lab=DT}
C {lab_pin.sym} -930 -340 0 0 {name=p10 sig_type=std_logic lab=GT}
