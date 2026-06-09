`timescale 1ns / 1ps

module comparetor(
input [3:0]A, [3:0]B,
output eq, Als, Agt
    );
    wire [3:0]w1, w2;
    
   ripple_adder RA1(.A(A), .B(~B), .Cin(1'b1), .S(w1), .Cout(w2));
   nor n1(eq, w1[0], w2[1], w1[2], w1[3]);
   not n2(Als, w2);
   mux_2x1 MUX1(.input0(w2), .input1(1'b0), .s(eq), .y(Agt));
   
endmodule
 
 //comparetor COM(.A(), .B(), .eq(), .Als(), .Agt());