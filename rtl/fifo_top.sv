`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 20:26:09
// Design Name: 
// Module Name: fifo_top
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


module fifo_top(
 input wclk,wrst,rclk,rrst, wr_en, rd_en, input [7:0]data_in, output full, empty, output [7:0]data_out
 );

 
 wire [2:0] wr_binary;
 wire [2:0] wr_gray;
 
 wire [2:0] rd_binary;
 wire [2:0] rd_gray;
 
 wire [2:0] rd_gray_sync;
 wire [2:0] wr_gray_sync;
 
    
    write_block wb(.wclk(wclk), .wrst(wrst), .wr_en(wr_en), .rd_sync(rd_gray_sync), .full(full),
    .wr_binary(wr_binary),.wr_gray(wr_gray));
    read_block rb(.rclk(rclk), .rrst(rrst), .rd_en(rd_en), .wr_sync(wr_gray_sync),.empty(empty)
    , .rd_binary(rd_binary), .rd_gray(rd_gray));
    fifo_mem buffer(.wclk(wclk), .wr_en(wr_en && !full), .rclk(rclk), .rd_en(rd_en && !empty), .din(data_in),
    .dout(data_out), .wr_address(wr_binary[1:0]), .rd_address(rd_binary[1:0]));
    fifo_r2w ff1 (.wclk(wclk),.wrst(wrst), .rd_gray(rd_gray), .rd_gray_sync(rd_gray_sync));
    fifo_w2r ff2 ( .rclk(rclk),.rrst(rrst), .wr_gray(wr_gray), .wr_gray_sync(wr_gray_sync));
    
    
endmodule