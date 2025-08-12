`timescale 1ns / 1ps

module mips_tb;

  // Inputs
  reg clk;
  reg reset;
  reg [31:0] pc;
  reg [31:0] instr;
  reg [31:0] readdata;

  // Outputs
  wire memwrite;
  wire [31:0] aluout, writedata;

  // Instantiate the MIPS module
  mips uut (
    .clk(clk),
    .reset(reset),
    .pc(pc),
    .instr(instr),
    .memwrite(memwrite),
    .aluout(aluout),
    .writedata(writedata),
    .readdata(readdata)
  );

  // Clock generation - 10ns period (100MHz)
  always #5 clk = ~clk;

  // Monitor outputs for debugging
  initial begin
    $monitor("Time:%0t | Reset:%b | PC:%h | Instr:%h | ALUOut:%h | WriteData:%h | MemWrite:%b | ReadData:%h", 
             $time, reset, pc, instr, aluout, writedata, memwrite, readdata);
  end

  initial begin
    // Initialize signals
    clk = 0;
    reset = 1;
    pc = 32'h00000000;
    instr = 32'h00000000;  // NOP initially
    readdata = 32'h00000000;

    $display("Starting MIPS Testbench...");

    // Reset pulse - hold for 2 clock cycles
    #20;
    reset = 0;
    $display("Reset released at time %0t", $time);

    // Wait one clock cycle after reset
    #10;

    // Test 1: ADD instruction - ADD $3, $1, $2
    $display("\n=== Test 1: ADD $3, $1, $2 ===");
    pc = 32'h00000000;
    instr = 32'b000000_00001_00010_00011_00000_100000;
    readdata = 32'h00000000;
    #10;

    // Test 2: Load Word - LW $2, 4($1)
    $display("\n=== Test 2: LW $2, 4($1) ===");
    pc = 32'h00000004;
    instr = 32'b100011_00001_00010_0000000000000100;
    readdata = 32'hDEADBEEF; // Example data from memory
    #10;

    // Test 3: Store Word - SW $2, 8($1)
    $display("\n=== Test 3: SW $2, 8($1) ===");
    pc = 32'h00000008;
    instr = 32'b101011_00001_00010_0000000000001000;
    readdata = 32'h00000000; // Don't care for SW
    #10;

    // Test 4: Subtract - SUB $4, $2, $1
    $display("\n=== Test 4: SUB $4, $2, $1 ===");
    pc = 32'h0000000C;
    instr = 32'b000000_00010_00001_00100_00000_100010;
    readdata = 32'h00000000;
    #10;

    // Test 5: AND - AND $5, $1, $2
    $display("\n=== Test 5: AND $5, $1, $2 ===");
    pc = 32'h00000010;
    instr = 32'b000000_00001_00010_00101_00000_100100;
    readdata = 32'h00000000;
    #10;

    // Test 6: OR - OR $6, $1, $2
    $display("\n=== Test 6: OR $6, $1, $2 ===");
    pc = 32'h00000014;
    instr = 32'b000000_00001_00010_00110_00000_100101;
    readdata = 32'h00000000;
    #10;

    // Test 7: Set Less Than - SLT $7, $1, $2
    $display("\n=== Test 7: SLT $7, $1, $2 ===");
    pc = 32'h00000018;
    instr = 32'b000000_00001_00010_00111_00000_101010;
    readdata = 32'h00000000;
    #10;

    // Test 8: Add Immediate - ADDI $8, $1, 100
    $display("\n=== Test 8: ADDI $8, $1, 100 ===");
    pc = 32'h0000001C;
    instr = 32'b001000_00001_01000_0000000001100100; // immediate = 100
    readdata = 32'h00000000;
    #10;

    // Allow some additional time to observe final outputs
    #20;

    $display("\n=== Testbench Complete ===");
    $finish;
  end

  // Optional: Generate VCD file for waveform viewing
  initial begin
    $dumpfile("mips_tb.vcd");
    $dumpvars(0, mips_tb);
  end

endmodule

