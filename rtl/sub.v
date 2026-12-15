// 1-bit full subtractor
module sub (
    input  wire a,
    input  wire b,
    input  wire b_in,
    output wire b_out,
    output wire diff
);
    assign diff  = a ^ b ^ b_in;
    assign b_out = (~a & b) | (~a & b_in) | (b & b_in);
endmodule
