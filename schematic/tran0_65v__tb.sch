v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 0 50 190 50 {lab=#net1}
N 0 50 0 80 {lab=#net1}
N 0 140 0 230 {lab=0}
N 0 230 90 230 {lab=0}
N 90 230 190 230 {lab=0}
N 90 140 90 170 {lab=#net2}
N 300 110 320 110 {lab=#net3}
N 300 170 320 170 {lab=#net4}
N 320 110 380 110 {lab=#net3}
N 380 110 380 170 {lab=#net3}
N 190 230 320 230 {lab=0}
N 320 230 380 230 {lab=0}
C {LC_VCO.sym} -90 450 0 0 {name=x1}
C {vsource.sym} 90 200 0 1 {name=VCTRL value=0.65 savecurrent=false}
C {gnd.sym} 190 230 0 0 {name=l1 lab=0}
C {vsource.sym} 0 110 0 0 {name=V2 value="pwl(0 0 1p 0.8)" savecurrent=false}
C {capa.sym} 320 200 0 0 {name=Cload_n
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 380 200 0 0 {name=Cload_p
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {code.sym} 520 110 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {code_shown.sym} 650 0 0 0 {name=s1 only_toplevel=false value=".control
tran 1p 80n
let vdiff = v(net4) - v(net3)
plot vdiff
.endc"}
