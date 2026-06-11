# Verilog-Decoder-5x32

## LAB4: Implement Decoder 5x32

### Introduction
This repository contains the RTL design and testbench for LAB4. The project was simulated and verified using EDA Playground.

### Tasks
1. Use structural model to write Verilog code for Decoder 5x32 from Decoder 2x4.
2. Use the provided testbench to simulate and check that two designs are equivalent.
3. Understand Verilog code in behavior model of Decoder 5x32.

### Exit Criteria
The lab is considered done when there is no message "Test Failed" in the simulation log file.

### Files Included
* `DECODER_5x32_ARCH_MODEL.sv`: Contains the Verilog code for the Decoder 5x32 using structural modeling (built from Decoder 2x4).
* `DECODER_5x32_BEH_MODEL.sv`: Contains the Verilog code for the Decoder 5x32 using behavioral modeling.
* `design.sv`: Top-level design file.
* `testbench.sv`: Contains the testbench to simulate and compare the two designs.

### Design Architecture
The structural model is built hierarchically from Decoder 2x4:
![Waveform](waveform.png)
