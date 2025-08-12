`timescale 1ns / 1ps


module mips(
input clk,reset,
input[31:0]pc,
input [31:0]instr,
output memwrite,
output [31:0]aluout,writedata,
input [31:0]readdata
    );
    
  wire memtoreg, branch,alusrc, regdst, regwrite;

wire [2:0] alucontrol;
// controller
controller c(instr[31:26], instr[5:0], zero,memtoreg, memwrite, pcsrc,alusrc, regdst, regwrite,alucontrol);
// datapath
datapath dp(clk, reset, memtoreg, pcsrc,alusrc, regdst, regwrite,alucontrol,zero, pc, instr,aluout, writedata, readdata);

endmodule  
 
    

