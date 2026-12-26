# UART Transmitter and Receiver in Verilog

UART with 8 data bits, no parity and 1 stop bit at 9600 baud (100 MHz clock), with 16x oversampling.

## Files
- baud_gen.v: baud tick generator
- uart_tx.v: transmitter
- uart_rx.v: receiver
- uart_tb.v: loopback testbench

## Result
Verified in Vivado behavioral simulation: 0x55, 0xA3 and 0x41 were received correctly.

![Waveform](waveform.png)
