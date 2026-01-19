# Register File (VHDL)

## Overview

This project implements an **8×4-bit register file** in **VHDL**, designed and tested on a Xilinx FPGA. The design follows a **one-read, one-write** architecture and is built entirely from modular components to demonstrate fundamental digital design concepts.

## Architecture

The register file is composed of three core modules:

* **3-to-8 Decoder** – Selects which register is written based on a 3-bit address and write-enable signal
* **4-bit Registers (×8)** – Store data synchronously on the rising clock edge with asynchronous active-low reset
* **8-to-1 Multiplexer** – Selects which register’s data is read based on the same 3-bit address

This modular structure mirrors real-world hardware design practices and improves clarity, reuse, and testability.

## Features

* Parameterized register and mux width
* Asynchronous active-low reset
* Clean structural (wrapper-based) design
* Fully synthesizable and FPGA-tested

## FPGA I/O Mapping

* **SW[3:0]** → Data input (`din`)
* **SW[15:13]** → Register address (`addr`)
* **BTNL** → Write enable (`we`)
* **CPU RESET** → Reset (`rst`)
* **LED[3:0]** → Data output (`dout`)

## Verification

* Functional correctness verified using a VHDL testbench (simulation)
* Hardware validated by writing, reading, and resetting all registers on the FPGA

## Technologies Used

* VHDL (IEEE `std_logic_1164`)
* Vivado Design Suite
* Xilinx FPGA

## Key Takeaway

This project demonstrates practical experience with **digital logic design**, **modular HDL development**, and **FPGA-based verification**, closely reflecting concepts used in real hardware systems such as CPU register files.
