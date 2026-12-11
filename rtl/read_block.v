`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:31:47
// Design Name: 
// Module Name: read_block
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

module read_block(
input rclk, rd_en,rrst,input [2:0] wr_sync,output reg empty,
  output reg [2:0] rd_binary,reg [2:0] rd_gray );

wire [2:0] rd_binary_nxt;
wire [2:0] rd_gray_nxt;
wire empty_nxt;

always@(posedge rclk or posedge rrst)
begin
if(rrst)
begin
rd_binary<=0;
rd_gray<=0;
empty<=1;
end
else begin
rd_binary<=rd_binary_nxt;
rd_gray<=rd_gray_nxt;
empty<=empty_nxt;
end
end

assign rd_binary_nxt=(rd_en && !empty)? rd_binary+3'b001:rd_binary;
assign rd_gray_nxt=(rd_binary_nxt>>1)^rd_binary_nxt;
assign empty_nxt=(rd_gray_nxt==wr_sync);
endmodule


