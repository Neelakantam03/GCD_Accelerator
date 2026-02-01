//16-bit comparator

module comparator(A,B,lt,gt,eq);
  input [15:0] A,B;
  output lt,gt,eq;
  
  assign eq = (A==B);
  assign lt = A<B;
  assign gt = A>B;
  
endmodule