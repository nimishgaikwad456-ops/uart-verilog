`timescale 1ns / 1ps

module baud_gen #(
    parameter CLK_FREQ = 100_000_000,
    parameter BAUD     = 9600
)(
    input  wire clk,
    input  wire rst,
    output reg  tick
);
    localparam DIVISOR = CLK_FREQ / (BAUD * 16);
    reg [15:0] count;

    always @(posedge clk) begin
        if (rst) begin
            count <= 0;
            tick  <= 0;
        end else if (count == DIVISOR - 1) begin
            count <= 0;
            tick  <= 1;
        end else begin
            count <= count + 1;
            tick  <= 0;
        end
    end
endmodule