// 4-bit ALU: arithmetic and bitwise logic operations
module alu (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] sel,
    input  wire       c_in,
    output reg  [3:0] result
);
    wire [3:0] sum;
    wire [3:0] diff;
    wire c_out;
    wire b_out;

    four_bit add (
        .a(a), .b(b), .c_in(c_in), .sum(sum), .c_out(c_out)
    );

    // Normal A - B subtraction: borrow-in is tied low.
    four_bit_sub subtract (
        .a(a), .b(b), .b_in(1'b0), .diff(diff), .b_out(b_out)
    );

    always @(*) begin
        case (sel)
            3'b000: result = sum;
            3'b001: result = diff;
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            default: result = 4'b0000;
        endcase
    end
endmodule
