Two-Bit Comparator in VHDL
Overview

This project implements a two-bit digital comparator in VHDL using multiple design styles to demonstrate hardware description techniques and FPGA synthesis. All implementations compare two 2-bit inputs and assert an output when the values are equal.

Implementations

The comparator is implemented using four VHDL approaches:

Behavioral (if-then-else)

Dataflow (when-else)

Boolean equation dataflow

FPGA LUT primitive with a manually computed INIT value

Each version is functionally equivalent and synthesized on the FPGA.

Verification

Simulation: Exhaustive testbench covering all input combinations.

Hardware: Switch-controlled inputs and LED outputs on an Artix-7 FPGA confirm correct operation.

Key Skills Demonstrated

VHDL behavioral, dataflow, and structural design

FPGA resource usage (LUTs)

Testbench creation and waveform analysis

FPGA synthesis, implementation, and pin constraints (Vivado)

Tools

Language: VHDL

FPGA: Xilinx Artix-7

Toolchain: Vivado WebPACK