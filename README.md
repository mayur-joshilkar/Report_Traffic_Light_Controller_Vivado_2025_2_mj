# Traffic Light Controller Using Verilog HDL

**Personal VLSI Project**\
**RTL Design · Six-State FSM · Functional Simulation · FPGA Synthesis**

A fixed-time traffic light controller for a T-shaped road intersection,
implemented in synthesizable Verilog HDL and evaluated using **AMD
Vivado 2025.2**.

## Project Overview

This project models a T-shaped intersection with four signal groups:
**M1, M2, MT, and S**. A six-state finite state machine (FSM) sequences
the traffic phases, while a clock-driven counter controls how long each
state remains active.

The repeating sequence is:

`S1 → S2 → S3 → S4 → S5 → S6 → S1`

The RTL uses: - An active-high asynchronous reset. - A 3-bit state
register and a 4-bit timing counter. - Sequential logic for state and
counter updates. - Combinational output decoding for the four
traffic-light groups. - Three-bit output codes: `001` = Green, `010` =
Yellow, `100` = Red, and `000` = default/all inactive.

> **Timing note:** The RTL compares the counter using `count < SECx`.
> Since the counter starts at zero, each state remains active for
> `SECx + 1` clock cycles. The parameters are clock-cycle counts, not
> seconds; actual time depends on the input clock frequency.

## State Sequence and Timing

  State   Parameter     Parameter value   Actual duration
  ------- ----------- ----------------- -----------------
  S1      SEC7                        7    8 clock cycles
  S2      SEC2                        2    3 clock cycles
  S3      SEC5                        5    6 clock cycles
  S4      SEC2                        2    3 clock cycles
  S5      SEC3                        3    4 clock cycles
  S6      SEC2                        2    3 clock cycles

## Signal Output Sequence

  State   M1       M2       MT       S
  ------- -------- -------- -------- --------
  S1      Green    Green    Red      Red
  S2      Green    Yellow   Red      Red
  S3      Green    Red      Green    Red
  S4      Yellow   Red      Yellow   Red
  S5      Red      Red      Red      Green
  S6      Red      Red      Red      Yellow

## Tools and Target

  Item                        Configuration
  --------------------------- -----------------------------------
  HDL                         Verilog
  Design tool                 AMD Vivado 2025.2
  Simulator                   Vivado Simulator
  FPGA family                 Artix-7
  Board selected in project   Artix-7 AC701 Evaluation Platform
  Target device               `xc7a200tfbg676-2`
  Top module                  `Traffic_Light_Controller_mj`

The project was synthesized and implemented in Vivado. The report
documents the tool-generated RTL schematic, behavioral simulation
waveform, utilization summary, timing summary, and implementation
dashboard.

## Implementation Results

The captured implemented-design utilization report shows:

  Resource       Used
  ------------ ------
  LUT              13
  Flip-flops        9
  I/O              14

The Vivado project summary reports **synthesis complete** and **route
design complete with warnings**.

The captured timing summary states that **no user timing constraints
were specified**. Therefore, the displayed WNS/WHS values are not
evidence of timing closure, and no maximum operating frequency is
claimed.

The dashboard reports a total estimated power of **0.824 W** for the
captured run. This is a tool-reported estimate, not a measured hardware
power result.

## Simulation and Testbench

The testbench: - Generates a clock with a **10 ns period**. - Asserts
reset at the start and deasserts it after **20 ns**. - Runs the
simulation for **1500 ns after reset deassertion**. - Uses `$monitor` to
display reset, FSM state, counter, and traffic-light outputs.

The report includes the behavioral waveform and console-observation
approach. The current testbench does **not** contain automated pass/fail
assertions; verification is based on waveform and console observation.

## Repository Contents

Suggested repository organization:

``` text
.
├── Traffic_Light_Controller_mj.v
├── tb_Traffic_Light_Controller_mj.v
├── README.md
└── docs/
    └── Traffic_Light_Controller_Vivado_2025_2_Portfolio_Report.pdf
```

File names may differ in the actual repository.

## Limitations

-   The controller uses fixed phase durations; it does not sense vehicle
    density or queue length.
-   There are no pedestrian-request or emergency-vehicle-priority
    inputs.
-   The report does not claim a physical FPGA board demonstration.
-   Timing closure is not established because user timing constraints
    were not supplied.
-   The testbench relies on waveform and `$monitor` observation rather
    than automated assertions.

## Future Improvements

-   Add vehicle-detection inputs and adaptive phase-duration control.
-   Add pedestrian crossing requests and safe pedestrian sequencing.
-   Add emergency-vehicle priority with safe state transitions.
-   Develop a self-checking testbench with assertions and functional
    coverage.
-   Add appropriate clock and I/O constraints, then rerun timing
    analysis.
-   Demonstrate the design on an FPGA board with suitable pin
    assignments and I/O constraints.

## References

1.  AMD Xilinx, *Vivado Design Suite User Guide: Synthesis* (UG901).
2.  AMD Xilinx, *Vivado Design Suite User Guide: Logic Simulation*
    (UG900).
3.  AMD Xilinx, *Vivado Design Suite User Guide: Design Analysis and
    Closure Techniques* (UG906).
4.  Rajeev Madhavan, *Verilog HDL Reference Guide*, Automata Publishing
    Company, 1993.
5.  E. Sternheim, R. Singh, R. Madhavan and Y. Trivedi, *Digital Design
    and Synthesis with Verilog HDL*, Automata Publishing Company, 1993.
6.  Texas A&M University, ECEN 248: Introduction to Digital Design,
    Laboratory Exercise #12 -- The Traffic Light Controller Lab.
7.  "An Advanced Traffic Light Controller using Verilog," Semantic
    Scholar record.
8.  FPGA4student, "Verilog Code for Traffic Light System."

## Author

**Mayur Prabhakar Joshilkar**\
B.Tech -- Electronics Engineering (VLSI Design & Technology)\
Personal VLSI project portfolio · 2026

------------------------------------------------------------------------
