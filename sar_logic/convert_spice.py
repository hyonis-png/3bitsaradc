import json
import re

library = "/foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice"

with open("sar_mapped.json") as f:
    module = json.load(f)["modules"]["sar_controller"]

with open(library) as f:
    spice = f.read()

spice = re.sub(r"\n\s*\+", " ", spice)

pin_orders = {}

for line in spice.splitlines():
    parts = line.split()
    if parts and parts[0].lower() == ".subckt":
        pin_orders[parts[1]] = parts[2:]

nets = {"0": "GND", "1": "VDD"}
ports = []

for name, port in module["ports"].items():
    bits = port["bits"]

    for i, bit in enumerate(bits):
        node = name if len(bits) == 1 else f"{name}_{i}"
        nets[bit] = node
        ports.append(node)

power = {
    "VPWR": "VDD",
    "VPB": "VDD",
    "VGND": "GND",
    "VNB": "GND"
}

with open("sar_controller_fixed.spice", "w") as f:

    f.write(".subckt sar_controller ")
    f.write(" ".join(ports))
    f.write(" VDD GND\n")

    for i, cell in enumerate(module["cells"].values()):
        cell_type = cell["type"]
        connections = cell["connections"]
        nodes = []

        for pin in pin_orders[cell_type]:
            if pin in power:
                nodes.append(power[pin])
            else:
                bit = connections[pin][0]
                nodes.append(nets.get(bit, f"n{bit}"))

        f.write(f"X{i} ")
        f.write(" ".join(nodes))
        f.write(f" {cell_type}\n")

    f.write(".ends sar_controller\n")

print("SPICE conversion successful!")

