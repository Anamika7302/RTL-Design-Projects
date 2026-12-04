`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 17:34:50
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
reg clk, rst;
reg sli, sri;
reg [3:0] in;
reg [1:0] S;

wire [3:0] out;
wire slo, sro;

// DUT
usr uut (
    .clk(clk),
    .rst(rst),
    .sli(sli),
    .slo(slo),
    .sri(sri),
    .sro(sro),
    .out(out),
    .in(in),
    .S(S)
);


always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    sli = 0;
    sri = 0;
    in = 0;
    S = 0;


    #10;
    rst = 0;

    // Parallel Load
    S = 2'b11;
    in = 4'b1011;
    #10;

    // Hold
    S = 2'b00;
    #10;

    // Right Shift
    S = 2'b01;
    sri = 1;
    #10;

    // Left Shift
    S = 2'b10;
    sli = 1;
    #10;

    // Parallel Load another value
    S = 2'b11;
    in = 4'b1100;
    #10;

    // Hold
    S = 2'b00;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t | S=%b | in=%b | sli=%b | sri=%b | out=%b | slo=%b | sro=%b",
    $time, S, in, sli, sri, out, slo, sro);
end



endmodule
