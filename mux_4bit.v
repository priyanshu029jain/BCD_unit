`timescale 1ns / 1ps

module mux_4bit(
input [3:0]input0, [3:0]input1, s,
output [3:0]y
    );
    mux_2x1 MUX1(.input0(input0[0]), .input1(input1[0]), .s(s), .y(y[0]));
    mux_2x1 MUX2(.input0(input0[1]), .input1(input1[1]), .s(s), .y(y[1]));
    mux_2x1 MUX3(.input0(input0[2]), .input1(input1[2]), .s(s), .y(y[2]));
    mux_2x1 MUX4(.input0(input0[3]), .input1(input1[3]), .s(s), .y(y[3])); 
endmodule

//mux_4bit MUX(.input0(), .input1(), .s(), .y());
