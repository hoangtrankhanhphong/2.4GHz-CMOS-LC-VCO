v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -1190 -280 -1030 -280 {lab=0}
N -1030 -280 -950 -280 {lab=0}
N -1080 -340 -1030 -340 {lab=#net1}
N -1080 -400 -950 -400 {lab=#net2}
N -950 -400 -950 -340 {lab=#net2}
N -1330 -460 -1190 -460 {lab=#net3}
N -1330 -400 -1330 -280 {lab=0}
N -1330 -280 -1290 -280 {lab=0}
N -1290 -280 -1190 -280 {lab=0}
N -1290 -370 -1290 -340 {lab=#net4}
C {code.sym} -820 -470 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {LC_VCO.sym} -1470 -60 0 0 {name=x1}
C {gnd.sym} -1190 -280 0 0 {name=l1 lab=0}
C {capa.sym} -1030 -310 0 0 {name=Cload_n1
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -950 -310 0 0 {name=Cload_p
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} -1330 -430 0 1 {name=V_dd value="DC 0.8" savecurrent="false"}
C {vsource.sym} -1290 -310 0 1 {name=V_ctrl value="0.65" savecurrent="false"}
