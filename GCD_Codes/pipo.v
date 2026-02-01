module pipo(clk,load,data_in,data_out);
  input[15:0] data_in;
  input clk,load;
  output reg [15:0] data_out;
  
  always@(posedge clk)
    if(load)
      data_out <= data_in;
endmodule