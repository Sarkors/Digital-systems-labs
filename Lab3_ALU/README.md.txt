Lab 3 – 6-Bit ALU on FPGA (VHDL)
Overview

This project implements a 6-bit Arithmetic Logic Unit (ALU) in VHDL and deploys it on an FPGA. The ALU integrates multiple functional units—addition, multiplication, logic operations, and shifting—into a single modular design selected via control signals.

Features

Adder: Supports multiple arithmetic operations via select lines

Multiplier: Performs basic multiplication operations

Logic Unit: AND, OR, XOR, and NOT operations

Shifter: Variable left/right shifts based on input

Top-Level ALU Wrapper: Structural design with component instantiation and output multiplexing

Testbench: Exhaustively tests all 16 ALU control cases for multiple input combinations

FPGA Implementation: Inputs mapped to switches, outputs displayed on LEDs

Technologies Used

VHDL

Vivado

FPGA Hardware (Nexys A7 / equivalent)

Structural & Dataflow Design Styles

Simulation and On-Board Verification

Verification

Functional simulation using a custom VHDL testbench

Hardware validation on FPGA by cycling through all control signals while holding inputs constant

Observed LED outputs match expected results for all tested cases

Key Takeaways

This lab demonstrates:

Modular hardware design

Component instantiation and signal routing

FPGA I/O constraints and hardware debugging

End-to-end verification from simulation to physical hardware