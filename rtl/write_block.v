`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:30:53
// Design Name: 
// Module Name: write_block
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


module write_block(
input wclk,wrst,wr_en,input[2:0] rd_sync, output reg full, output reg [2:0] wr_binary
, output reg[2:0] wr_gray
    );
wire [2:0] wr_binary_nxt;
 wire [2:0] wr_gray_nxt;
 wire full_nxt;
 always@(posedge wclk or posedge wrst) begin
 if(wrst)begin
 wr_binary<=0;
 wr_gray<=0;
 full<=0;
 end
 
 else begin
 wr_binary<=wr_binary_nxt;
 wr_gray<=wr_gray_nxt;
 full<=full_nxt;
 end
 end
 assign wr_binary_nxt=(wr_en &!full)? wr_binary+3'b001:wr_binary;
 assign wr_gray_nxt=(wr_binary_nxt>>1)^wr_binary_nxt;
 assign full_nxt=(wr_gray_nxt == {~rd_sync[2:1], rd_sync[0]});

endmodule