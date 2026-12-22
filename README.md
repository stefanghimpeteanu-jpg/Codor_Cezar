# 8-bit Caesar Hardware Encoder (SystemVerilog / FPGA)

Digital RTL circuit designed and verified in SystemVerilog that implements the 8-bit Caesar encryption algorithm, shifting ASCII characters while checking for alphabetical range overflow.

## Module Hierarchy

- top.sv — Main module that connects the preprocessing block, arithmetic units, and selection logic.
- preprocesare.sv — Module for preparing and validating input data before applying the shift.
- sum_8b.sv — 8-bit adder used to shift characters by the encryption key.
- sub_8b.sv — 8-bit subtractor for adjusting values that exceed the upper limit of the alphabet.
- comp_greater.sv — Magnitude comparator that detects when the valid character range is exceeded.
- mux2_8b.sv — 2-to-1 8-bit multiplexer for selecting the final corrected result.
- demux2_8b.sv — 1-to-2 8-bit demultiplexer for routing the data flow between processing branches.
- testbench.sv — Simulation module for verifying encryption across various characters and shift keys.

## Technologies Used

- HDL Language: SystemVerilog (RTL Design and Verification)
- Development and Simulation Environment: Xilinx Vivado (XSim)
