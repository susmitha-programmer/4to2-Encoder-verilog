# 4:2 Encoder using Verilog HDL

## Overview

This project implements a 4:2 Encoder using Verilog HDL. The circuit takes four input lines and converts the active input into a 2-bit binary output.

I designed the RTL logic and tested its functionality using a Verilog testbench in EDA Playground.

## Design Details

- Inputs: D0, D1, D2, D3
- Outputs: Y0, Y1
- HDL: Verilog
- Simulator: Icarus Verilog
- Platform: EDA Playground

## Truth Table

| D3 | D2 | D1 | D0 | Y1 | Y0 |
|---|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 | 1 |
| 0 | 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 0 | 0 | 1 | 1 |

## Working Principle

The encoder identifies which input is HIGH and generates the corresponding binary output.

The output equations are:

- Y0 = D1 + D3
- Y1 = D2 + D3

This implementation assumes that only one input is HIGH at a time.

## Simulation

The design was simulated using Icarus Verilog in EDA Playground.

The testbench checks:
- D0 active
- D1 active
- D2 active
- D3 active
- All inputs LOW

All five test cases produced the expected outputs.


## Files Included

| File | Description |
|---|---|
| encoder_4to2.v | Verilog RTL design |
| encoder_4to2_tb.v | Verilog testbench |
| waveform.png | Simulation waveform |

## What I Learned

- Implementing combinational logic using Verilog HDL.
- Using Boolean expressions for encoder design.
- Writing and running a Verilog testbench.
- Checking output behaviour through waveform analysis.
- Verifying RTL functionality using Icarus Verilog.

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave
