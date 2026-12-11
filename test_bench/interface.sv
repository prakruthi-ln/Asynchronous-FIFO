`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:35:31
// Design Name: 
// Module Name: interface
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

interface fifo_if(input logic wclk,input logic rclk);

logic wrst,rrst,wr_en,rd_en;
logic [7:0]data_in, data_out;
logic full, empty;

clocking wcb@(posedge wclk);
default input #1step output #0;
output data_in,wr_en;
input full;
endclocking

clocking rcb @(posedge rclk);
default input #1step output #0;
output rd_en;
input data_out,empty;
endclocking

clocking wr_mon @(posedge wclk);
default input #1step ;
input wr_en, data_in,full;
endclocking

clocking mon@(posedge rclk);
default input #1step ;
input rd_en, data_out, empty;
endclocking

modport tb(clocking wcb,clocking rcb,
output wrst,rrst);

endinterface
