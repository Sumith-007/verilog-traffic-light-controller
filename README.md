# Verilog-Based Traffic Light Controller

An FSM-based two-road traffic light controller designed using Verilog HDL. The design controls traffic flow at a North-South and East-West intersection using a Moore finite state machine and a configurable timer.

## Project Overview

The controller operates in a repeating four-phase sequence:

| State | North-South | East-West |
|---|---|---|
| S0 | Green | Red |
| S1 | Yellow | Red |
| S2 | Red | Green |
| S3 | Red | Yellow |

The controller uses a shared timer to determine when to transition between phases.

## Architecture

The design consists of three RTL modules:

- **traffic_light_fsm.v** – Implements the Moore FSM, state transitions and traffic-light output decoding.
- **traffic_timer.v** – Implements the configurable phase timer and counter.
- **traffic_light_top.v** – Integrates the FSM and timer modules.

## Features

- Four-state Moore FSM.
- Two-bit binary state encoding.
- Configurable green and yellow phase durations.
- Parameterized clock frequency.
- Active-high synchronous reset.
- Enable control to pause and resume operation.
- Shared counter for all four traffic phases.

## Design Parameters

| Parameter | Default Value |
|---|---:|
| CLK_FREQ_HZ | 50,000,000 |
| GREEN_TIME_SEC | 10 |
| YELLOW_TIME_SEC | 3 |

The timer calculates the required number of clock cycles using:

`Number of cycles = Clock frequency × Duration`

## Verification

The design was simulated using:

- Icarus Verilog
- GTKWave

The testbench checks the output combinations corresponding to all four FSM states and applies reset and enable-control stimulus.

### Simulation Waveform

![Traffic Light Controller Simulation](screenshots/traffic_light_waveform.png)

## Project Structure

```text
verilog-traffic-light-controller/
├── rtl/
│   ├── traffic_light_fsm.v
│   ├── traffic_timer.v
│   └── traffic_light_top.v
├── testbench/
│   └── traffic_light_tb.v
├── screenshots/
│   └── traffic_light_waveform.png
└── README.md
```

## Running the Simulation

Compile the Verilog files:

```bash
iverilog -g2005 -o traffic_sim rtl/traffic_timer.v rtl/traffic_light_fsm.v rtl/traffic_light_top.v testbench/traffic_light_tb.v
```

Run the simulation:

```bash
vvp traffic_sim
```

Generate and view the waveform:

```bash
gtkwave traffic_light.vcd
```

## Learning Outcomes

- Understanding Moore finite state machines.
- Implementing combinational and sequential logic.
- Designing parameterized counters and timers.
- Integrating multiple RTL modules.
- Writing Verilog testbenches and inspecting simulation waveforms.

## Tools Used

Verilog HDL | Icarus Verilog | GTKWave | VS Code | GitHub

---

**Project Domain:** Digital Design and RTL Design

**Status:** Completed RTL implementation and initial simulation verification.
