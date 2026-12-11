`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:32:29
// Design Name: 
// Module Name: fifo_mem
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


module fifo_mem( input wclk,wr_en,rclk,rd_en , input[7:0]din, output reg[7:0] dout,
input  [1:0]wr_address,input [1:0]rd_address

);

parameter depth=4;
parameter width=8;
reg [width-1:0] mem[0:depth-1];
 
always@(posedge wclk) 
begin 
if(wr_en)
begin 
mem[wr_address]<=din;
end
end
always@(posedge rclk)
begin
if(rd_en) begin
dout<=mem[rd_address];
end
end
endmodule
