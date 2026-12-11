`timescale 1ns / 1ps

module preprocesare(
       input logic [7:0] in_litera,
       output logic [7:0] out
    );
     
    logic w0;
    logic [7:0] w1,w2,w3,w4;
    
    comp_greater c0(
       .in0(in_litera),
       .in1(8'd95),
       .out0(w0)
    
    );
    demux2_8b d0(
       .in0(in_litera),
       .sel(w0),
       .out0(w1),
       .out1(w2)
    );
    
    sub_8b s0(
       .in0(w1),
       .in1(8'd65),
       .out0(w3)
    );
    
     sub_8b s1(
       .in0(w2),
       .in1(8'd97),
       .out0(w4)
    );

     mux2_8b m0(
       .in0(w3),
       .in1(w4),
       .sel(w0),
       .out0(out)
     );
endmodule
