`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/25/2026 12:46:33 PM
// Design Name: 
// Module Name: colour_converter_top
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


module colour_converter_top #(
    parameter int    WIDTH     = 128,
    parameter int    HEIGHT    = 128
) (
    input logic i_clk,
    input logic i_rst,
    
    // Signals with input_parser
    input logic i_converter_start,
    input logic [4:0] i_rgb_weights [3],

    // Signals with UART Transmitter
    input logic i_t_busy,
    output logic [7:0] o_t_data,
    output logic o_t_transmit,

    // Signals with BRAM
    output logic [$clog2(WIDTH*HEIGHT)-1:0] o_mem_addr,
    input logic [7:0] i_mem_data
    );

    logic ld_weights;
    logic [2:0] sel_colour;
    logic addr_count;
    logic addr_is_0;
    
    colour_converter_controller my_cc_controller(
    .i_clk(i_clk),
    .i_rst(i_rst),
    // Signals with input_parser
    .i_converter_start(i_converter_start),
    // Signals with UART Transmitter
    .i_t_busy(i_t_busy),
    .o_t_transmit(o_t_transmit),
    // Control Signals for datapath
    .o_ld_weights(ld_weights),
    .o_sel_colour(sel_colour),
    .o_addr_count(addr_count),
    //Feedback Signal from datapath
    .i_addr_is_0(addr_is_0)
    );

    colour_converter_datapath my_cc_datapath #(
       .WIDTH(WIDTH),
       .HEIGHT(HEIGHT)
       ) (
    .i_clk(i_clk),
    .i_rst(i_rst),
    // Signals with input_parser
    .i_rgb_weights(i_rgb_weights),
    // Signals with UART Transmitter
    .o_t_data(o_t_data),
    // Signals with BRAM
    .o_mem_addr(o_mem_addr),
    .i_mem_data(i_mem_data),
    // Control Signals from controller
    .i_ld_weights(ld_weights),
    .i_sel_colour(sel_colour),
    .i_addr_count(addr_count),
    //Feedback Signal for controller
    .o_addr_is_0(addr_is_0)
    );

endmodule
