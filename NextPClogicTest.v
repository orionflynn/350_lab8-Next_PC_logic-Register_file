`timescale 1ns / 1ps

`define STRLEN 32
module NextPClogicTest_v;

	initial //This initial block used to dump all wire/reg values to dump file
     begin
      $dumpfile("NextPClogicTest_.vcd");
      $dumpvars(0, NextPClogicTest_v);
     end
     
	task passTest;
		input [64:0] actualOut, expectedOut;
		input [`STRLEN*15:0] testType;
		inout [7:0] passed;
	
		if(actualOut == expectedOut) begin $display ("%s passed", testType); passed = passed + 1; end
		else $display ("%s failed: %x should be %x", testType, actualOut, expectedOut);
	endtask
	
	task allPassed;
		input [7:0] passed;
		input [7:0] numTests;
		
		if(passed == numTests) $display ("All tests passed");
		else $display("Some tests failed");
	endtask

	// Inputs
	reg [63:0] CurrentPC;
	reg [63:0] SignExtImm64;
	reg Branch;
	reg ALUZero;
	reg Uncondbranch;
	reg [7:0] passed;
	// Outputs
	wire [63:0] NextPC;

	// Instantiate the Unit Under Test (UUT)
	NextPClogic uut (
		.CurrentPC(CurrentPC), 
		.SignExtImm64(SignExtImm64), 
		.Branch(Branch), 
		.ALUZero(ALUZero), 
		.Uncondbranch(Uncondbranch),
		.NextPC(NextPC)
	);

	initial begin
		// Initialize Inputs
		CurrentPC = 0;
		SignExtImm64 = 0;
		Branch = 0;
		passed = 0;
		ALUZero = 0;
		Uncondbranch =0;
		
        // Test Cases:
		{CurrentPC, SignExtImm64, Branch, ALUZero, Uncondbranch} = {64'h0, 64'h0, 1'b0, 1'b0, 1'b0}; #40; passTest(NextPC, 64'd4, "Test 1: PC + 4 from memory 0", passed);               //Normal PC increment
		{CurrentPC, SignExtImm64, Branch, ALUZero, Uncondbranch} = {64'hFF, 64'h1, 1'b1, 1'b0, 1'b0}; #40; passTest(NextPC, 64'h103, "Test 2: Branch true, but no ALUzero", passed);     //Branch true but ALUzero false
		{CurrentPC, SignExtImm64, Branch, ALUZero, Uncondbranch} = {64'hFF, 64'h1, 1'b0, 1'b1, 1'b0}; #40; passTest(NextPC, 64'h103, "Test 3: ALUzero true, but no Branch", passed);     //ALUzero true but Branch false
		{CurrentPC, SignExtImm64, Branch, ALUZero, Uncondbranch} = {64'hFF, 64'h3, 1'b1, 1'b1, 1'b0}; #40; passTest(NextPC, 64'h10B, "Test 4: Branch true, ALUzero true", passed);       //Branch true and ALUzero true
		{CurrentPC, SignExtImm64, Branch, ALUZero, Uncondbranch} = {64'hFF, 64'h3, 1'b0, 1'b0, 1'b1}; #40; passTest(NextPC, 64'h10B, "Test 5: Uncondbranch true", passed);               //Uncondbranch true

		allPassed(passed, 5);
	end
      
endmodule

