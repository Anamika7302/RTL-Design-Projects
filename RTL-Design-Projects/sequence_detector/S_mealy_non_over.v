`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.10.2026 10:25:23
// Design Name: 
// Module Name: S_mealy_non_over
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

// to detct 1010 
module S_mealy_non_over(
in, clk , rst, z
    );
    input clk , rst, in ;
    output reg z;
    localparam S0 = 3'd0, S1=3'd1, S2=3'd2, S3=3'd3,S4= 3'd4;
    reg [2:0] state , nstate;
    always @ (posedge clk)begin 
    if (rst)
    state <= S0;
    else
    state<= nstate;
    end
    
    always @ (*)begin
   case(state)
   S0: nstate = in? S0:S1;
   S1 : nstate = in ? S2:S1;
   S2: nstate = in ? S0: S3;
   S3 : nstate = in? S2:S4;
   S4 : nstate = in? S0:S1;
   default : nstate = S0;
   endcase
   end
   
   always @ (*)begin
   case(state)
   S0:z=0;
   S1:z=0;
   S2:z=0;
   S3:z=0;
   S4: z= in ?1:0;
   default : z=0;
   endcase
   end
   
endmodule
