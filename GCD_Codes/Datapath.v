

`include "mux.v"
`include "comparator.v"
`include "pipo.v"
`include "subtractor.v"



//GCD Datapath

module Datapath(data_in,loadA,loadB,selA,selB,lt,gt,eq,sel_in,clk);
  
  output lt,gt,eq;
  
  input loadA,loadB,selA,selB,sel_in,clk;
  
  input [15:0] data_in;
  
  wire [15:0] aout,bout,x,y,subout,bus;
  
  
  pipo A(.clk(clk),.load(loadA),.data_in(bus),.data_out(aout));
  
  pipo B (.clk(clk),.load(loadB),.data_in(bus),.data_out(bout));
  
  comparator c(.A(aout),.B(bout),.lt(lt),.gt(gt),.eq(eq));
  
  mux m1(.out(x),.sel(selA),.in1(aout),.in2(bout));
  
  mux m2(.out(y),.sel(selB),.in1(aout),.in2(bout));
  
  
  subtractor sub(.subout(subout),.A(x),.B(y));
  
  mux uxd(.out(bus),.sel(sel_in),.in1(subout),.in2(data_in));
  
  
endmodule
