module alu (
input wire [31:0] srcA,srcB,
input wire [2:0] alucontrol,
output reg [31:0] aluout , 
output wire zero
);

always @(*)
    begin  
                case (alucontrol)
                3'b000:aluout =srcA & srcB;
                3'b001:aluout =srcA | srcB;
                3'b010:aluout =srcA + srcB;
                3'b011:aluout =32'h00000000 ;//not used
                3'b100:aluout =srcA - srcB;
                3'b101:aluout =srcA[15:0] * srcB[15:0];
                3'b110:aluout =(srcA<srcB)? 1: 0;//stl
                3'b111:aluout =32'h00000000 ;//not used
                endcase

            
    end
    
assign zero=(aluout==0)? 1: 0;

endmodule 