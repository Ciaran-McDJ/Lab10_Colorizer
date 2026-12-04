`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2026 08:30:40 AM
// Design Name: 
// Module Name: colour_converter_datapath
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


module colour_converter_datapath  #(
    parameter int    WIDTH     = 128,
    parameter int    HEIGHT    = 128
) (
    input logic i_clk,
    input logic i_rst,

    // Signals with UART Transmitter
    output logic [7:0] o_t_data,

    // Control Signals for datapath
    input logic i_ld_weights,
    input logic i_ld_byte_to_send,
    input logic [1:0] i_sel_colour,
    input logic i_addr_count
    );




    // Signals with BRAM
    // output logic [$clog2(WIDTH*HEIGHT)-1:0] o_mem_addr,
    // input logic [7:0] i_mem_data

    
    // TODO
endmodule
