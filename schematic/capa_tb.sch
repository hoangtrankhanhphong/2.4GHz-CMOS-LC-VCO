v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 10 0 10 10 {lab=0}
N 10 10 50 10 {lab=0}
N -40 10 10 10 {lab=0}
N -40 -50 50 -50 {lab=#net1}
N 10 10 10 20 {lab=0}
N 10 20 90 20 {lab=0}
N 50 -50 90 -50 {lab=#net1}
N 90 -50 90 -40 {lab=#net1}
N 90 20 140 20 {lab=0}
N 50 10 50 30 {lab=0}
N 50 30 180 30 {lab=0}
N 180 -50 180 -30 {lab=#net1}
N 90 -50 180 -50 {lab=#net1}
C {vsource.sym} -40 -20 0 0 {name=Vtest value="DC 0 AC 1" savecurrent="false"}
C {gnd.sym} -40 10 0 0 {name=l1 lab=0}
C {code.sym} 110 -290 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {code_shown.sym} 290 -500 0 0 {name=LCO1 only_toplevel=false value=".control
save all
setplot const

let vbias = -1.5
let idx = 0

let voltage = 0*vector(301)
let capacitance = 0*vector(301)
let qfactor = 0*vector(301)

repeat 301

    alter Vtest dc = $&vbias
    ac lin 1 2.44G 2.44G

    let Yvar = -i(Vtest)
    let Cvar = imag(Yvar)/(2*pi*2.44e9)
    let Qvar = imag(Yvar)/real(Yvar)

    let capacitance[idx] = Cvar*1e15
    let qfactor[idx] = Qvar
    let voltage[idx] = vbias

    let vbias = vbias + 0.01
    let idx = idx + 1

    destroy $curplot

end

setplot const
set xbrushwidth=2

plot capacitance vs voltage
plot qfactor vs voltage

let Cmax = vecmax(capacitance)
let Cmin = vecmin(capacitance)
let TR = Cmax/Cmin

print Cmax Cmin TR

.endc"}
C {sky130_fd_pr/cap_var_lvt.sym} 90 -10 0 0 {name=C2 model=cap_var_lvt W=1 L=0.2 VM=10 spiceprefix=X}
C {sky130_fd_pr/cap_var_hvt.sym} 180 0 0 0 {name=C9 model=cap_var_hvt W=3 L=0.2 VM=7 spiceprefix=X}
