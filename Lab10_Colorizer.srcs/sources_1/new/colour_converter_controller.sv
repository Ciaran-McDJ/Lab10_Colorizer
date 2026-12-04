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

    // Signals with UART Transmitter
    input logic i_t_busy,
    output logic o_t_transmit,

    // Control Signals for datapath
    output logic o_ld_weights,
    output logic [2:0] o_sel_colour,
    output logic o_addr_count,

    //Feedback Signal from datapath
    input logic i_addr_is_0
    );

    typedef enum logic [2:0] {
        S_IDLE = 3'b001,
        S_MULT = 3'b010,
        S_WAIT = 3'b100
    } state_t;

    typedef enum logic [2:0] {
        RED = 3'b001,
        GREEN = 3'b010,
        BLUE = 3'b100
    } byte_num_t;

    state_t state, state_next;
    byte_num_t byte_num;
    logic incr_byte_num;

    assign byte_num = o_sel_colour;

    always_ff @(posedge i_clk) begin
        if (i_rst) begin
            state <= S_IDLE;
            byte_num <= RED;
        end else begin
            state <= state_next;
            if (incr_byte_num) begin
                case (byte_num)
                    RED: byte_num <= GREEN;
                    GREEN: byte_num <= BLUE;
                    BLUE: byte_num <= RED;
                    default: byte_num <= RED;
                endcase
            end
        end
    end

    always_comb begin
        if (i_rst) begin
            state_next = S_IDLE;
            incr_byte_num = 0'b0;
        
        // Next State Logic
        end else begin
            case (state)
                S_IDLE: if (i_converter_start) state_next = S_MULT; else state_next = S_IDLE;
                S_MULT: state_next = S_WAIT;
                S_WAIT: begin
                    if (i_t_busy) state_next = S_WAIT;
                    else begin
                        // Transmitter is done, either multiply next byte or if overflow of address happened then stop
                        if ((i_addr_is_0) && (byte_num == RED))  state_next = S_IDLE;
                        else state_next = S_MULT;
                    end 
                end
                default: state_next = S_IDLE; //Should never happen. All cases covered
            endcase

            // Next byte_num logic //NOTE: Might make sense to have byte_num and addr in the same place
            case (state)
                S_MULT: incr_byte_num = 1'b1;
                default: incr_byte_num = 0'b0;
            endcase
        end

        // Control Signal Logic
        case (state)
            S_IDLE: begin
                o_ld_weights = 1'b1;
                o_t_transmit = 1'b0;
                o_addr_count = 1'b0;
            end
            S_MULT: begin
                o_ld_weights = 1'b0;
                o_t_transmit = 1'b1;
                if (byte_num == BLUE) o_addr_count = 1'b1;
                else o_addr_count = 1'b0;
            end
            S_WAIT: begin
                o_ld_weights = 1'b0;
                o_t_transmit = 1'b0;
                o_addr_count = 1'b0;
            end
            default: begin //Should never happen, all cases covered
                o_ld_weights = 1'b0;
                o_t_transmit = 1'b0;
                o_addr_count = 1'b0;
            end
        endcase
    end


endmodule
