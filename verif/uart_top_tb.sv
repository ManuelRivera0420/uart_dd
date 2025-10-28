`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/28/2025 11:30:01 AM
// Design Name: 
// Module Name: uart_top_tb
// Project Name: 
//////////////////////////////////////////////////////////////////////////////////


module uart_top_tb();

localparam DATA_WIDTH = 8;

bit clk;
bit arst_n;
logic [3:0] baud_sel;
logic [DATA_WIDTH - 1 : 0] data_out_1;
logic [DATA_WIDTH - 1 : 0] data_in_1;
logic rx_done_1;
logic tx_done_1;
logic tx_start_1;

logic [DATA_WIDTH - 1 : 0] data_out_2;
logic [DATA_WIDTH - 1 : 0] data_in_2;
logic rx_done_2;
logic tx_done_2;
logic tx_start_2;

logic tx_2;
logic tx_1;

always #10ns clk = !clk;
assign #50ns arst_n = 1'b1;

initial begin
    repeat(10) @(posedge clk);
    @(posedge clk);
    tx_start_1 <= 1'b1;
    tx_start_2 <= 1'b1;
    std::randomize(data_in_1);
    std::randomize(data_in_2);
    #10ms;
    $finish;
end

initial begin
    baud_sel <= 4'b1001;
end

uart_top uart_top_i_1(
    .clk(clk),
    .arst_n(arst_n),
    .baud_sel(baud_sel),
    .tx_start(tx_start_1),
    .data_in(data_in_1),
    .tx(tx_1),
    .rx(tx_2),
    .tx_done(tx_done_1),
    .rx_done(rx_done_1),
    .data_out(data_out_1)
);

uart_top uart_top_i_2(
    .clk(clk),
    .arst_n(arst_n),
    .baud_sel(baud_sel),
    .tx_start(tx_start_2),
    .data_in(data_in_2),
    .tx(tx_2),
    .rx(tx_1),
    .tx_done(tx_done_2),
    .rx_done(rx_done_2),
    .data_out(data_out_2)
);

endmodule
