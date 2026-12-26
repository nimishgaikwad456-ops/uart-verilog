# UART Transmitter and Receiver Design

## Project Overview
This project focuses on the design and RTL implementation of a Universal Asynchronous Receiver Transmitter (UART) using Verilog HDL and Xilinx Vivado.

It includes a baud rate generator, transmitter, receiver and loopback testbench, verified through behavioral simulation and waveform analysis.

## Objectives
- Understand the UART serial communication protocol.
- Implement the transmitter and receiver using finite state machines.
- Generate 9600 baud timing from a 100 MHz clock.
- Use 16x oversampling for reliable data reception.
- Verify functionality using a testbench and simulation waveforms.

## Design Modules
- Baud Rate Generator
- UART Transmitter
- UART Receiver
- Loopback Testbench

## Tools and Technologies
- Verilog HDL
- Xilinx Vivado
- RTL Design and Simulation
- Testbench Verification

## Repository Structure
- **RTL Files:** baud_gen.v, uart_tx.v, uart_rx.v
- **Testbench File:** uart_tb.v
- **Waveform:** waveform.png

## Results and Analysis
The transmitted bytes 0x55, 0xA3 and 0x41 were all received correctly in behavioral simulation.


## Future Scope
- Add parity bit and error detection.
- Support selectable baud rates.
- Add FIFO buffers.
- Test the design on FPGA hardware.

## Author
Nimish Gaikwad

Electronics and Telecommunication Engineering

## Project Category
Digital Design | Verilog HDL | RTL Design | Serial Communication
