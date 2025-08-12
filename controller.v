`timescale 1ns / 1ps

module controller(input [5:0] opcode,funct,
input zero,
output memtoreg,
output memwrite,
output pcsrc,alusrc,
output regdst,regwrite,
output [2:0]alucontrol
);
wire [1:0]aluop;
wire branch;
maindec md (opcode,memtoreg,memwrite,branch,alusrc,regdst,regwrite,aluop);
aludec ad (funct,aluop,alucontrol);
 
assign pcsrc = branch & zero;
endmodule
