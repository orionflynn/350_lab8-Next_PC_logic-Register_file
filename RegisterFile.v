module RegisterFile(BusA, BusB, BusW, RA, RB, RW, RegWr, Clk);
    output [63:0] BusA;
    output [63:0] BusB;
    input [63:0] BusW;
    input [4:0] RA;
    input [4:0] RB;
    input [4:0] RW;
    input RegWr;
    input Clk;
    reg [63:0] registers [31:0];
    
    assign #2 BusA = registers[RA];         
    assign #2 BusB = registers[RB];
    
    always @ (posedge Clk) begin
        
        registers[31] <= #3 0;               //Set X31 to always equal 0
        
    end
        
    always @ (negedge Clk) begin
        
        if (RegWr && (RW == 31))            //If the register to be overwritten is X31, ignore write data and keep 0
            registers[RW] <= #3 0;
            
        else if(RegWr)                      //Otherwise allow write data to overwrite the targeted register
            registers[RW] <= #3 BusW;
            
    end
endmodule
