`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.12.2026 10:57:24
// Design Name: 
// Module Name: alu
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


module fa( input a,b,c_in,
                      output c_out,sum

    );
    assign sum=a^b^c_in;
    assign c_out=(a&b)|(b&c_in)|(a&c_in);
endmodule

module four_bit(input [3:0]a,b,
                input c_in,
                output[3:0]sum,
                output c_out);
wire c1,c2,c3;
fa fa0(a[0],b[0],c_in,sum[0],c1);
fa fa1(a[1],b[1],c1,sum[1],c2);
fa fa2(a[2],b[2],c2,sum[2],c3);
fa fa3(a[3],b[3],c3,sum[3],c_out);

endmodule
                
