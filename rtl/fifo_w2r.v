`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:33:53
// Design Name: 
// Module Name: fifo_w2r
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


module fifo_w2r(
input rclk,rrst,
input [2:0]wr_gray,
output reg [2:0] wr_gray_sync
    );
reg [2:0]q1;
always@(posedge rclk or posedge rrst) begin
if(rrst)begin
q1<=0;
wr_gray_sync<=0;
end
else begin
q1<=wr_gray;
wr_gray_sync<=q1;
end
end
endmodule

