`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 17:12:21
// Design Name: 
// Module Name: param_counter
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


module param_counter#( parameter N =5)(
clk, rst, dir, count
    );
    input clk, rst , dir ;
    // dir =0 => up
    // dir =1=>down
    output reg [N-1:0] count;
    always@(posedge clk)begin
    if(!dir)begin
     if(rst)
      count <= 0;
      else
      count <= count+1;
      end
      else begin
      if(rst)
      count <= {N{1'b1}};
      else
      count <= count -1;
      end
      end
      
    
endmodule
