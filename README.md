# FIFO-Design-Using-Verilog
RTL Design and Functional Verification of FIFO using Verilog HDL.
# 16-Depth Synchronous FIFO Design Using Verilog HDL

## Project Overview
Designed and implemented a 16-depth, 8-bit synchronous FIFO using Verilog HDL.

A FIFO (First-In First-Out) stores data in sequential order, where the first data written is the first data read.

## Design Specifications
- FIFO Depth: 16
- Data Width: 8 Bits
- Memory: 16 × 8 Bits
- Read/Write Pointers: 5 Bits
- Reset: Active-Low Asynchronous Reset
- Full and Empty Detection Logic

## Features
- Write and Read operations
- Pointer increment and wrap-around logic
- FIFO Full and Empty detection
- Random data generation
- Parallel read and write operations using `fork-join`

## Tools Used
- Verilog HDL
- QuestaSim / ModelSim
- Xilinx Vivado
- Waveform Viewer

## Verification
Created a Verilog testbench to verify FIFO functionality using random data, read/write tasks, and waveform analysis.

## Concepts Learned
- FIFO Architecture
- Memory Array
- Read/Write Pointer Logic
- Full and Empty Conditions
- Verilog Tasks and Fork-Join
- Testbench Development

