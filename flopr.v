`timescale 1ns / 1ps

 module flopr#(parameter width = 32)(
input clk,reset,
input [width-1:0]d,
output reg [width-1:0]q
);
always@(posedge clk)
if(reset)q<=0;
else q<=d;

endmodule
