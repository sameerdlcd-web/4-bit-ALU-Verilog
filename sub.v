`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.12.2026 11:17:47
// Design Name: 
// Module Name: sub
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

module sub(
    input a, b, b_in,
    output b_out, diff
);

    assign diff = a ^ b ^ b_in;

    assign b_out = (~a & b) |
                   (~a & b_in) |
                   (b & b_in);

endmodule

module four_bit_sub(input [3:0]a,b,
                input b_in,
                output[3:0]diff,
                output b_out);
wire c1,c2,c3;
sub fs0(a[0],b[0],b_in,diff[0],c1);
sub fs1(a[1],b[1],c1,diff[1],c2);
sub fs2(a[2],b[2],c2,diff[2],c3);
sub fs3(a[3],b[3],c3,diff[3],b_out);

endmodule

