
## Overview


## Tools Used

- SKY130 130 nm CMOS PDK
- Xschem
- ngspice
- SystemVerilog
- Yosys
- Python
- IIC-OSIC-TOOLS

## 1. Comparator Design

When researching comparator architectures, I considered:

- 5T OTA + CMOS inverter
- Two-stage unclocked comparator
- StrongARM latch comparator
- Double-tail dynamic comparator

I ultimately went with the 5T OTA followed by a CMOS
inverter, mostly for simplicity.

The circuit uses a PMOS differential input pair,
an NMOS current mirror load and a PMOS bias transistor,
with a 1.8 V supply and a 1.0 V bias voltage.

I chose an unclocked comparator because it continuously
compares the input voltages without requiring additional
precharge or regeneration circuitry.

The trade-off is continuous static current consumption.
A StrongARM latch could provide faster decisions and
better power efficiency but would introduce additional
clocking and transistor-sizing considerations.

### Debugging

Initially, the comparator was not producing the
expected output.

After inspecting the circuit, I corrected the bulk
connections by connecting PMOS bodies to VDD and
NMOS bodies to ground.

I also encountered issues loading the SKY130 transistor
models into ngspice, which required correcting the
SPICE model inclusion directive.

Another issue was comparator polarity. The comparator
produced a LOW when Vin > Vdac, so I inverted the
comparator signal within the SystemVerilog controller.

## 2. Sample-and-Hold Circuit

I implemented a passive CMOS transmission-gate
sample-and-hold circuit consisting of:

- One NMOS
- One PMOS
- One 1 pF holding capacitor
- Two complementary clock signals

I chose a CMOS transmission gate because an NMOS
passes a strong LOW but a weak HIGH, while a PMOS
does the opposite.

Combining them allows for a wider sampling voltage
range and more uniform ON resistance.

An alternative would be a bootstrapped switch, which
provides more consistent ON resistance and improved
linearity. However, for a 3-bit ADC, I prioritized
simplicity over additional circuitry.

The trade-offs include signal-dependent ON resistance,
charge injection, clock feedthrough and leakage.

### Debugging

Initially, the output continuously followed the
sinusoidal input instead of holding its voltage.

After investigating the complementary clock signals,
I identified and corrected a wiring issue involving
one of the clock voltage sources.

The standalone circuit then successfully demonstrated
alternating tracking and holding intervals.

## 3. R-2R Ladder DAC

I chose an R-2R ladder DAC because of its simple
implementation, predictable voltage division and
ease of independent verification.

The ladder consists of six resistors:

- R = 10 kOhm
- 2R = 20 kOhm

The output voltage is calculated as:

Vdac = Vref * (D2/2 + D1/4 + D0/8)

With a 1.8 V reference, the ideal resolution is
225 mV per step.

| Digital Code | Ideal Output |
|--------------|--------------|
| 000 | 0.000 V |
| 001 | 0.225 V |
| 010 | 0.450 V |
| 011 | 0.675 V |
| 100 | 0.900 V |
| 101 | 1.125 V |
| 110 | 1.350 V |
| 111 | 1.575 V |

An alternative is a capacitive DAC, which is commonly
used in integrated SAR ADCs because it ideally consumes
no static power and can combine the sampling and DAC
functions through charge redistribution.

However, the R-2R ladder was easier to implement
without additional capacitor-switching circuitry.

The trade-offs are static power consumption, resistor
matching requirements and sensitivity to output loading.

### Debugging

My initial resistor ladder topology was incorrect,
resulting in unexpected output voltage levels.

Even after correcting the topology, the DAC was not
behaving as expected.

I used the ngspice `listing` command to inspect the
generated SPICE netlist instead of relying solely
on the schematic.

This revealed that one of the digital input voltage
sources was electrically disconnected.

After correcting the connections, I successfully
verified all eight expected DAC output levels.

## 4. SAR Controller

I implemented a binary-search finite-state machine
in SystemVerilog rather than sequentially testing
every possible digital code.

The FSM consists of four states:

- SAMPLE
- TEST_B2
- TEST_B1
- TEST_B0

The controller starts at binary 100 (decimal 4),
corresponding to half the reference voltage.

On each positive clock edge, the controller evaluates
the comparator output, retains or clears the current
bit and sets the next bit for testing.

For example, with Vin = 0.7 V:

| State | Trial Code | Vdac | Decision |
|-------|------------|------|----------|
| TEST_B2 | 100 | 0.900 V | Clear |
| TEST_B1 | 010 | 0.450 V | Retain |
| TEST_B0 | 011 | 0.675 V | Retain |

Expected final result: 011.

This requires three comparisons per conversion
rather than testing up to eight possible codes.

## 5. Digital Synthesis

Rather than manually constructing the FSM using
logic gates and flip-flops, I wanted to explore
a digital synthesis workflow.

The workflow was:

1. Implement the controller in SystemVerilog.
2. Synthesize the RTL using Yosys.
3. Map the logic to SKY130 standard cells.
4. Export the synthesized gate-level netlist.
5. Convert the netlist into a SPICE subcircuit.
6. Integrate the controller into Xschem.

The synthesized controller contains 35 standard cells.

### Debugging

One of the biggest challenges was integrating the
synthesized digital logic into ngspice.

The initial SPICE export had incorrect standard-cell
pin ordering and missing power connections.

To resolve this, I used a Python script to parse the
synthesized JSON netlist and retrieve the corresponding
SKY130 SPICE subcircuit definitions.

The script maps each signal to its correct terminal
and explicitly connects the power, ground and bulk
terminals.

I then independently verified the synthesized
controller using fixed comparator inputs.

## 6. Full-System Integration

I created hierarchical Xschem symbols for the
comparator, sample-and-hold, DAC and SAR controller.

I also used a Python script to automate the generation
and connection of the top-level schematic.

### Current Integration Issue

Although the individual components were tested
independently, the integrated circuit produced
unexpected voltage levels.

For Vin = 0.7 V, the sample-and-hold output was
approximately 1.72 V instead of 0.7 V.

The complementary clock signals were verified,
but the root cause remains under investigation.

The next step is to inspect hierarchical pin mappings,
circuit connections and loading between blocks.

## 7. Project Status

- [x] Transistor-level comparator
- [x] Initial comparator testing
- [x] Sample-and-hold design and standalone testing
- [x] R-2R ladder DAC
- [x] Verification of all eight DAC levels
- [x] SystemVerilog SAR controller
- [x] Yosys synthesis
- [x] Python SPICE conversion
- [x] Standalone controller verification
- [x] Mixed-signal integration
- [ ] Full ADC functional verification
- [ ] INL and DNL characterization
- [ ] Physical layout
      
<img width="631" height="500" alt="image" src="https://github.com/user-attachments/assets/c920be21-b87d-4486-b55a-c4a8d83a6763" />

<img width="630" height="266" alt="image" src="https://github.com/user-attachments/assets/ec9d9858-953c-4728-b90d-c43109751a3b" />
<img width="722" height="512" alt="image" src="https://github.com/user-attachments/assets/2fb3ec4d-328a-4ba6-9889-4fe8a951b1ff" />
<img width="372" height="191" alt="image" src="https://github.com/user-attachments/assets/ad943bdf-39f7-423c-8a80-2bc1999a0289" />
<img width="626" height="482" alt="image" src="https://github.com/user-attachments/assets/e6f851bb-faaa-41a8-89df-ebd3f32e49a4" />
<img width="498" height="405" alt="image" src="https://github.com/user-attachments/assets/1ab615aa-9614-4dbc-8c88-251e1f728415" />
<img width="604" height="478" alt="image" src="https://github.com/user-attachments/assets/368ab45b-db0b-4dec-abd6-16f103d5a4fe" />
<img width="676" height="414" alt="image" src="https://github.com/user-attachments/assets/7ee64471-28df-447c-9fdd-510d420ffca0" />




## 8. Future Improvements

- Replace the unclocked comparator with a StrongARM latch.
- Implement a charge-redistribution capacitive DAC.
- Increase resolution to 8 bits.
- Optimize transistor sizing.
- Characterize power consumption and conversion speed.
- Complete physical layout and post-layout simulation.
