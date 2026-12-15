// 1-bit full adder
module fa (
    input  wire a,
    input  wire b,
    input  wire c_in,
    output wire c_out,
    output wire sum
);
    assign sum   = a ^ b ^ c_in;
    assign c_out = (a & b) | (b & c_in) | (a & c_in);
endmodule
