from pathlib import Path

p = Path("/foss/designs")

lines = [
    "v {xschem version=3.4.8RC file_version=1.3}",
    "G {}", "K {}", "V {}", "S {}", "E {}"
]

def component(symbol, x, y, props):
    lines.append(
        f"C {{{symbol}}} {x} {y} 0 0 {{{props}}}"
    )

def label(x, y, net):
    component(
        "devices/lab_pin.sym", x, y,
        f"name=p{len(lines)} lab={net}"
    )

def block(symbol, x, y, name, pins):
    component(str(p / symbol), x, y, f"name={name}")

    for dx, dy, net in pins:
        label(x + dx, y + dy, net)

block("sample_hold_block.sym", 0, 0, "XSH", [
    (-150, -30, "SAMPLE"),
    (-150, -10, "VIN"),
    (-150, 10, "VDD"),
    (-150, 30, "SAMPLE_BAR"),
    (150, -30, "VHOLD")
])

block("comparator_block.sym", 500, 0, "XCMP", [
    (-150, -30, "VDD"),
    (-150, -10, "VBIAS"),
    (-150, 10, "VDAC"),
    (-150, 30, "VHOLD"),
    (150, -30, "COMP")
])

block("sar_controller.sym", 1000, 0, "XSAR", [
    (-100, -100, "CLK"),
    (-100, -60, "RESET"),
    (-100, -20, "COMP"),
    (-100, 60, "VDD"),
    (-100, 100, "0"),
    (100, -120, "D0"),
    (100, -80, "D1"),
    (100, -40, "D2"),
    (100, 0, "R0"),
    (100, 40, "R1"),
    (100, 80, "R2"),
    (100, 120, "DONE")
])

block("dac_block.sym", 500, 300, "XDAC", [
    (-150, -20, "D0"),
    (-150, 0, "D1"),
    (-150, 20, "D2"),
    (150, -20, "VDAC")
])

code = """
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
"""

component(
    "devices/code_shown.sym", 0, 500,
    'name=SIM only_toplevel=true value="' + code + '"'
)

output = p / "sar_adc_complete.sch"
output.write_text("\n".join(lines) + "\n")

print("Complete ADC schematic generated!")
print(output)
