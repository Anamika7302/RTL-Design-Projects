`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 18:41:15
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


module tb(  );



reg in, clk, rst;
wire z;

S_mealy_non_over uut (
    .in(in),
    .clk(clk),
    .rst(rst),
    .z(z)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    in = 0;

    #10;
    rst = 0;

    // Input sequence: 101010
    in = 1; #10;
    in = 0; #10;
    in = 1; #10;
    in = 0; #10;
    in = 1; #10;
    in = 0; #10;

    // Another sequence
    in = 1; #10;
    in = 0; #10;
    in = 1; #10;
    in = 0; #10;

    #10;
    $finish;

end

initial begin
    $monitor("Time=%0t | rst=%b | in=%b | z=%b",
              $time, rst, in, z);
end



endmodule
