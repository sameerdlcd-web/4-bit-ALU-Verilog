`timescale 1ns / 1ps

module alu_tb;

    reg  [3:0] a, b;
    reg  [2:0] sel;
    reg        c_in;
    wire [3:0] result;

    // Unit Under Test
    alu uut (
        .a(a),
        .b(b),
        .sel(sel),
        .c_in(c_in),
        .result(result)
    );

    initial begin
        // Initialize all testbench inputs.
        a    = 4'b0000;
        b    = 4'b0000;
        sel  = 3'b000;
        c_in = 1'b0;

        // Addition: 3 + 2 = 5
        #10;
        a = 4'd3;
        b = 4'd2;
        sel = 3'b000;

        // Subtraction: 4 - 2 = 2
        #10;
        a = 4'd4;
        b = 4'd2;
        sel = 3'b001;

        // AND: 0001 & 0010 = 0000
        #10;
        a = 4'b0001;
        b = 4'b0010;
        sel = 3'b010;

        // OR: 0101 | 0011 = 0111
        #10;
        a = 4'b0101;
        b = 4'b0011;
        sel = 3'b011;

        // XOR: 0101 ^ 0011 = 0110
        #10;
        a = 4'b0101;
        b = 4'b0011;
        sel = 3'b100;

        #10;
        $finish;
    end

    initial begin
        $monitor("Time=%0t A=%b B=%b SEL=%b C_IN=%b RESULT=%b",
                 $time, a, b, sel, c_in, result);
    end

endmodule
