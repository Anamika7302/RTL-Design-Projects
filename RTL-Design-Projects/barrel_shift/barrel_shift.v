`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 16:02:42
// Design Name: 
// Module Name: barrel_shift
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

// Bidirectional barrel shifter
module barrel_shift(input  [3:0] A,input  [1:0] S,
   input  dir,  // 0: Shift Right, 1: Shift Left
     output [3:0] Y  );
     
    wire [3:0] a_rev;
    wire [3:0] stage1;
    wire [3:0] shift_out;
//Step 1:Pre-reverse
    mux2to1 mux_pre_0 (.in0(A[0]), .in1(A[3]), .sel(dir), .y(a_rev[0]));
    mux2to1 mux_pre_1 (.in0(A[1]), .in1(A[2]), .sel(dir), .y(a_rev[1]));
    mux2to1 mux_pre_2 (.in0(A[2]), .in1(A[1]), .sel(dir), .y(a_rev[2]));
    mux2to1 mux_pre_3 (.in0(A[3]), .in1(A[0]), .sel(dir), .y(a_rev[3]));
// Step 2: Core Right Shifter (operates on a_rev)
    mux2to1 mux_s1_b0 (.in0(a_rev[0]), .in1(a_rev[1]), .sel(S[0]), .y(stage1[0]));
    mux2to1 mux_s1_b1 (.in0(a_rev[1]), .in1(a_rev[2]), .sel(S[0]), .y(stage1[1]));
    mux2to1 mux_s1_b2 (.in0(a_rev[2]), .in1(a_rev[3]), .sel(S[0]), .y(stage1[2]));
    mux2to1 mux_s1_b3 (.in0(a_rev[3]), .in1(1'b0),     .sel(S[0]), .y(stage1[3]));
    mux2to1 mux_s2_b0 (.in0(stage1[0]), .in1(stage1[2]), .sel(S[1]), .y(shift_out[0]));
    mux2to1 mux_s2_b1 (.in0(stage1[1]), .in1(stage1[3]), .sel(S[1]), .y(shift_out[1]));
    mux2to1 mux_s2_b2 (.in0(stage1[2]), .in1(1'b0),      .sel(S[1]), .y(shift_out[2]));
    mux2to1 mux_s2_b3 (.in0(stage1[3]), .in1(1'b0),      .sel(S[1]), .y(shift_out[3]));
    
     // Step 3: Post-reversal (if dir = 1, reverse shift_out back)
    mux2to1 mux_post_0 (.in0(shift_out[0]), .in1(shift_out[3]), .sel(dir), .y(Y[0]));
    mux2to1 mux_post_1 (.in0(shift_out[1]), .in1(shift_out[2]), .sel(dir), .y(Y[1]));
    mux2to1 mux_post_2 (.in0(shift_out[2]), .in1(shift_out[1]), .sel(dir), .y(Y[2]));
    mux2to1 mux_post_3 (.in0(shift_out[3]), .in1(shift_out[0]), .sel(dir), .y(Y[3]));
endmodule
