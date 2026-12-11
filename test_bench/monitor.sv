`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 18:20:48
// Design Name: 
// Module Name: monitor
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


class monitor;
mailbox #(transaction) mon2scb;
virtual fifo_if vif;

function new(mailbox #(transaction) mon2scb, virtual fifo_if vif);
this.mon2scb=mon2scb;
this.vif=vif;
endfunction

task wmon();
transaction tr;
forever begin
@(vif.wr_mon);

if(vif.wr_mon.wr_en==1 && vif.wr_mon.full==0)begin
tr=new();
tr.data_in=vif.wr_mon.data_in;
tr.wr_en=1;
tr.rd_en=0;
mon2scb.put(tr);
end
end
endtask

task rmon();
transaction tr;
forever begin
@(vif.mon);
if(vif.mon.rd_en==1 && vif.mon.empty==0)begin
@(vif.mon);
tr=new();
tr.data_out=vif.mon.data_out;
tr.wr_en=0;
tr.rd_en=1;
mon2scb.put(tr);
end
end
endtask

endclass
