`timescale 1ns / 1ps

module testbench();
      logic [7:0] in_litera;
      logic [3:0] offset;
      logic [7:0] out_litera;
      
    top top_dut(.*);
     
    initial #65 $stop();
    initial begin
       offset=0;
       #20 offset=4;
       #30 offset=10;
    end
    
    initial begin
       in_litera="a";
       #5 in_litera="b";
       #5 in_litera="c";
       #10 in_litera="a";
       #5 in_litera="b";
       #5 in_litera="x";
       #5 in_litera="y";
       #5 in_litera="z";
       #10 in_litera="a";
       #5 in_litera="b";
    end
    
   initial begin
       out_litera="a";
       #5 out_litera="b";
       #5 out_litera="c";
       #10 out_litera="e";
       #5 out_litera="f";
       #5 out_litera="b";
       #5 out_litera="c";
       #5 out_litera="d";
       #10 out_litera="k";
       #5 out_litera="l";
    end
endmodule
