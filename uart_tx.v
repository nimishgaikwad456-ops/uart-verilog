`timescale 1ns / 1ps

module uart_tx (
    input  wire       clk,
    input  wire       rst,
    input  wire       tick,      // 16 ticks per bit
    input  wire       tx_start,
    input  wire [7:0] data,
    output reg        tx,
    output wire       busy
);
    localparam IDLE = 2'd0, START = 2'd1, DATA = 2'd2, STOP = 2'd3;

    reg [1:0] state;
    reg [3:0] tick_cnt;
    reg [2:0] bit_cnt;
    reg [7:0] shift;

    assign busy = (state != IDLE);

    always @(posedge clk) begin
        if (rst) begin
            state <= IDLE; tx <= 1'b1;
            tick_cnt <= 0; bit_cnt <= 0; shift <= 0;
        end else begin
            case (state)
                IDLE: begin
                    tx <= 1'b1;
                    if (tx_start) begin
                        shift <= data;
                        tick_cnt <= 0;
                        state <= START;
                    end
                end
                START: begin
                    tx <= 1'b0;
                    if (tick) begin
                        if (tick_cnt == 15) begin
                            tick_cnt <= 0; bit_cnt <= 0;
                            state <= DATA;
                        end else tick_cnt <= tick_cnt + 1;
                    end
                end
                DATA: begin
                    tx <= shift[0];
                    if (tick) begin
                        if (tick_cnt == 15) begin
                            tick_cnt <= 0;
                            shift <= shift >> 1;
                            if (bit_cnt == 7) state <= STOP;
                            else bit_cnt <= bit_cnt + 1;
                        end else tick_cnt <= tick_cnt + 1;
                    end
                end
                STOP: begin
                    tx <= 1'b1;
                    if (tick) begin
                        if (tick_cnt == 15) state <= IDLE;
                        else tick_cnt <= tick_cnt + 1;
                    end
                end
            endcase
        end
    end
endmodule