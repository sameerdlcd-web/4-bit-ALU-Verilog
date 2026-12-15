# Vivado synthesis summary

The values below are transcribed from the supplied Vivado 2026.1 screenshots for the design targeting `xc7vx485tffg1157-1` (Virtex-7 family).

## Utilization report

| Resource | Reported value |
|---|---:|
| Slice LUTs | 10 |
| Bonded IOBs | 16 |

## Synthesized netlist view

| Item | Reported value |
|---|---:|
| Cells | 27 |
| I/O ports | 16 |
| Nets | 39 |

The 16 external I/O ports correspond to the ALU interface: 4 bits for `a`, 4 bits for `b`, 3 bits for `sel`, 1 bit for `c_in`, and 4 bits for `result`.

## Timing summary caveat

The supplied timing summary states: **There are no user specified timing constraints.** It shows 0 failing setup endpoints and 0 failing hold endpoints, but this does not establish a maximum clock frequency or timing closure. A meaningful timing assessment needs appropriate timing constraints and path analysis.

These figures are from the supplied screenshots; they are not a fresh synthesis run from this repository.
