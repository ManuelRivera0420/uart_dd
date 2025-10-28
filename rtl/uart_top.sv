`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/28/2025 12:14:17 PM
// Design Name: 
// Module Name: uart_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module uart_top #(parameter DATA_WIDTH = 8)(
    input logic clk,
    input logic arst_n,
    input logic rx,
    input logic tx_start,
    input logic [DATA_WIDTH - 1 : 0] data_in,
    input logic [3:0] baud_sel,
    output logic rx_done,
    output logic tx_done,
    output logic tx,
    output logic [DATA_WIDTH - 1 : 0] data_out
);

logic tick;

baud_rate_generator baud_rate_generator_i(
    .clk(clk),
    .arst_n(arst_n),
    .tick(tick),
    .baud_sel(baud_sel)
);

receiver receiver_i(
    .clk(clk),
    .arst_n(arst_n),
    .tick(tick),
    .rx(rx),
    .rx_done(rx_done),
    .data_out(data_out)
);

transmitter transmitter_i(
   .clk(clk),
   .arst_n(arst_n),
   .data_in(data_in),
   .tick(tick),
   .tx_start(tx_start),
   .tx(tx),
   .tx_done(tx_done)
);
 
endmodule
