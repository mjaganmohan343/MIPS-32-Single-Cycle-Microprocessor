`timescale 1ns / 1ps


module maindec(
input [5:0]op,
output memtoreg,memwrite,
output branch,alusrc,
output regdst,regwrite,
output [1:0]aluop // 2bits
    );
  reg[7:0]controls;
  assign{regwrite,regdst,alusrc,branch,memwrite,memtoreg,aluop}= controls;
    always@(*)begin 
    case(op)
    6'b000000 : controls <= 8'b11000010;//rtyp(if aluop = 10)it means we are insisting to check the fucntion
    6'b100011 : controls <= 8'b10100100;//LW
    6'b101011 : controls <= 8'b00101000;//SW
    6'b000100 : controls <= 8'b10100100;//BEQ
    6'b001000 : controls <= 8'b10100000;//ADDI
    default : controls <= 8'bxxxxxxxx;    
    endcase
    end
    
    
endmodule
