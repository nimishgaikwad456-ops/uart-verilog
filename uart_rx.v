`timescale 1ns / 1ps

module uart_rx (
    input  wire       clk,
    input  wire       rst,
    input  wire       tick,      // 16 ticks per bit
    input  wire       rx,
    output reg  [7:0] data,
    output reg        rx_done
);
    localparam IDLE = 2'd0, START = 2'd1, DATA = 2'd2, STOP = 2'd3;

    reg [1:0] state;
    reg [3:0] tick_cnt;
    reg [2:0] bit_cnt;
    reg [7:0] shift;
    reg       rx_meta, rx_sync;

    // two flip-flops to safely bring rx into the clock domain
    always @(posedge clk) begin
        rx_meta <= rx;
        rx_sync <= rx_meta;
    end

    always @(posedge clk) begin
        if (rst) begin
            state <= IDLE; data <= 0; rx_done <= 0;
            tick_cnt <= 0; bit_cnt <= 0; shift <= 0;
        end else begin
            rx_done <= 0;
            case (state)
                IDLE:
                    if (!rx_sync) begin
                        tick_cnt <= 0;
                        state <= START;
                    end
                START:
                    if (tick) begin
                        if (tick_cnt == 7) begin          // middle of start bit
                            tick_cnt <= 0; bit_cnt <= 0;
                            state <= rx_sync ? IDLE : DATA;
                        end else tick_cnt <= tick_cnt + 1;
                    end
                DATA:
                    if (tick) begin
                        if (tick_cnt == 15) begin         // middle of data bit
                            tick_cnt <= 0;
                            shift <= {rx_sync, shift[7:1]};
                            if (bit_cnt == 7) state <= STOP;
                            else bit_cnt <= bit_cnt + 1;
                        end else tick_cnt <= tick_cnt + 1;
                    end
                STOP:
                    if (tick) begin
                        if (tick_cnt == 15) begin
                            if (rx_sync) begin            // valid stop bit
                                data <= shift;
                                rx_done <= 1;
                            end
                            state <= IDLE;
                        end else tick_cnt <= tick_cnt + 1;
                    end
            endcase
        end
    end
endmodule