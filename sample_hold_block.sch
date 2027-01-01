v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -1020 1440 -1020 1480 {lab=#net1}
N -1180 1540 -1020 1540 {lab=Vin}
N -1180 1380 -1180 1540 {lab=Vin}
N -1180 1380 -1020 1380 {lab=Vin}
N -1020 1410 -950 1410 {lab=0}
N -1350 1490 -1180 1490 {lab=Vin}
N -1350 1490 -1350 1500 {lab=Vin}
N -1110 1410 -1060 1410 {lab=CLK}
N -1020 1450 -770 1460 {lab=#net1}
N -790 1460 -690 1440 {lab=xxx}
N -1230 1410 -1110 1410 {lab=CLK}
N -1020 1510 -960 1510 {lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} -1040 1510 0 0 {name=M1
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -1040 1410 0 0 {name=M2
W=1
L=0.15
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
C {capa.sym} -770 1490 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} -770 1520 0 0 {name=l1 lab=0}
C {gnd.sym} -950 1410 3 0 {name=l2 lab=0}
C {ipin.sym} -1350 1500 0 0 {name=p2 lab=Vin}
C {ipin.sym} -1230 1410 0 0 {name=p3 lab=CLK}
C {ipin.sym} -1060 1510 0 0 {name=p4 lab=CLK_bar}
C {ipin.sym} -960 1510 2 0 {name=p5 lab=VDD}
C {opin.sym} -690 1440 0 0 {name=p1 lab=Vhold}
