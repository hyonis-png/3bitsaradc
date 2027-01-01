v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -2050 -720 -2050 -670 {lab=#net1}
N -1960 -730 -1960 -720 {lab=#net1}
N -1820 -720 -1820 -700 {lab=#net1}
N -1960 -720 -1820 -720 {lab=#net1}
N -2050 -520 -2050 -490 {lab=0}
N -2050 -550 -1950 -550 {lab=0}
N -1950 -550 -1950 -490 {lab=0}
N -2050 -490 -1950 -490 {lab=0}
N -2090 -590 -2090 -550 {lab=#net2}
N -2050 -610 -2050 -580 {lab=#net2}
N -2090 -590 -2050 -590 {lab=#net2}
N -1820 -640 -1820 -580 {lab=#net3}
N -1820 -520 -1820 -500 {lab=0}
N -1820 -500 -1820 -490 {lab=0}
N -1950 -490 -1820 -490 {lab=0}
N -1820 -620 -1710 -610 {lab=#net3}
N -1710 -670 -1650 -670 {lab=#net3}
N -1710 -670 -1710 -610 {lab=#net3}
N -1960 -800 -1610 -800 {lab=VDD}
N -1610 -800 -1610 -700 {lab=VDD}
N -1820 -490 -1640 -490 {lab=0}
N -1610 -540 -1610 -510 {lab=0}
N -1610 -640 -1610 -600 {lab=Vout}
N -1640 -490 -1620 -490 {lab=0}
N -1620 -490 -1610 -490 {lab=0}
N -1610 -510 -1610 -490 {lab=0}
N -1960 -800 -1960 -790 {lab=VDD}
N -2050 -720 -1960 -720 {lab=#net1}
N -1820 -550 -1760 -550 {lab=0}
N -1760 -550 -1730 -550 {lab=0}
N -1730 -550 -1730 -490 {lab=0}
N -1710 -570 -1650 -570 {lab=#net3}
N -1710 -610 -1710 -570 {lab=#net3}
N -1610 -620 -1520 -620 {lab=Vout}
N -2120 -800 -1960 -800 {lab=VDD}
N -2230 -800 -2120 -800 {lab=VDD}
N -2180 -760 -2000 -760 {lab=Vbias}
N -2160 -640 -2090 -640 {lab=Vin}
N -1910 -670 -1860 -670 {lab=Vdac}
N -1950 -700 -1900 -700 {lab=Vdac}
N -1900 -700 -1900 -670 {lab=Vdac}
N -2040 -590 -1860 -550 {lab=#net2}
N -2050 -590 -2040 -590 {lab=#net2}
N -1910 -670 -1900 -670 {lab=Vdac}
N -2050 -640 -2000 -640 {lab=VDD}
N -2010 -800 -2000 -640 {lab=VDD}
N -1960 -760 -1890 -760 {lab=VDD}
N -1890 -800 -1890 -760 {lab=VDD}
N -1610 -570 -1510 -570 {lab=0}
N -1510 -570 -1510 -490 {lab=0}
N -1610 -490 -1510 -490 {lab=0}
C {sky130_fd_pr/pfet_01v8.sym} -2070 -640 0 0 {name=M1
W=4
L=0.5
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
C {sky130_fd_pr/pfet3_01v8.sym} -1840 -670 0 0 {name=M2
W=4
L=0.5
body=VDD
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
C {sky130_fd_pr/pfet_01v8.sym} -1980 -760 0 0 {name=M3
W=8
L=0.5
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
C {sky130_fd_pr/nfet_01v8.sym} -1840 -550 0 0 {name=M5
W=2
L=0.5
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
C {sky130_fd_pr/nfet_01v8.sym} -2070 -550 0 0 {name=M4
W=2
L=0.5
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
C {sky130_fd_pr/nfet_01v8.sym} -1630 -570 0 0 {name=M6
W=0.5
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
C {sky130_fd_pr/pfet3_01v8.sym} -1630 -670 0 0 {name=M7
W=1
L=0.15
body=VDD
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
C {gnd.sym} -1900 -490 0 0 {name=l4 lab=0}
C {ipin.sym} -2230 -800 0 0 {name=p2 lab=VDD}
C {ipin.sym} -2180 -760 0 0 {name=p3 lab=Vbias}
C {ipin.sym} -2160 -640 0 0 {name=p4 lab=Vin}
C {ipin.sym} -1950 -700 0 0 {name=p5 lab=Vdac}
C {opin.sym} -1520 -620 0 0 {name=p1 lab=Vout}
