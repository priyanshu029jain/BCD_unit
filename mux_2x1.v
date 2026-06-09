`timescale 1ns / 1ps

module mux_2x1(
input input0, input1, s,
output y
    );
    
    wire w1,w2;
    
    and A1(w1, input1, s);
    and A2(w2, input0, ~s);
    or o1(y, w1, w2);
endmodule

//mux_2x1 MUX(.input0(), .input1(), .s(), .y());