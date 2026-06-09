`timescale 1ns / 1ps

module ripple_adder(
input [3:0]A, [3:0]B, Cin,
output [3:0]S, Cout
    );
    wire w1,w2,w3;
    
    full_adder FA1(.A(A[0]), .B(B[0]), .Cin(Cin), .Sum(S[0]), .carry(w1));
    full_adder FA2(.A(A[1]), .B(B[1]), .Cin(w1), .Sum(S[1]), .carry(w2));
    full_adder FA3(.A(A[2]), .B(B[2]), .Cin(w2), .Sum(S[2]), .carry(w3));
    full_adder FA4(.A(A[3]), .B(B[3]), .Cin(w3), .Sum(S[3]), .carry(Cout));
endmodule

//ripple_adder RA(.A(), .B(), .Cin(), .S(), .Cout());