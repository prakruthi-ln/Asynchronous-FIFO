 # Asynchronous FIFO Design & Verification

## Overview
Designed and verified an **Asynchronous FIFO** in Verilog HDL with a layered **SystemVerilog** testbench to safely transfer data across independent write and read clock domains.

## Specifications
- **FIFO Depth:** 4 (3-bit pointers using 2 address bits + 1 MSB wrap bit)
- **Data Width:** 8 bits
- **Clock Domains:** Independent write clock (`wclk`) and read clock (`rclk`)
- **Resets:** Independent write reset (`wrst`) and read reset (`rrst`)

## Design & Verification Features
- Binary-to-Gray pointer conversion for single-bit transitions across clock domains
- 2-flip-flop synchronizers (`fifo_r2w`, `fifo_w2r`) for Clock Domain Crossing (CDC)
- Gray-code pointer comparison for `full` and `empty` flag generation
- Write/read enable gating (`!full`, `!empty`) and synchronous read output in `fifo_mem`
- Layered SystemVerilog testbench (`transaction`, `generator`, `driver`, `monitor`, `scoreboard`, `fifo_if`) supporting single-burst and back-to-back transfers

## Architecture
- `fifo_top` – Top-level integration of all FIFO submodules
- `write_block` – Write pointer generation and `full` flag logic
- `read_block` – Read pointer generation and `empty` flag logic
- `fifo_mem` – Dual-clock memory array for write and read operations
- `fifo_r2w` – 2-FF synchronizer transferring read Gray pointer into the write clock domain
- `fifo_w2r` – 2-FF synchronizer transferring write Gray pointer into the read clock domain

## Tools Used
- **HDL / Verification:** Verilog, SystemVerilog
- **Simulation & Waveform Tools:** Xilinx Vivado, EDA Playground (Aldec Riviera-PRO, Cadence Xcelium)[cite: 2]

## Learning Outcome
Gained practical experience in asynchronous FIFO architecture, Gray-code pointer tracking, CDC synchronization, pointer-based `full`/`empty` detection, and debugging clock-domain and testbench timing issues.

## Simulation Waveform

![Asynchronous FIFO Simulation Waveform](C:\Users\Prakruthi\Pictures\Screenshots)

## Console Output

![Simulation Console Output](C:\Users\Prakruthi\Pictures\Screenshots)

### Key Waveform Observations
- **Reset & Initial State:** After `wrst` and `rrst` deassert, pointers start at zero with `empty` asserted (`1`) and `full` deasserted (`0`).
- **Clock Domain Crossing & Flags:** `empty` clears after the write pointer crosses the `rclk` synchronizer (`fifo_w2r`), and `full` asserts once the 4-deep FIFO fills without being drained quickly enough.
- **Read Latency & Data Integrity:** Because `data_out` is registered on `rclk`, read data updates after valid read cycles in strict FIFO order.