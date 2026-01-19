Vending Machine Controller (VHDL / FPGA)

Overview
This project implements a vending machine subsystem using VHDL and a finite state machine (FSM). The design handles coin insertion, soda selection, error conditions, and timing control, and was developed and verified in Xilinx Vivado.

Key Features

FSM-based controller for deterministic system behavior

Supports multiple coin types and soda selections

Enforces a maximum deposit limit ($10.00)

Handles edge cases (insufficient funds, reserved items, coin rejection)

Uses a lock signal to hold LED outputs for user visibility

Fully verified using an automated testbench

Technical Highlights

Hardware Description Language: VHDL

Design methodology: Finite State Machines

Modular architecture (controller, coin list, soda list, deposit register)

Simulation-driven debugging and verification

Synthesizable and FPGA-ready design

Tools

Xilinx Vivado

FPGA-based digital design workflow

Automated testbench validation

What This Demonstrates

Digital logic and FSM design

Hardware/software-style modular thinking

Debugging complex systems using simulation

Writing clean, maintainable HDL code