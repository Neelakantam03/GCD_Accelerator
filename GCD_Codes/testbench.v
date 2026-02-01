

`include "Datapath.v"
`include "Controlpath.v"
module test;
  
  reg [15:0]  data_in;
  reg start,clk;
  
  wire loadA,loadB,selA,selB,sel_in,done;
  
  wire lt,gt,eq;
  
  
  
Datapath d1(.data_in(data_in),.loadA(loadA),.loadB(loadB),.selA(selA),
           .selB(selB),.lt(lt),.gt(gt),.eq(eq),.sel_in(sel_in),.clk(clk));
  
Controlpath  c1(.start(start),.clk(clk),.lt(lt),.gt(gt),.eq(eq),
                .loadA(loadA),.loadB(loadB),.selA(selA),.selB(selB),.sel_in(sel_in),.done(done));
  initial begin
    
    clk = 1'b0;
  end
  
  always #5 clk = ~clk;
  
  
  task GCD;
   
  input [15:0] dataA;
  input [15:0] dataB;
  
  begin
    $display("---------------------------------------------");
    
    $display("GCD of %0d ,%0d",dataA,dataB);
    
    
    wait(loadA==1'b1);
      
      data_in = dataA;
    @(posedge clk);
    
    
    wait(loadB == 1'b1);
     
    data_in = dataB;
    @(posedge clk);
    
    
    wait(done ==1'b1);
    
    $display("the GCD value is %0d",d1.aout);
    
    @(posedge clk);
    
  end
  endtask
              
              
   initial begin
     
     start =1'b0;
     data_in =1'b0;
     
     #10 start =1'b1;
     
     GCD(16'd143, 16'd78);
     GCD(16'd50, 16'd10);
     GCD(16'd17, 16'd13);
     GCD(16'd100, 16'd100);
     GCD(16'd24, 16'd60);
     GCD(16'd1, 16'd255);
     GCD(16'd1024, 16'd128);
     
     $display("testing completed");
     
     $finish;
     
   end
              
   initial begin
     $dumpfile("gcd.vcd");
     $dumpvars(0,test);
   end
  
endmodule