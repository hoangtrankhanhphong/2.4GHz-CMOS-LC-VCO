v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -600 -260 -550 -260 {lab=VN}
N -690 -260 -640 -260 {lab=VP}
N -640 -260 -510 -320 {lab=VP}
N -730 -320 -600 -260 {lab=VN}
N -730 -230 -730 -200 {lab=#net1}
N -730 -200 -510 -200 {lab=#net1}
N -510 -230 -510 -200 {lab=#net1}
N -620 -200 -620 -190 {lab=#net1}
N -510 -350 -510 -320 {lab=VP}
N -510 -320 -510 -300 {lab=VP}
N -510 -300 -510 -290 {lab=VP}
N -510 -440 -510 -410 {lab=VP}
N -730 -350 -730 -320 {lab=VN}
N -730 -320 -730 -290 {lab=VN}
N -620 -160 -620 -130 {lab=VSS}
N -810 -260 -730 -260 {lab=VSS}
N -810 -260 -810 -130 {lab=VSS}
N -510 -260 -430 -260 {lab=VSS}
N -430 -260 -430 -130 {lab=VSS}
N -620 -130 -430 -130 {lab=VSS}
N -560 -450 -510 -450 {lab=VP}
N -510 -450 -510 -440 {lab=VP}
N -730 -450 -680 -450 {lab=VN}
N -730 -450 -730 -440 {lab=VN}
N -510 -410 -510 -350 {lab=VP}
N -790 -410 -620 -410 {lab=VSS}
N -730 -440 -730 -350 {lab=VN}
N -890 -320 -730 -320 {lab=VN}
N -890 -320 -890 -250 {lab=VN}
N -890 -190 -890 -80 {lab=VCTRL}
N -510 -320 -350 -320 {lab=VP}
N -350 -320 -350 -250 {lab=VP}
N -350 -190 -350 -80 {lab=VCTRL}
N -890 -80 -890 -70 {lab=VCTRL}
N -890 -70 -620 -70 {lab=VCTRL}
N -620 -70 -350 -70 {lab=VCTRL}
N -350 -80 -350 -70 {lab=VCTRL}
N -430 -200 -390 -200 {lab=VSS}
N -850 -200 -810 -200 {lab=VSS}
N -590 -350 -510 -350 {lab=VP}
N -730 -350 -650 -350 {lab=VN}
N -1100 -160 -1100 -130 {lab=VSS}
N -1120 -220 -1120 -130 {lab=VSS}
N -1120 -130 -1100 -130 {lab=VSS}
N -1060 -190 -1060 -160 {lab=#net2}
N -1100 -190 -1060 -190 {lab=#net2}
N -1100 -130 -810 -130 {lab=VSS}
N -1030 -140 -1030 -130 {lab=VSS}
N -810 -130 -810 -100 {lab=VSS}
N -810 -100 -680 -100 {lab=VSS}
N -680 -130 -680 -100 {lab=VSS}
N -680 -130 -620 -130 {lab=VSS}
N -760 -160 -660 -160 {lab=#net3}
N -1000 -160 -760 -160 {lab=#net3}
N -1100 -290 -1100 -190 {lab=#net2}
N -1120 -320 -1120 -220 {lab=VSS}
N -450 -350 -450 -260 {lab=VSS}
N -790 -600 -620 -600 {lab=VSS}
N -620 -600 -450 -600 {lab=VSS}
N -450 -600 -450 -350 {lab=VSS}
N -790 -600 -790 -410 {lab=VSS}
N -1100 -520 -620 -520 {lab=VDD}
N -1100 -520 -1100 -350 {lab=VDD}
N -620 -520 -620 -490 {lab=VDD}
N -910 -260 -810 -260 {lab=VSS}
N -950 -320 -950 -310 {lab=VN}
N -950 -320 -890 -320 {lab=VN}
N -950 -250 -950 -70 {lab=VCTRL}
N -950 -70 -890 -70 {lab=VCTRL}
N -350 -320 -280 -320 {lab=VP}
N -280 -320 -280 -310 {lab=VP}
N -430 -260 -320 -260 {lab=VSS}
N -280 -250 -280 -70 {lab=VCTRL}
N -350 -70 -280 -70 {lab=VCTRL}
C {sky130_fd_pr/nfet_01v8.sym} -710 -260 0 1 {name=M1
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
C {sky130_fd_pr/nfet_01v8.sym} -530 -260 0 0 {name=M2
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
C {sky130_fd_pr/nfet_01v8.sym} -640 -160 0 0 {name=M3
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
C {sky130_fd_pr/ind_center_tap.sym} -620 -450 0 0 {name=X1
model=sky130_fd_pr__ind_05_125}
C {sky130_fd_pr/cap_var_lvt.sym} -890 -220 0 1 {name=C4 model=cap_var_lvt W=1 L=0.2 VM=10 spiceprefix=X}
C {sky130_fd_pr/cap_var_lvt.sym} -350 -220 0 0 {name=C5 model=cap_var_lvt W=1 L=0.2 VM=10 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} -620 -350 3 0 {name=C2 model=cap_mim_m3_1 W=4 L=2 MF=12 spiceprefix=X}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -1080 -160 0 1 {name=M6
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
C {sky130_fd_pr/res_high_po_0p35.sym} -1100 -320 0 0 {name=R1
L=5.4
model=res_high_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} -1030 -160 3 0 {name=R2
L=0.2
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} -760 -130 0 0 {name=C6 model=cap_mim_m3_1 W=8 L=0.2 MF=15 spiceprefix=X}
C {ipin.sym} -620 -70 3 0 {name=p4 lab=VCTRL}
C {iopin.sym} -620 -520 3 0 {name=p5 lab=VDD}
C {opin.sym} -510 -350 2 0 {name=p6 lab=VP}
C {opin.sym} -730 -350 0 0 {name=p1 lab=VN}
C {iopin.sym} -620 -600 3 0 {name=p2 lab=VSS}
C {code.sym} -210 -520 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {sky130_fd_pr/cap_var_hvt.sym} -950 -280 0 1 {name=C7 model=cap_var_hvt W=3 L=0.2 VM=7 spiceprefix=X}
C {sky130_fd_pr/cap_var_hvt.sym} -280 -280 0 0 {name=C1 model=cap_var_hvt W=3 L=0.2 VM=7 spiceprefix=X}
