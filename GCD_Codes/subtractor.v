//16-bit subtractor

module subtractor(subout,A,B);
  input[15:0] A,B;
  output[15:0] subout ;
  
  assign subout = A-B;
  
endmodule