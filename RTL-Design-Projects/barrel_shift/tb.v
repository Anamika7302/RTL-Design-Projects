`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 16:02:58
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
reg [3:0] A;
reg [1:0] S;
reg dir;
wire [3:0] Y;

barrel_shift uut(A, S, dir, Y);

initial begin

    A = 4'b1011;

    dir = 0;  // Right shift

    S = 0;
    #10;
    S = 1;
    #10;
    S = 2;
    #10;
    S = 3;
    #10;

    dir = 1;  // Left shift

    S = 0;
    #10;
    S = 1;
    #10;
    S = 2;
    #10;
    S = 3;
    #10;

    $finish;

end

initial begin
    $monitor("A=%b S=%d dir=%b Y=%b", A, S, dir, Y);
end

endmodule


