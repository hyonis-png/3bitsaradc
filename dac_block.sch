v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -170 -100 -100 -100 {lab=xxx}
N 300 -90 340 -90 {lab=#net1}
N 460 -100 460 -40 {lab=#net1}
N -170 -100 -170 -40 {lab=xxx}
N -40 -100 60 -90 {lab=#net2}
N 340 -90 460 -100 {lab=#net1}
N 300 -90 300 -40 {lab=#net1}
N 60 -90 130 -100 {lab=#net2}
N 190 -100 300 -90 {lab=#net1}
N 60 -90 60 -40 {lab=#net2}
C {res.sym} -170 -10 2 0 {name=R1
value=20k
footprint=1206
device=resistor
m=1}
C {res.sym} 60 -10 2 0 {name=R2
value=20k
footprint=1206
device=resistor
m=1}
C {res.sym} 300 -10 2 0 {name=R3
value=20k
footprint=1206
device=resistor
m=1}
C {res.sym} 460 -10 2 0 {name=R4
value=20k
footprint=1206
device=resistor
m=1}
C {res.sym} -70 -100 3 0 {name=R6
value=10k
footprint=1206
device=resistor
m=1}
C {gnd.sym} 460 20 0 0 {name=l1 lab=0}
C {res.sym} 160 -100 3 0 {name=R5
value=10k
footprint=1206
device=resistor
m=1}
C {ipin.sym} -170 20 3 0 {name=p2 lab=D2}
C {ipin.sym} 60 20 3 0 {name=p3 lab=D1
}
C {ipin.sym} 300 20 3 0 {name=p4 lab=D0
}
C {opin.sym} -170 -100 2 0 {name=p1 lab=vdac}
