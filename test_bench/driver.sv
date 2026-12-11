`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 16:18:03
// Design Name: 
// Module Name: driver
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
//////////////////////////////////////////////////////////////////////////////////module

class driver;
mailbox #(transaction) wg2d;
mailbox #(transaction) rg2d;

virtual fifo_if.tb vif;

function new(mailbox #(transaction) wg2d, mailbox #(transaction) rg2d,
virtual fifo_if.tb vif);
this.wg2d=wg2d;
this.rg2d=rg2d;
this.vif=vif;
endfunction

task wrun();
  transaction tr;
  forever begin
    wg2d.get(tr);
    @(vif.wcb);
    while (vif.wcb.full) begin
      @(vif.wcb);
    end
    vif.wcb.wr_en   <= tr.wr_en;
    vif.wcb.data_in <= tr.data_in;
    @(vif.wcb);
    vif.wcb.wr_en   <= 1'b0;
  end
endtask
task rrun();
transaction tr;
forever begin
rg2d.get(tr);
@(vif.rcb);
while(vif.rcb.empty)begin
@(vif.rcb);
end
vif.rcb.rd_en<=tr.rd_en;
@(vif.rcb);
vif.rcb.rd_en<=1'b0;
@(vif.rcb);

end
endtask


endclass
