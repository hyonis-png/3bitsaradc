# 3-bit SAR ADC | SKY130 CMOS

## Overview

The goal of this project was to design a 3-bit Successive
Approximation Register (SAR) ADC using the SKY130 CMOS
process, combining transistor-level analog design,
digital synthesis and physical layout.

Since it had been a while since I had taken electronics
and I had limited development time, I prioritized
architectural simplicity while exploring the different
stages of a mixed-signal IC design workflow.

## Tools Used

- SKY130 130 nm CMOS PDK
- Xschem — Schematic design
- ngspice — Circuit simulation
- SystemVerilog — RTL design
- Yosys — Digital synthesis
- Python — Netlist conversion and automation
- Magic VLSI — Physical layout and DRC
- IIC-OSIC-TOOLS — Design environment

## Design Specifications

| Parameter | Specification |
|---|---|
| Technology | SKY130 CMOS |
| Resolution | 3 bits |
| Supply voltage | 1.8 V |
| Reference voltage | 1.8 V |
| Ideal LSB | 225 mV |
| Comparator | 5T OTA + CMOS inverter |
| Sample-and-hold | CMOS transmission gate |
| Holding capacitor | 1 pF |
| DAC | R-2R ladder |
| Controller | Binary-search FSM |
| Synthesized controller | 35 standard cells |

## 1. Comparator Design

### Architecture Selection

When researching comparator architectures, I considered:

- 5T OTA followed by a CMOS inverter
- Two-stage unclocked comparator
- StrongARM latch comparator
- Double-tail dynamic comparator

I ultimately went with the 5T OTA followed by a CMOS
inverter, primarily for simplicity.

The circuit consists of a PMOS differential input pair,
an NMOS current mirror load, a PMOS bias transistor
and a CMOS inverter.

The OTA provides differential voltage amplification,
while the inverter converts the amplified signal
into a digital output.

The comparator operates with a 1.8 V supply and
a 1.0 V bias voltage.

### Design Trade-offs

I chose an unclocked comparator because it continuously
compares the input voltages without requiring additional
precharge, evaluation or regeneration circuitry.

This simplified both the standalone simulation and
integration with the SAR controller.

The main disadvantage is continuous static current
consumption. A StrongARM latch could potentially provide
faster decisions and better power efficiency but would
introduce additional clocking, regeneration and
transistor-sizing considerations.

### Transistor Sizing

| Transistor | Function | W (um) | L (um) |
|---|---|---:|---:|
| M1 | PMOS differential pair | 4 | 0.5 |
| M2 | PMOS differential pair | 4 | 0.5 |
| M3 | PMOS bias transistor | 8 | 0.5 |
| M4 | NMOS current mirror | 2 | 0.5 |
| M5 | NMOS current mirror | 2 | 0.5 |
| M6 | NMOS inverter | 0.5 | 0.15 |
| M7 | PMOS inverter | 1 | 0.15 |

These dimensions were selected for the initial functional
implementation rather than through formal optimization
of offset, gain, bandwidth or power consumption.

### Debugging

Initially, the comparator was not producing the expected
output voltage.

After inspecting the circuit, I corrected the bulk
connections by connecting the PMOS bodies to VDD
and the NMOS bodies to ground.

I also encountered issues loading the SKY130 transistor
models into ngspice, which required correcting the
SPICE model inclusion directive.

Another issue was comparator polarity. The comparator
produced a LOW when Vin was greater than Vdac.

Rather than adding another physical inverter, I accounted
for the inverted polarity within the SystemVerilog
SAR controller.

## 2. Comparator Physical Layout

After implementing the comparator schematic, I began
translating the circuit into a physical layout using
Magic VLSI.

### Placement and Design Choices

I maintained the transistor dimensions used in the
schematic to facilitate future LVS verification.

The physical arrangement follows the general topology
of the comparator:

- PMOS bias transistor at the top.
- PMOS differential pair in the middle.
- NMOS current mirror at the bottom.
- CMOS inverter on the right.

I placed the differential pair and current mirror
transistors side by side with identical dimensions
and orientations to promote device matching.

I used separate diffusion regions rather than shared
diffusion to simplify placement, routing and debugging.

Although sharing diffusion could reduce area and
parasitic capacitance, I prioritized ease of
implementation for this initial layout.

### Metal Routing

I used Metal1 for local transistor connections
and Metal2 for routing across existing connections.

One challenge was routing transistor gates and
source/drain terminals across the surrounding
body-contact rings.

Crossing two wires on the same metal layer would
create an unintended electrical connection.

To avoid this, I used Metal2 crossovers and Via1
contacts to transition between Metal1 and Metal2.

### Debugging and Design Rule Checking

During physical layout, I encountered several DRC
violations involving metal geometry:

| DRC Rule | Requirement |
|---|---|
| Metal1 spacing | At least 0.14 um |
| Metal2 spacing | At least 0.14 um |
| Via1 enclosure | 0.03 um in the reported direction |
| Metal1 minimum area | At least 0.083 um^2 |

Initially, my vias did not have sufficient surrounding
metal enclosure.

Increasing the metal pad dimensions addressed the
enclosure issue but introduced spacing violations
with nearby conductive regions.

Reducing the pad dimensions then introduced a
minimum-area violation.

This required balancing metal spacing, minimum area
and via enclosure rather than addressing each design
rule independently.

I also encountered DRC violations on unused gate
contacts. Even though these contacts were not needed
for external routing, their physical geometry still
had to satisfy the manufacturing design rules.

I used Magic's `drc why` command to identify the
specific violations and iteratively adjust the layout.

### Comparator Layout

<img width="329" alt="SKY130 comparator physical layout" src="https://github.com/user-attachments/assets/bd5d6374-6f5c-408b-8557-6ec2c243f299" />

[Magic Layout Source](layout/comparator_layout.mag)

The layout represents an initial physical implementation.
Final DRC, LVS and post-layout verification remain
to be completed.

## 3. Sample-and-Hold Circuit

### Architecture Selection

I implemented a passive CMOS transmission-gate
sample-and-hold circuit consisting of:

- One NMOS transistor
- One PMOS transistor
- One 1 pF holding capacitor
- Two complementary clock signals

I chose a CMOS transmission gate because an NMOS
passes a strong LOW but a weak HIGH, while a PMOS
exhibits the opposite behaviour.

Combining the two transistors in parallel allows
for a wider analog sampling range and more uniform
ON resistance.

### Design Trade-offs

An alternative would be a bootstrapped switch,
which provides more consistent ON resistance
and improved sampling linearity.

However, given the relatively low resolution
of this ADC, I prioritized simplicity and
low transistor count.

The main limitations of the transmission-gate
architecture include:

- Signal-dependent ON resistance
- Charge injection
- Clock feedthrough
- Capacitor leakage
- Finite acquisition and settling time

### Debugging

Initially, the output continuously followed the
sinusoidal input instead of maintaining a constant
voltage during the hold phase.

After investigating the complementary clock signals,
I identified and corrected a wiring issue involving
one of the clock voltage sources.

The standalone circuit then successfully demonstrated
alternating tracking and holding intervals.

## 4. R-2R Ladder DAC

### Architecture Selection

For the DAC, I considered resistive and capacitive
architectures.

I ultimately chose an R-2R ladder because of its
straightforward implementation, predictable voltage
division and ease of independent verification.

The ladder consists of six resistors using only
two resistance values:

- R = 10 kOhm
- 2R = 20 kOhm

The ideal output voltage is:

$$
V_{DAC} = V_{REF}
\left(
\frac{D_2}{2} +
\frac{D_1}{4} +
\frac{D_0}{8}
\right)
$$

With a 1.8 V reference, the ideal LSB is:

$$
LSB = \frac{1.8}{2^3} = 225\text{ mV}
$$

### Expected DAC Output

| Digital Code | Ideal Output |
|---|---:|
| 000 | 0.000 V |
| 001 | 0.225 V |
| 010 | 0.450 V |
| 011 | 0.675 V |
| 100 | 0.900 V |
| 101 | 1.125 V |
| 110 | 1.350 V |
| 111 | 1.575 V |

### Design Trade-offs

A capacitive DAC is commonly used in integrated
SAR ADCs because it ideally consumes no static
power and can combine sampling and DAC operation
through charge redistribution.

However, the R-2R ladder allowed me to independently
implement and verify the DAC without introducing
additional capacitor-switching circuitry.

The main trade-offs are static power consumption,
resistor matching requirements and sensitivity
to output loading.

### Debugging

My initial resistor ladder topology was incorrect,
resulting in unexpected output voltage levels.

Even after correcting the topology, the DAC was
still not behaving as expected.

Rather than relying solely on the schematic,
I used the ngspice `listing` command to inspect
the generated SPICE netlist.

This revealed that one of the digital input
voltage sources was electrically disconnected
from the resistor network.

After correcting the connections, I successfully
verified all eight expected DAC output levels
through standalone transient simulation.

## 5. SAR Controller

### RTL Architecture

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

After three comparisons, the final result is stored
and the DONE signal is asserted.

### Example Conversion

For an ideal input voltage of 0.7 V:

| State | Trial Code | Vdac | Decision |
|---|---|---:|---|
| TEST_B2 | 100 | 0.900 V | Clear MSB |
| TEST_B1 | 010 | 0.450 V | Retain middle bit |
| TEST_B0 | 011 | 0.675 V | Retain LSB |

Expected final result: 011.

The binary-search architecture requires only three
comparisons per conversion, compared with up to
eight possible code tests in a sequential search.

[SystemVerilog Source Code](sar_logic/sar_controller.sv)

## 6. Digital Synthesis

Rather than manually constructing the FSM using
logic gates and flip-flops, I wanted to explore
a digital synthesis workflow.

### Implementation Flow

1. Implement the controller in SystemVerilog.
2. Synthesize the RTL using Yosys.
3. Map the logic to SKY130 standard cells.
4. Export the gate-level Verilog and JSON netlists.
5. Convert the netlist into a SPICE subcircuit.
6. Integrate the controller into Xschem.

The synthesized controller contains 35 standard cells.

### Debugging

One of the biggest challenges was integrating the
synthesized digital logic into ngspice.

The initial SPICE export did not correctly account
for the SKY130 standard-cell terminal ordering
and power connections.

To resolve this, I used a Python script to parse
the synthesized JSON netlist and retrieve the
corresponding SKY130 SPICE subcircuit definitions.

The script maps each signal to its appropriate
standard-cell terminal and explicitly connects
the power, ground and bulk terminals.

After generating the corrected SPICE netlist,
I independently tested the synthesized controller
using fixed comparator inputs and verified the
expected binary-search sequences.

### Source Files

- [RTL Source](sar_logic/sar_controller.sv)
- [Synthesized Verilog](sar_logic/sar_mapped.v)
- [Synthesized JSON Netlist](sar_logic/sar_mapped.json)
- [Python SPICE Converter](sar_logic/convert_spice.py)
- [Corrected SPICE Netlist](sar_logic/sar_controller_fixed.spice)
- [Controller Testbench](sar_logic/sar_test.spice)

## 7. Full-System Integration

I created hierarchical Xschem symbols for the
comparator, sample-and-hold, DAC and SAR controller.

I also used a Python script to automate the
generation and connection of the top-level
mixed-signal schematic.

The overall signal flow is:

    Analog Input
         |
    Sample-and-Hold
         |
     Comparator <--------- R-2R DAC
         |                    ^
         v                    |
     SAR Controller ----------+
         |
     Digital Output

### Current Integration Issue

Although the individual components were tested
independently, the integrated ADC produced
unexpected voltage levels.

For an input voltage of 0.7 V, the sample-and-hold
output was approximately 1.72 V instead of the
expected 0.7 V.

The complementary sampling clocks were verified,
but the root cause remains under investigation.

Potential areas of investigation include:

- Hierarchical pin mapping
- Incorrect circuit connections
- Loading between analog and digital blocks
- Sampling and conversion timing
- Comparator input common-mode range

[Top-Level Schematic](sar_adc_complete.sch)

[Python Schematic Generator](build_adc.py)

## 8. Schematics and Simulation Results

The following images document the schematic
implementation, standalone simulations and
intermediate debugging stages.

Some waveforms represent earlier debugging results
rather than final verified circuit behaviour.

<img width="631" alt="Circuit design and simulation" src="https://github.com/user-attachments/assets/c920be21-b87d-4486-b55a-c4a8d83a6763" />

<img width="630" alt="Simulation waveform" src="https://github.com/user-attachments/assets/ec9d9858-953c-4728-b90d-c43109751a3b" />

<img width="722" alt="Circuit implementation" src="https://github.com/user-attachments/assets/2fb3ec4d-328a-4ba6-9889-4fe8a951b1ff" />

<img width="372" alt="Simulation result" src="https://github.com/user-attachments/assets/ad943bdf-39f7-423c-8a80-2bc1999a0289" />

<img width="626" alt="Circuit verification" src="https://github.com/user-attachments/assets/e6f851bb-faaa-41a8-89df-ebd3f32e49a4" />

<img width="498" alt="Simulation waveform" src="https://github.com/user-attachments/assets/1ab615aa-9614-4dbc-8c88-251e1f728415" />

<img width="604" alt="Mixed-signal simulation" src="https://github.com/user-attachments/assets/368ab45b-db0b-4dec-abd6-16f103d5a4fe" />

<img width="676" alt="ADC implementation" src="https://github.com/user-attachments/assets/7ee64471-28df-447c-9fdd-510d420ffca0" />

## 9. Project Status

### Analog Design

- [x] Transistor-level comparator
- [x] Initial comparator functional testing
- [x] Sample-and-hold implementation
- [x] Standalone sample-and-hold verification
- [x] R-2R ladder DAC implementation
- [x] Verification of all eight DAC levels

### Digital Design

- [x] SystemVerilog SAR controller
- [x] Yosys synthesis
- [x] SKY130 standard-cell mapping
- [x] Python SPICE netlist conversion
- [x] Standalone controller verification

### Physical Design

- [x] Initial comparator transistor placement
- [x] Initial comparator metal routing
- [x] DRC debugging
- [ ] Final DRC verification
- [ ] Layout versus schematic (LVS)
- [ ] Parasitic extraction
- [ ] Post-layout simulation
- [ ] Complete ADC physical layout

### System Verification

- [x] Top-level mixed-signal schematic
- [ ] End-to-end ADC functional verification
- [ ] INL and DNL characterization
- [ ] Power consumption characterization
- [ ] Conversion speed characterization

## 10. Future Improvements

For a future iteration, I would like to explore
architectures that are more representative of
modern low-power integrated SAR ADCs.

Potential improvements include:

- Replace the unclocked comparator with a StrongARM latch.
- Implement a charge-redistribution capacitive DAC.
- Increase resolution from 3 bits to 8 bits.
- Optimize transistor sizing.
- Explore shared diffusion and common-centroid placement.
- Characterize comparator offset and propagation delay.
- Measure sample-and-hold acquisition and settling time.
- Characterize ADC power consumption, INL and DNL.
- Complete DRC, LVS and parasitic extraction.
- Perform post-layout simulation.

## Key Takeaways

This project provided practical experience across
multiple stages of mixed-signal IC development,
including analog circuit design, transistor-level
simulation, RTL implementation, digital synthesis,
netlist conversion and physical layout.

The most valuable part was debugging the interactions
between these stages and understanding how schematic
connectivity, synthesized logic and physical
manufacturing constraints affect circuit behaviour.
      
<img width="631" height="500" alt="image" src="https://github.com/user-attachments/assets/c920be21-b87d-4486-b55a-c4a8d83a6763" />

<img width="630" height="266" alt="image" src="https://github.com/user-attachments/assets/ec9d9858-953c-4728-b90d-c43109751a3b" />
<img width="722" height="512" alt="image" src="https://github.com/user-attachments/assets/2fb3ec4d-328a-4ba6-9889-4fe8a951b1ff" />
<img width="372" height="191" alt="image" src="https://github.com/user-attachments/assets/ad943bdf-39f7-423c-8a80-2bc1999a0289" />
<img width="626" height="482" alt="image" src="https://github.com/user-attachments/assets/e6f851bb-faaa-41a8-89df-ebd3f32e49a4" />
<img width="498" height="405" alt="image" src="https://github.com/user-attachments/assets/1ab615aa-9614-4dbc-8c88-251e1f728415" />
<img width="604" height="478" alt="image" src="https://github.com/user-attachments/assets/368ab45b-db0b-4dec-abd6-16f103d5a4fe" />
<img width="676" height="414" alt="image" src="https://github.com/user-attachments/assets/7ee64471-28df-447c-9fdd-510d420ffca0" />
<img width="329" height="751" alt="image" src="https://github.com/user-attachments/assets/bd5d6374-6f5c-408b-8557-6ec2c243f299" />





