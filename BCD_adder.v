`timescale 1ns / 1ps

module BCD_adder(
input [3:0]A, [3:0]B, Cin,
output [3:0]SUM, Cout
    );
    wire w1,w2,w3;
    wire [3:0]wb1;
    wire [3:0]wb2;
    
    ripple_adder RA1(.A(A), .B(B), .Cin(Cin), .S(wb1), .Cout(w1));
    comparetor COM(.A(4'b1010), .B(wb1), .eq(), .Als(), .Agt(w2));
    and A1(w3, w2, ~w1);
    mux_4bit MUX(.input0(4'b0110), .input1(4'b0000), .s(w3), .y(wb2));
    ripple_adder RA2(.A(wb2), .B(wb1), .Cin(1'b0), .S(SUM), .Cout(w4));
    or o1(Cout, w4, w1);
    
endmodule
