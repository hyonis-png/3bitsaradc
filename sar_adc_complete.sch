v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
C {/foss/designs/sample_hold_block.sym} 0 0 0 0 {name=XSH}
C {devices/lab_pin.sym} -150 -30 0 0 {name=p7 lab=SAMPLE}
C {devices/lab_pin.sym} -150 -10 0 0 {name=p8 lab=VIN}
C {devices/lab_pin.sym} -150 10 0 0 {name=p9 lab=VDD}
C {devices/lab_pin.sym} -150 30 0 0 {name=p10 lab=SAMPLE_BAR}
C {devices/lab_pin.sym} 150 -30 0 0 {name=p11 lab=VHOLD}
C {/foss/designs/comparator_block.sym} 500 0 0 0 {name=XCMP}
C {devices/lab_pin.sym} 350 -30 0 0 {name=p13 lab=VDD}
C {devices/lab_pin.sym} 350 -10 0 0 {name=p14 lab=VBIAS}
C {devices/lab_pin.sym} 350 10 0 0 {name=p15 lab=VDAC}
C {devices/lab_pin.sym} 350 30 0 0 {name=p16 lab=VHOLD}
C {devices/lab_pin.sym} 650 -30 0 0 {name=p17 lab=COMP}
C {/foss/designs/sar_controller.sym} 1000 0 0 0 {name=XSAR}
C {devices/lab_pin.sym} 900 -100 0 0 {name=p19 lab=CLK}
C {devices/lab_pin.sym} 900 -60 0 0 {name=p20 lab=RESET}
C {devices/lab_pin.sym} 900 -20 0 0 {name=p21 lab=COMP}
C {devices/lab_pin.sym} 900 60 0 0 {name=p22 lab=VDD}
C {devices/lab_pin.sym} 900 100 0 0 {name=p23 lab=0}
C {devices/lab_pin.sym} 1100 -120 0 0 {name=p24 lab=D0}
C {devices/lab_pin.sym} 1100 -80 0 0 {name=p25 lab=D1}
C {devices/lab_pin.sym} 1100 -40 0 0 {name=p26 lab=D2}
C {devices/lab_pin.sym} 1100 0 0 0 {name=p27 lab=R0}
C {devices/lab_pin.sym} 1100 40 0 0 {name=p28 lab=R1}
C {devices/lab_pin.sym} 1100 80 0 0 {name=p29 lab=R2}
C {devices/lab_pin.sym} 1100 120 0 0 {name=p30 lab=DONE}
C {/foss/designs/dac_block.sym} 500 300 0 0 {name=XDAC}
C {devices/lab_pin.sym} 350 280 0 0 {name=p32 lab=D0}
C {devices/lab_pin.sym} 350 300 0 0 {name=p33 lab=D1}
C {devices/lab_pin.sym} 350 320 0 0 {name=p34 lab=D2}
C {devices/lab_pin.sym} 650 280 0 0 {name=p35 lab=VDAC}
C {devices/code_shown.sym} 0 500 0 0 {name=SIM only_toplevel=true value="
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
.include /foss/designs/sar_logic/sar_controller_fixed.spice

Vsup VDD 0 1.8
Vbias VBIAS 0 1.0
Vin VIN 0 0.7
Vclk CLK 0 PULSE(0 1.8 1u 1n 1n 500n 1u)
Vreset RESET 0 PULSE(1.8 0 500n 1n 1n 100u 200u)
Vs SAMPLE 0 PULSE(1.8 0 900n 1n 1n 3.2u 4u)
Vsb SAMPLE_BAR 0 PULSE(0 1.8 900n 1n 1n 3.2u 4u)
.save all
.tran 1n 20u
"}
