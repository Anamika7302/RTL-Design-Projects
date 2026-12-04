`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 15:46:53
// Design Name: 
// Module Name: asyn_fifo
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


module asyn_fifo(
rst,rd_clk,wr_clk,wr_en,rd_en,din,full,empty,dout
    );
    
    input rst,rd_clk,wr_clk,wr_en,rd_en;
input [7:0]din;
output reg full,empty;
output reg [7:0]dout;
reg [7:0]mem[0:7];
reg [3:0] rd_ptr_bin, rd_ptr_gray, rd_ptr_sync1, rd_ptr_sync2;
reg [3:0] wr_ptr_bin, wr_ptr_gray, wr_ptr_sync1, wr_ptr_sync2;

wire [3:0] wr_ptr_gray_next,wr_ptr_bin_next;
wire [3:0] rd_ptr_gray_next,rd_ptr_bin_next;
assign wr_ptr_bin_next = wr_ptr_bin + (wr_en&&!full);
assign rd_ptr_bin_next = rd_ptr_bin + (rd_en&&!empty);

assign wr_ptr_gray_next =  wr_ptr_bin_next^(wr_ptr_bin_next>>1);
assign rd_ptr_gray_next =  rd_ptr_bin_next^(rd_ptr_bin_next>>1);

//synchroniser for read
always@(posedge wr_clk or posedge rst) begin 
if(rst) begin
rd_ptr_sync1<=0;
rd_ptr_sync2<=0;
end
else begin
rd_ptr_sync1<=rd_ptr_gray;
rd_ptr_sync2<=rd_ptr_sync1;
end
end

//synchroniser for write
always@(posedge rd_clk or posedge rst) begin 
if(rst) begin
wr_ptr_sync1<=0;
wr_ptr_sync2<=0;
end
else begin
wr_ptr_sync1<=wr_ptr_gray;
wr_ptr_sync2<=wr_ptr_sync1;
end
end

//write operation and full generation 
always@(posedge wr_clk or posedge rst) begin
if(rst) begin
full <=0;
wr_ptr_bin <=0;
wr_ptr_gray <=0;
end
else begin 
wr_ptr_bin <= wr_ptr_bin_next;
wr_ptr_gray <= wr_ptr_gray_next;
if (wr_en&&!full) begin 
mem[wr_ptr_bin[2:0]]<=din;
end 
full <= (wr_ptr_gray_next==({~rd_ptr_sync2[3:2],rd_ptr_sync2[1:0]}));
end

end

//read operation and empty generation 
always@(posedge rd_clk or posedge rst) begin
if(rst) begin
empty <=1;
rd_ptr_bin <=0;
rd_ptr_gray <=0;
end
else begin 
rd_ptr_bin <= rd_ptr_bin_next;
rd_ptr_gray <= rd_ptr_gray_next;
if (rd_en&&!empty) begin 
dout<=mem[rd_ptr_bin[2:0]];
end 
empty <= (rd_ptr_gray_next==wr_ptr_sync2);
end

end



endmodule


