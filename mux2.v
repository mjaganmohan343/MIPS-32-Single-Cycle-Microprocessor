`timescale 1ns / 1ps
module mux2#(parameter width=32)(
input s,
input [width-1:0]a,b,
output [width-1:0]y );
    assign y = s?b:a;
endmodule
