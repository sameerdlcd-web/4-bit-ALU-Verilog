# 4-Bit Arithmetic Logic Unit (ALU) — Verilog

A small RTL design of a 4-bit Arithmetic Logic Unit (ALU), written in Verilog HDL and synthesized with AMD/Xilinx Vivado.

## Features

The ALU supports five operations selected by `sel`:

| `sel` | Operation | Result |
|:---:|---|---|
| `000` | Addition | `A + B + c_in` |
| `001` | Subtraction | `A - B` |
| `010` | Bitwise AND | `A & B` |
| `011` | Bitwise OR | `A \| B` |
| `100` | Bitwise XOR | `A ^ B` |
| Other | Default | `4'b0000` |

The arithmetic blocks are built hierarchically: `fa` (1-bit full adder), `four_bit` (4-bit ripple-carry adder), `sub` (1-bit full subtractor), and `four_bit_sub` (4-bit ripple-borrow subtractor). The `alu` module selects the operation. The subtractor borrow-in is tied low, so subtraction is `A - B`.

## Repository layout

```text
4-bit-ALU-Verilog/
├── rtl/                 # Synthesizable Verilog modules
├── testbench/           # SystemVerilog testbench
├── docs/simulation/     # Simulation evidence
├── docs/synthesis/      # Schematic and synthesis reports
├── .gitignore
└── README.md
```

## Simulation

`testbench/alu_tb.sv` is a directed monitor-based testbench. It instantiates the ALU as `uut`, applies one vector for each implemented operation, and prints signal changes with `$monitor`. It does not yet perform automatic PASS/FAIL checking or exhaustive input testing.

In Vivado, add all files under `rtl/` as Design Sources, add `testbench/alu_tb.sv` as a Simulation Source, set `alu_tb` as the simulation top, and run Behavioral Simulation.

## Synthesis results

The supplied Vivado utilization view reports 10 Slice LUTs and 16 Bonded IOBs. The synthesized schematic view reports 27 cells, 16 I/O ports, and 39 nets. The target device shown is `xc7vx485tffg1157-1` (Virtex-7 family).

### Synthesized schematic

![Vivado synthesized schematic](docs/synthesis/synthesized_schematic.webp)

### Utilization report

![Vivado utilization report](docs/synthesis/utilization_report.webp)

### Timing summary

![Vivado timing summary](docs/synthesis/timing_summary.webp)

## Timing report caveat

The supplied timing summary explicitly states that there are **no user-specified timing constraints**. Although it shows zero failing endpoints, that is not evidence that the design meets a target clock frequency. No maximum operating frequency or timing-closure claim is made. Meaningful timing assessment requires appropriate constraints and timing-path analysis.

## Tools

- Verilog HDL
- SystemVerilog testbench
- AMD/Xilinx Vivado Simulator and Synthesis (2026.1 session shown in screenshots)

## Possible next improvements

- Add Zero, Carry, Negative, and Overflow status flags.
- Add a self-checking testbench with automatic comparisons.
- Add exhaustive testing for the 4-bit operand combinations.
- Add shift and rotate operations.
- Run constrained timing analysis and compare alternative RTL implementations.

This repository documents the current five-operation ALU implementation and supplied synthesis evidence. Future improvements are listed separately and are not claimed as implemented.
