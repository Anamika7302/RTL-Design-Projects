
`timescale 1ns / 1ps

module tb_fifo_machine;

reg clk, rst;
reg [7:0] din;
reg wr_en, rd_en;

wire [7:0] dout;
wire full, empty;

// DUT
fifo_machine uut (
    .clk(clk),
    .rst(rst),
    .din(din),
    .dout(dout),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .full(full),
    .empty(empty)
);

// Clock
always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    din = 0;
    wr_en = 0;
    rd_en = 0;

    // Reset
    #12;
    rst = 0;

    

    repeat(8) begin
        @(negedge clk);
        wr_en = 1;
        din = din + 10;
    end

    @(negedge clk);
    wr_en = 1;
    din = 90;

    @(posedge clk);
  
    

    // Stop writing
    @(negedge clk);
    wr_en = 0;

    // Read 8 values
   

    repeat(8) begin
        @(negedge clk);
        rd_en = 1;

        @(posedge clk);
        #1;
        $display("dout=%d | empty=%b", dout, empty);
    end

    @(negedge clk);
    rd_en = 0;

    #20;
  

    $finish;

end

initial begin
    $monitor("Time=%0t | wr_en=%b | rd_en=%b | din=%d | full=%b | empty=%b",
             $time, wr_en, rd_en, din, full, empty);
end

endmodule
