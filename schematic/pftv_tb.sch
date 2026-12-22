v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -380 -80 -190 -80 {lab=#net1}
N -380 -80 -380 -50 {lab=#net1}
N -380 10 -380 100 {lab=0}
N -380 100 -290 100 {lab=0}
N -290 100 -190 100 {lab=0}
N -290 10 -290 40 {lab=#net2}
N -80 -20 -60 -20 {lab=#net3}
N -80 40 -60 40 {lab=#net4}
N -60 -20 -0 -20 {lab=#net3}
N -190 100 -60 100 {lab=0}
N -60 100 -0 100 {lab=0}
N 0 60 -0 90 {lab=0}
N -0 90 0 100 {lab=0}
N 0 -20 -0 -0 {lab=#net3}
C {code.sym} 140 -200 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {code_shown.sym} 50 -70 0 0 {name=s1 only_toplevel="false" value="*Ikick net3 net4 PULSE(0 10u 10p 1p 1p 100p)
.control
setplot const

let n = 23
let i = 0
let vc = 0.1
let vsup = 0.8

let vc_sweep = unitvec(n)
let tstartup_sweep = unitvec(n)
let vpp_sweep = unitvec(n)
let f_sweep = unitvec(n)
let p_sweep = unitvec(n)

while i < n

    alter VCTRL $&vc
    tran 1p 90n

    let vdiff = v(net3) - v(net4)
    let vabs = abs(vdiff)

    meas tran a_ss MAX vabs FROM=70n TO=80n
    let vthreshold = 0.9*a_ss
    meas tran tstartup WHEN vabs=$&vthreshold RISE=1

    meas tran vmax MAX vdiff FROM=70n TO=90n
    meas tran vmin MIN vdiff FROM=70n TO=90n
    meas tran iavg AVG i(V2) FROM=70n TO=90n
    meas tran t20 TRIG vdiff VAL=0 RISE=1 TD=60n TARG vdiff VAL=0 RISE=21 TD=60n

    let const.vc_sweep[i] = vc
    let const.tstartup_sweep[i] = tstartup
    let const.vpp_sweep[i] = vmax - vmin
    let const.f_sweep[i] = 20/t20/1e9
    let const.p_sweep[i] = -iavg*vsup

    destroy $curplot
    setplot const

    let vc = vc + 0.05
    let i = i + 1

end

plot tstartup_sweep vs vc_sweep
plot vpp_sweep vs vc_sweep
plot f_sweep vs vc_sweep
plot p_sweep vs vc_sweep
.endc"}
C {LC_VCO.sym} -470 320 0 0 {name=x1}
C {vsource.sym} -290 70 0 1 {name=VCTRL value=0.65 savecurrent=false}
C {gnd.sym} -190 100 0 0 {name=l1 lab=0}
C {vsource.sym} -380 -20 0 0 {name=V2 value="pwl(0 0 1p 0.8)" savecurrent=false}
C {capa.sym} -60 70 0 0 {name=Cload_n
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 0 30 0 0 {name=Cload_p
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
