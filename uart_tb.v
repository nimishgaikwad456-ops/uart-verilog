`timescale 1ns / 1ps

module uart_tb;
    reg clk = 0, rst = 1, tx_start = 0;
    reg [7:0] tx_data = 0;
    wire tick, line, busy, rx_done;
    wire [7:0] rx_data;

    always #5 clk = ~clk;   // 100 MHz

    baud_gen bg (.clk(clk), .rst(rst), .tick(tick));
    uart_tx  tx (.clk(clk), .rst(rst), .tick(tick), .tx_start(tx_start),
                 .data(tx_data), .tx(line), .busy(busy));
    uart_rx  rx (.clk(clk), .rst(rst), .tick(tick), .rx(line),
                 .data(rx_data), .rx_done(rx_done));

    task send(input [7:0] b);
        begin
            @(negedge clk); tx_data = b; tx_start = 1;
            @(negedge clk); tx_start = 0;
            @(posedge rx_done);
            #1;
            if (rx_data == b) $display("PASS: sent %h, received %h", b, rx_data);
            else              $display("FAIL: sent %h, received %h", b, rx_data);
            wait (!busy);
        end
    endtask

    initial begin
        #100 rst = 0;
        send(8'h55);
        send(8'hA3);
        send(8'h41);
        $finish;
    end
endmodule