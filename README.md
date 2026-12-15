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

The arithmetic blocks are built hierarchically:
- `fa`: 1-bit full adder
- `four_bit`: 4-bit ripple-carry adder
- `sub`: 1-bit full subtractor
- `four_bit_sub`: 4-bit ripple-borrow subtractor
- `alu`: operation selection and result output

The subtractor's borrow-in is tied to `1'b0` in the ALU, so the selected subtraction operation is `A - B`.

## Repository layout

```text
4-bit-ALU-Verilog/
├── rtl/
│   ├── fa.v
│   ├── four_bit.v
│   ├── sub.v
│   ├── four_bit_sub.v
│   └── alu.v
├── testbench/
│   └── alu_tb.sv
├── docs/
│   ├── simulation/
│   └── synthesis/
│       ├── synthesis_summary.md
│       └── schematic_notes.md
├── .gitignore
└── README.md
```

## Simulation

The directed SystemVerilog testbench is `testbench/alu_tb.sv`. It instantiates the ALU as `uut`, applies one vector for each implemented operation, and prints signal changes with `$monitor`.

To simulate in Vivado:
1. Add all files under `rtl/` as **Design Sources**.
2. Add `testbench/alu_tb.sv` as a **Simulation Source**.
3. Set `alu_tb` as the simulation top.
4. Run **Run Behavioral Simulation**.

The current testbench is a directed waveform/monitor testbench; it does not yet perform automatic PASS/FAIL checking or exhaustive input testing.

## Synthesis results

The supplied Vivado utilization view reports:
- **Slice LUTs:** 10
- **Bonded IOBs:** 16

The synthesized schematic view reports 27 cells, 16 I/O ports, and 39 nets.

**Target device shown in Vivado:** `xc7vx485tffg1157-1` (Virtex-7 family).

Detailed notes transcribed from the supplied Vivado screenshots:
- [Synthesis and utilization summary](docs/synthesis/synthesis_summary.md)
- [Synthesized schematic notes](docs/synthesis/schematic_notes.md)

The original screenshots were reviewed during this conversation but are not embedded in this GitHub update. The report values and interpretation have been documented in Markdown.

## Simulation evidence

The testbench source is included. A waveform screenshot was not included in this repository update; add one under `docs/simulation/` after capturing it in Vivado.

## Timing report caveat

The supplied timing summary explicitly states that there are **no user-specified timing constraints**. It shows zero failing endpoints, but this is not evidence that the design meets a target clock frequency. No maximum operating frequency or timing-closure claim is made here. A meaningful timing assessment requires appropriate constraints and timing path analysis.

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

## Note

This repository documents the current five-operation ALU implementation and the synthesis evidence supplied with the project. Future improvements are listed separately and are not claimed as implemented.
