`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 17:34:27
// Design Name: 
// Module Name: usr
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module usr(
clk,rst , sli, slo, sri, sro, out, in ,S
    );
    input clk ,rst , sli, sri;
    input [3:0]in;
    input [1:0]S;
    output reg[3:0] out;
    output slo, sro;
    assign slo = out[0];
    assign sro = out[3];
    
    always @(posedge clk) begin
    if (rst)
    out <= 4'b0000;
    else begin
    case(S)
    2'b00: out <= out;// hold
    2'b01: out <={sri,out[3:1]};// right shift
    2'b10: out <= {out[2:0],sli};// left shift
    2'b11 : out <=in;// parallel load
    default : out<= 4'b0000;
    endcase
    end
    end
    
endmodule
