`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.12.2026 11:37:41
// Design Name: 
// Module Name: alu_1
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


module alu_1(
    input [3:0] a, b,
    input [2:0] sel,
    input c_in,
    output reg [3:0] result
);

    wire [3:0] sum;
    wire [3:0] diff;
    wire c_out, b_out;

    four_bit add(a, b, c_in, sum, c_out);
    four_bit_sub sub1(a, b, 1'b0, diff, b_out);

    always @(*) begin
        case(sel)

            3'b000: result = sum;
            3'b001: result = diff;
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;

            default: result = 4'b0000;

        endcase
    end

endmodule
