`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 20:38:59
// Design Name: 
// Module Name: tb_top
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


module tb_top();
logic wclk,rclk;
always #5 wclk=~wclk;
always #10 rclk=~rclk;
fifo_if intf(wclk,rclk);
fifo_top dut(
  .wclk(intf.wclk),.wrst(intf.wrst),.rclk(intf.rclk),.rrst(intf.rrst),
  . wr_en(intf.wr_en),. rd_en(intf.rd_en),.data_in(intf.data_in), .full(intf.full)
  , .empty(intf.empty),.data_out(intf.data_out));
 mailbox #(transaction)wg2d;
mailbox #(transaction)rg2d;
mailbox #(transaction) mon2scb;
generator gen;
driver dv;
monitor mn;
scoreboard sb;

  initial begin
  wclk=0;rclk=0;
  intf.wr_en=0;
  intf.rd_en=0;
 intf. wrst=1'b1;
  intf.rrst=1'b1;
  #20;
  intf.wrst=1'b0;
 intf. rrst=1'b0;

 wg2d=new();
  rg2d=new();
  mon2scb=new();
  
  gen=new(wg2d,rg2d);
  dv=new(wg2d,rg2d,intf);
  mn=new(mon2scb,intf);
  sb=new(mon2scb);
  
  fork
  gen.run();
  dv.wrun();
  dv.rrun();
  mn.wmon();
  mn.rmon();
  sb.scb();
  join_none;
  #1000;
$finish;
  end

endmodule
