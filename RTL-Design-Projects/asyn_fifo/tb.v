`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 15:47:21
// Design Name: 
// Module Name: tb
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


module tb(
);
    
reg rst;
reg rd_clk, wr_clk;
reg wr_en, rd_en;
reg [7:0] din;
wire full, empty;
wire [7:0] dout;

asyn_fifo uut (
    .rst(rst),
    .rd_clk(rd_clk),
    .wr_clk(wr_clk),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .din(din),
    .full(full),
    .empty(empty),
    .dout(dout)
);

always #5 wr_clk = ~wr_clk;
always #7 rd_clk = ~rd_clk;

initial begin

    rst = 1;
    wr_clk = 0;
    rd_clk = 0;
    wr_en = 0;
    rd_en = 0;
    din = 0;

    #20;
    rst = 0;

    
    @(negedge wr_clk);
    wr_en = 1;

    din = 10;
    @(negedge wr_clk);

    din = 20;
    @(negedge wr_clk);

    din = 30;
    @(negedge wr_clk);

    din = 40;
    @(negedge wr_clk);

    din = 50;
    @(negedge wr_clk);

    din = 60;
    @(negedge wr_clk);

    din = 70;
    @(negedge wr_clk);

    din = 80;
    @(negedge wr_clk);

    din = 90;
    @(negedge wr_clk);

    wr_en = 0;

    #40;

    // Read operation
    @(negedge rd_clk);
    rd_en = 1;

    repeat(8)
        @(negedge rd_clk);

    rd_en = 0;

    #30;
    $finish;

end

initial begin
    $monitor("Time=%0t | din=%d | dout=%d | wr_en=%b | rd_en=%b | full=%b | empty=%b",
    $time, din, dout, wr_en, rd_en, full, empty);
end

endmodule
