module NextPClogic(NextPC, CurrentPC, SignExtImm64, Branch, ALUZero, Uncondbranch); 
   input [63:0] CurrentPC, SignExtImm64; 
   input 	Branch, ALUZero, Uncondbranch; 
   output reg [63:0] NextPC; 

   always@(*) 
      begin
         
         if (Uncondbranch || (Branch && ALUZero))           //Check for conditions for either branch type
            NextPC = CurrentPC + (SignExtImm64 <<2);   
            
            
         else 
            NextPC = CurrentPC + 4;                        //Increment PC normally if no branch
      end

endmodule
