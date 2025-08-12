`timescale 1ns / 1ps


module sl2( a,y);
input [31:0]a;
output [31:0]y;
assign y = a<<4;
endmodule
