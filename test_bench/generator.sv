`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.11.2026 15:52:41
// Design Name: 
// Module Name: generator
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


  class generator;
  mailbox #(transaction) wg2d;
  mailbox #(transaction) rg2d;
  int num_txns;

  function new(
    mailbox #(transaction) wg2d,
    mailbox #(transaction) rg2d,
    int num_txns = 20
  );
    this.wg2d = wg2d;
    this.rg2d = rg2d;
    this.num_txns = num_txns;
  endfunction

  task wrun();
    transaction tr;
    repeat (num_txns) begin
      tr = new();
      if (!tr.randomize()) begin
        $fatal(1, "generator::wrun(): tr.randomize() failed");
      end
      tr.wr_en = 1'b1;
      tr.rd_en = 1'b0;
      wg2d.put(tr);
      #($urandom_range(1, 5));
    end
  endtask

  task rrun();
    transaction tr;
    repeat (num_txns) begin
      tr = new();
      tr.rd_en = 1'b1;
      tr.wr_en = 1'b0;
      rg2d.put(tr);
      #($urandom_range(1, 5));
    end
  endtask

  task run();
    fork
      wrun();
      rrun();
    join
  endtask
endclass