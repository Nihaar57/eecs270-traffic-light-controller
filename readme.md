# Traffic Light Controller — Verilog

A traffic light controller implemented in Verilog, designed and tested as part of EECS 270 (Digital Logic Design) at the University of Michigan.

## Overview

Controls traffic lights at a 4-way intersection with an east-west main road, a north left-turn lane, and an east left-turn lane. Uses a finite state machine (FSM) with a countdown timer to manage green, yellow, and red intervals across three traffic states.

## States

| State | Green Flows |
|-------|-------------|
| A | East, West |
| B | North left-turn, East |
| C | East left-turn |

Each state has a corresponding yellow transition state (A_Y, B_Y, C_Y) before going to the next state. The FSM uses sensor inputs to determine which state to transition to next.

## Inputs

| Input | Description |
|-------|-------------|
| `E` | East sensor — cars waiting to go straight |
| `W` | West sensor — cars waiting to go straight |
| `NL` | North left-turn sensor |
| `EL` | East left-turn sensor |
| `Reset` | Resets controller to state A |

## Files

| File | Description |
|------|-------------|
| `TLC.v` | Top-level FSM controller with timer and light outputs |
| `B4to7SEG.v` | 4-bit binary to 2-digit 7-segment display converter |
| `Clock_Div.v` | Clock divider module |
| `Project6.v` | FPGA top-level |
| `TestBench6.v` | Testbench |

## Tools

- **Language:** Verilog (RTL)
- **Simulation:** ModelSim
- **FPGA:** Altera DE2-115
