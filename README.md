# 32-bit RISC-V Single-Cycle CPU

**Author:** Nguyễn Minh Dạ Thảo

**Project Type:** RTL Design Project

**Language:** Verilog HDL

**Target FPGA:** Terasic DE10-Standard (Cyclone V SoC)

---

# Overview

This project implements a **32-bit RV32I Single-Cycle Processor** using **Verilog HDL**.

The processor supports a subset of the RV32I instruction set, including arithmetic, logical, shift, comparison, load/store, branch, and jump instructions. The design was functionally verified through simulation and successfully implemented on the **Terasic DE10-Standard FPGA**.

---

# CPU Architecture

The processor consists of the following core modules:

* Program Counter (PC)
* PC + 4 Adder
* Instruction Memory
* Register File
* Immediate Generator (ImmGen)
* Control Unit
* ALU Control
* Arithmetic Logic Unit (ALU)
* Branch Unit
* Branch Target Adder
* Data Memory
* ALU Source Multiplexer
* PC Selection Multiplexer
* Write-Back Multiplexer

---

# Supported Instructions

## R-type

* ADD
* SUB
* AND
* OR
* XOR
* SLL
* SRL
* SRA
* SLT
* SLTU

## I-type

* ANDI
* ORI
* XORI
* ADDI
* SLLI
* SRLI
* SRAI
* SLTI
* SLTIU

### Load
* LB
* LBU
* LH
* LHU
* LW

## S-type

* SB
* SH
* SW

## B-type

* BEQ
* BNE
* BLT
* BGE
* BLTU
* BGEU

## J-type
* JAL

---

# Verification

The processor was verified using a custom Verilog testbench.

The verification program covers:

* Arithmetic instructions
* Logical instructions
* Shift instructions
* Comparison instructions
* Memory access instructions
* Branch instructions
* Jump instruction

**Verification Result**

* 40 instruction-level test cases
* All test cases passed successfully

---

# FPGA Implementation

The processor was integrated with supporting FPGA modules and successfully demonstrated on the **Terasic DE10-Standard** development board.

The FPGA integration includes:

* Clock Divider
* Debounce Circuit
* Seven-Segment Display Decoder
* FPGA Top-Level Wrapper

Hardware demonstrations include:

* Program execution on FPGA
* 7-segment LED display output


---

# Synthesis Results

**Target Device**

* Cyclone V SoC (5CSXFC6D6F31C6)

**Resource Utilization**

* Adaptive Logic Modules (ALMs): **2,227**
* Registers: **3,104**

**Timing Performance**

* Maximum Operating Frequency (Fmax): **59.23 MHz**

---

# Project Structure

```text
RISCV_SingleCycle_CPU
│
├── rtl/          # CPU Core RTL modules
│
├── fpga/         # FPGA integration modules
│   ├── system.v
│   ├── system_top.v
│   ├── clock_divide.v
│   ├── debounce.v
│   └── seven_seg_decoder.v
│
├── tb/           # Testbench and reference files
│
├── docs/         # Project report
│
├── images/       # Datapath and FPGA demonstration
│
└── README.md
```

---

# Future Improvements

Planned future enhancements include:

* Five-stage pipelined architecture
* Hazard detection unit
* Forwarding unit
* Performance optimization
* Enhanced verification environment

---

# License

This project is developed for educational and portfolio purposes.
