`timescale 1ns / 1ps

module full_adder(
input A, B, Cin,
output Sum, carry
    );
    wire w1,w2,w3;
    
    half_adder HA1(.a(A),.b(B),.sum(w1),.carry(w2));
    half_adder HA2(.a(w1),.b(Cin),.sum(Sum),.carry(w3));
    
    and a1(carry, w3, w2);
endmodule

//full_adder FA(.A(), .B(), .Cin(), .Sum(), .carry());