v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 120 240 120 280 {lab=vp}
N 120 240 160 240 {lab=vp}
N 280 240 320 240 {lab=vn}
N 320 240 320 280 {lab=vn}
C {vsource.sym} 120 310 0 0 {name=Vtest value="DC 0 AC 1" savecurrent="false"}
C {gnd.sym} 120 340 0 0 {name=l1 lab=0}
C {code.sym} 300 0 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {code_shown.sym} 450 -170 0 0 {name=LCO1 only_toplevel=false value="
.control
save all

ac lin 2000 10Meg 3G

let vdiff = v(vp)-v(vn)
let idiff = (i(Vtest1)-i(Vtest))/2

let z = vdiff/idiff
let omega = 2*pi*real(frequency)

let qfactor = imag(z)/real(z)
let inductance = imag(z)/omega
let inductance_nh = inductance*1e9
let rs = real(z)

plot qfactor
plot inductance_nh
plot rs

meas ac Q_244 find qfactor at=2.44G
meas ac L_244 find inductance_nh at=2.44G
meas ac Qmax max qfactor
meas ac F_Qmax max_at qfactor
meas ac SRF when qfactor=0 fall=1

write inductor_ac.raw
.endc
"}
C {sky130_fd_pr/ind_center_tap.sym} 220 240 0 0 {name=X1
model=sky130_fd_pr__ind_05_125}
C {vsource.sym} 320 310 0 0 {name=Vtest1 value="DC 0 AC 1 180" savecurrent="false"}
C {gnd.sym} 320 340 0 0 {name=l2 lab=0}
C {vsource.sym} 220 170 2 0 {name=VDD value="DC 0.8" savecurrent="false"}
C {gnd.sym} 220 280 0 0 {name=l3 lab=0}
C {lab_pin.sym} 120 250 0 0 {name=p1 sig_type=std_logic lab=vp}
C {lab_pin.sym} 320 260 2 0 {name=p2 sig_type=std_logic lab=vn}
