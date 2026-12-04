`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2026 10:49:01
// Design Name: 
// Module Name: fifo_machine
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


module fifo_machine( clk , rst , din, dout,wr_en , rd_en , full, empty  );
input clk ,rst , wr_en , rd_en;
input [7:0] din;
output full , empty;
output reg [7:0] dout;
reg [7:0] mem [0:7] ;
reg [3:0] rd_ptr ,wr_ptr;
always @ (posedge clk)begin 
if (rst) 
wr_ptr <=0;
else begin
if(wr_en && !full)begin
mem[wr_ptr]<= din;
wr_ptr <=wr_ptr +1;
end 
end
end 

always @ (posedge clk)begin
if (rst)
rd_ptr <=0;
else begin
if (rd_en && !empty)begin
dout <= mem[rd_ptr];
rd_ptr <=rd_ptr+1;
end 
end 
end

assign full = (wr_ptr[3] != rd_ptr[3]) &&  (wr_ptr[2:0] == rd_ptr[2:0]);

assign empty = (wr_ptr == rd_ptr);

endmodule
