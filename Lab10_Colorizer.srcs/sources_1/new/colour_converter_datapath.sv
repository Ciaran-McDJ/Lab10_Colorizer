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

    // Signals with input parser
    input logic [4:0] i_rgb_weights [3],

    // Signals with UART Transmitter
    output logic [7:0] o_t_data,

    // Signals with BRAM
    output logic [$clog2(WIDTH*HEIGHT)-1:0] o_mem_addr,
    input logic [7:0] i_mem_data,

    // Control Signals from controller
    input logic i_ld_weights,
    input logic [2:0] i_sel_colour,
    input logic i_addr_count,

    //Feedback Signal for controller
    output logic o_addr_is_0
    );



    logic [4:0] rgb_weights_local [3];

    always_ff @(posedge i_clk) begin
        if (i_rst) begin
            rgb_weights_local[0] <= 5'b00000;
            rgb_weights_local[1] <= 5'b00000;
            rgb_weights_local[2] <= 5'b00000;
            o_mem_addr <= 0;
        end else begin
            if (i_ld_weights) begin
                rgb_weights_local[0] <= i_rgb_weights[0];
                rgb_weights_local[1] <= i_rgb_weights[1];
                rgb_weights_local[2] <= i_rgb_weights[2];
            end
            if (i_addr_count) o_mem_addr += 1;
        end
    end

    logic [4:0] weight_this_byte;
    logic colour_saturated;
    logic [12:0] mul_out;
    logic [8:0] rgb_val;

    always_comb begin
        // TODO figure out how to make this use the enum
        case (i_sel_colour)
            3'b001: weight_this_byte = rgb_weights_local[0];
            3'b010: weight_this_byte = rgb_weights_local[1];
            3'b100: weight_this_byte = rgb_weights_local[2];
            default: weight_this_byte = 0; //Should never happen, covered all cases
        endcase

        mul_out = weight_this_byte * i_mem_data;

        rgb_val = mul_out[12:4];

        if (rgb_val > 9'd255) colour_saturated = 1'b1; 
        else colour_saturated = 1'b0;

        if (colour_saturated) o_t_data = 8'd255;
        else o_t_data = rgb_val[7:0];

        if (o_mem_addr == 0) o_addr_is_0 = 1;
        else o_addr_is_0 = 0;

    end
    




    // Signals with BRAM
    // output logic [$clog2(WIDTH*HEIGHT)-1:0] o_mem_addr,
    // input logic [7:0] i_mem_data

    
    // TODO
endmodule