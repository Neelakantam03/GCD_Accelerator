module Controlpath(start,clk,lt,gt,eq,loadA,loadB,selA,selB,sel_in,done);
  
  input start,clk;
  
  input lt,gt,eq;
  
  output  reg loadA,selA,selB,sel_in,done;
  output reg loadB;
  
  
  reg [2:0] state ,next_state;
  
  
    // S0: Idle
    // S1: Load A
    // S2: Load B
    // S3: Compare
    // S4: Perform B = B - A
    // S5: Perform A = A - B
    // S6: Done
  localparam s0 = 3'b000,
             s1 = 3'b001,
             s2 = 3'b010,
             s3 = 3'b011,
             s4 = 3'b100,
             s5 = 3'b101,
             s6 = 3'b110;
  
  
  //present_state(registers)
  always@(posedge clk)
    state <=next_state;
  
  
  //next_state
  always@(*) begin
    case(state)
      s0:
        if(start) next_state = s1;
        else      next_state =  s0;
      s1: next_state = s2; //load A and go to next_state
      
      s2:next_state =s3; // load B value and go to compare state
      
      s3: if(eq) next_state = s6;  //A==B the result is done
      else if(lt)     next_state = s4; //A<B then B =B-A 
      else if(gt)     next_state = s5; //A>B then A= A-B
          else next_state = s3;
      
      s4: next_state=s3;
      
      s5: next_state = s3;
      
      s6:next_state = s0; //DONE State
      
      default:next_state = s0;
      
    endcase
  end
  
  //output logic
  
  always@(*) begin
    
    //default valuesto avoid latch conditon
    loadA =1'b0;
    loadB = 1'b0;
    selA = 1'b0;
    selB = 1'b0;
    sel_in =1'b0; //default to subout
    done =1'b0;
    
    
    case(state)
      
      s0:begin
         //idle 
      end
      s1:begin
          sel_in =1'b1;
          loadA = 1'b1; //setup tot load A
        
      end
      s2: begin
           sel_in =1'b1; //loaded A value and setup to B
         loadB = 1'b1;
      end
      s3: begin
          // loaded B value
        
        // Compare state.
                // Do nothing. Next-state logic handles the branch.
      end
       s4: begin  //B=B-A
          selA = 1'b1;
          selB = 1'b0;
          loadB =1'b1;
       end
      
      s5: begin   //A=A-B
          selA = 1'b0;
          selB = 1'b1;
          loadA = 1'b1;
      end
      s6: begin
          done = 1'b1;
      end
    endcase
  end
endmodule
     
      