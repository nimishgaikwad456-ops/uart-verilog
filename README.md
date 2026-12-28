<!-- readme-templates:project -->
<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/block-party-hero-dark.svg">
  <img alt="uart-verilog. The name is built from bricks beside a blocky street concert, with a host on stage, an equaliser wall and a jumping crowd. 0 stars, 0 forks." src="./assets/block-party-hero-light.svg" width="100%">
</picture>
</p>

<p align="center"><b>uart-verilog</b></p>

<p align="center"><a href="#project-overview">Project overview</a> · <a href="#installation">Installation</a> · <a href="#technologies-used">Technologies used</a> · <a href="#project-structure">Project structure</a> · <a href="#contributing">Contributing</a></p>

## Project overview

Design and RTL implementation of a Universal Asynchronous Receiver Transmitter (UART) using Verilog HDL and Xilinx Vivado. It includes a baud rate generator, transmitter, receiver and loopback testbench, verified through behavioral simulation and waveform analysis.

## Installation

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/block-party-install-dark.svg">
  <img alt="The install steps as an obstacle course: Clone (Get the code)." src="./assets/block-party-install-light.svg" width="100%">
</picture>
</p>

```bash
git clone https://github.com/nimishgaikwad456-ops/uart-verilog.git
cd uart-verilog

## Technologies used

- Verilog HDL
- Xilinx Vivado
- RTL Design and Simulation
- Testbench Verification

## Project structure

- **RTL Files:** baud_gen.v, uart_tx.v, uart_rx.v
- **Testbench File:** uart_tb.v
- **Waveform:** waveform.png

## Contributing

1. Fork the repository.
2. Create a branch for your change.
3. Commit and push it.
4. Open a pull request that says what changed and why.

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

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/block-party-encore-dark.svg">
  <img alt="The whole crowd waving goodbye. Badge unlocked: You stayed for the encore." src="./assets/block-party-encore-light.svg" width="100%">
</picture>
</p>
