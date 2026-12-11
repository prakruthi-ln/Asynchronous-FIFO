`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 18:48:03
// Design Name: 
// Module Name: scoreboard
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


class scoreboard;
mailbox #(transaction)mon2scb;
function new(mailbox #(transaction)mon2scb);
this.mon2scb=mon2scb;
endfunction

reg[7:0] q[$];
reg[7:0] exp;
reg[7:0] actual;

task scb();
transaction tr;
forever begin
tr=new();
mon2scb.get(tr);

if(tr.wr_en)
q.push_back(tr.data_in);

else if(tr.rd_en)begin
if(q.size()==0)
$display("error");
else begin
exp=q.pop_front();
actual=tr.data_out;
if(exp==actual)
$display("PASS !! input=%h| output=%h",exp,actual);
else
$display("FAILLL !! input=%h| output=%h",exp,actual);
end
end
end
endtask


endclass