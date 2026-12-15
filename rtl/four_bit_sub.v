// 4-bit ripple-borrow subtractor built from four 1-bit full subtractors
module four_bit_sub (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       b_in,
    output wire [3:0] diff,
    output wire       b_out
);
    wire b1, b2, b3;

    sub fs0 (.a(a[0]), .b(b[0]), .b_in(b_in), .diff(diff[0]), .b_out(b1));
    sub fs1 (.a(a[1]), .b(b[1]), .b_in(b1),  .diff(diff[1]), .b_out(b2));
    sub fs2 (.a(a[2]), .b(b[2]), .b_in(b2),  .diff(diff[2]), .b_out(b3));
    sub fs3 (.a(a[3]), .b(b[3]), .b_in(b3),  .diff(diff[3]), .b_out(b_out));
endmodule
