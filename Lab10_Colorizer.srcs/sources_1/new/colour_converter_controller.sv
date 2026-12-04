`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2026 08:30:40 AM
// Design Name: 
// Module Name: colour_converter_controller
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


module colour_converter_controller(
    input logic i_clk,
    input logic i_rst,
    
    // Signals with input_parser
    input logic i_converter_start,
    input logic [4:0] i_rgb_weights [3],

    // Signals with UART Transmitter
    input logic i_t_busy,
    output logic o_t_transmit,

    // Control Signals for datapath
    output logic o_ld_weights,
    output logic o_ld_byte_to_send,
    output logic [1:0] o_sel_colour,
    output logic o_addr_count
    );
endmodule
