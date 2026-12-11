`timescale 1ns / 1ps

module top(
       input logic [7:0] in_litera,
       input logic [3:0] offset,
       output logic [7:0] out_litera
    );
    logic [7:0] w0,w1,w2,w4;
    logic w3;
    preprocesare p_0(
       .in_litera(in_litera),
       .out(w0)
    );
    sum_8b s0(
       .in0(w0),
       .in1(offset),
       .out0(w1)
    );
    sub_8b s_0(
       .in0(w1),
       .in1(8'd26),
       .out0(w2)
    );
     comp_greater c0(
       .in0(w1),
       .in1(8'd26),
       .out0(w3)
    
    );
    mux2_8b m0(
       .in0(w1),
       .in1(w2),
       .sel(w3),
       .out0(w4)
     );
     sum_8b s1(
       .in0(w4),
       .in1(8'd97),
       .out0(out_litera)
    );
endmodule
