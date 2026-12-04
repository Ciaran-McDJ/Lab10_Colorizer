`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/27/2026 03:42:53 PM
// Design Name: 
// Module Name: colour_multiplier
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

// NO LONGER USED!!! From old design. Now just using colour_converter

module colour_multiplier#(
    parameter int    WIDTH     = 128,
    parameter int    HEIGHT    = 128
) (
    input logic i_clk,
    input logic i_rst,
    
    // Signals with input_parser
    input logic i_converter_start,
    input logic [4:0] i_rgb_weights [3],

    // Signals with rgb_transmitter
    input logic i_transdata_waiting,
    output logic o_transdata_ready,
    output logic [7:0] o_pixel_data[3],

    // Signals with BRAM
    output logic [$clog2(WIDTH*HEIGHT)-1:0] o_mem_addr,
    input logic [7:0] i_mem_data
    );

    // // CONTROLLER PART

    // typedef enum logic [1:0] {
    //     S_IDLE = 2'b00,
    //     S_MULT = 2'b01,
    //     S_PREP = 2'b10,
    // } state_t;

    // state_t state, state_n;
    // logic ld_weights;
    // logic ld_pixeldata;
    // logic addr_increment; //Pulses once to increment the address

    // // State registers as flags
    // // (NOTE: Could remove this register and just use S_FINAL as state 11. This would be good actually)
    // logic final_pixel, final_pixel_n;

    // always_ff @( posedge i_clk ) begin
    //     if (i_rst) begin
    //         state <= S_IDLE;
    //         final_pixel <= 1'b0;
    //     end else begin
    //         state <= state_n;
    //         final_pixel <= final_pixel_n;
    //     end
    // end

    


    // always_comb begin
    //     if (i_rst) begin
    //         state_n = S_IDLE;
            
    //     end else begin
    //         case (state)
    //             S_IDLE: if (i_converter_start) next_state = S_MULT;
    //             S_MULT: next_state = S_PREP;
    //             S_PREP: begin
    //                 if (i_transdata_waiting) begin
    //                     if (final_pixel) next_state = S_IDLE; //Last data is just now being sent through transmitter
    //                     else next_state = S_MULT; // Trasnmitter took data to trasmit
    //                 end else next_state = S_PREP; // Waiting for last transmission to finish
    //             end
    //             default: next_state = S_IDLE;
    //         endcase
    //     end
    //     case (state)
    //         S_IDLE: begin
    //             ld_weights = 1;
    //             ld_pixeldata = 0;
    //             addr_increment = 0;
    //         end
    //         S_MULT: begin
    //             ld_weights = 0;
    //             ld_pixeldata = 1;
    //             addr_increment = 1;
    //         end
    //         S_PREP: begin
    //             ld_weights = 0;
    //             ld_pixeldata = 0;
    //             addr_increment = 0;
    //         end
    //         default: begin //NOTE: Should never happen
    //             ld_weights = 0;
    //             ld_pixeldata = 0;
    //             addr_increment = 0;
    //         end
    //     endcase
    // end



    // // DATAPATH PART

    // logic [4:0] local_rgb_weights[3];
    // logic [7:0] o_pixel_data[3];

    // always_ff @( posedge clk ) begin
    //     if (ld_pixeldata) o_pixel_data <= o_pixel_data_q;
    //     if (ld_weights) local_rgb_weights <= i_rgb_weights;
    // end
    
    // always_comb begin
    //     o_pixel_data_q = 
    // end




    
endmodule
