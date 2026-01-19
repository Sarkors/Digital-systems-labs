Carry-Save Multiplier (VHDL, FPGA)
Overview

This project implements an 8×8 unsigned carry-save multiplier in VHDL and deploys it on a Xilinx Nexys4 DDR FPGA. The design uses a structural, hardware-accurate approach with full adders arranged in a carry-save architecture to improve performance compared to ripple-based multiplication.

Key Features

Carry-Save Multiplier Architecture

Generates partial products in parallel

Reduces carry propagation delay using carry-save addition

Parameterized Design

Generic bit-width (N) for scalability

Fully Synthesizable & FPGA-Verified

Tested via simulation and on real hardware

Registered Inputs and Outputs

Synchronous design using a system clock

Implementation Details

Languages: VHDL

Tools: Xilinx Vivado (Simulation, Synthesis, Implementation)

Hardware: Nexys4 DDR FPGA

Inputs:

A → 8 switches (SW15–SW8)

B → 8 switches (SW7–SW0)

Output:

16 LEDs showing the 16-bit product

Verification

Behavioral simulation using automated test vectors

Hardware validation using on-board switches and LEDs

Verified correct operation for edge cases (e.g., zero input, max input)

What This Demonstrates

Understanding of digital arithmetic hardware

Experience with structural VHDL design

FPGA constraint management and debugging

Full workflow from RTL → simulation → synthesis → hardware demo