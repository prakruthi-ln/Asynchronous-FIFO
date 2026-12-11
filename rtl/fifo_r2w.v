`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:33:12
// Design Name: 
// Module Name: fifo_r2w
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

module fifo_r2w(
input wclk,wrst,
input [2:0]rd_gray,
output reg[2:0] rd_gray_sync
    );
 reg [2:0]q1;
 always@(posedge wclk or posedge wrst)begin
 if(wrst)begin
 q1<=0;
 rd_gray_sync<=0;
 end
 else begin
 q1<=rd_gray;
 rd_gray_sync<=q1;
 end
 end
endmodule

