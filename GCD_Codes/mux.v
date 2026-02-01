//16-bit 2by1 multiplexer

module mux(out,sel,in1,in2);
  input [15:0] in1,in2;
  input sel;
  output [15:0] out;
  
  assign out = sel?in2:in1;
  
endmodule