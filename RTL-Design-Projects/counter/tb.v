`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 17:12:40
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


module tb( );


reg clk, rst, dir;
wire [4:0] count;

// DUT
param_counter uut (
    .clk(clk),
    .rst(rst),
    .dir(dir),
    .count(count)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    dir = 0;

    // Reset and UP counting
    #10;
    rst = 0;

    #50;

    // Reset and DOWN counting
    dir = 1;
    rst = 1;

    #10;
    rst = 0;

    #50;

    $finish;

end

initial begin
    $monitor("Time=%0t | rst=%b | dir=%b | count=%b",
              $time, rst, dir, count);
end



endmodule
