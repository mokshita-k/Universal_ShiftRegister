# Universal Shift Register | Verilog HDL

## Overview

This project implements a parameterized Universal Shift Register using Verilog HDL. It is a sequential circuit that supports four operations: Hold, Serial Shift Right, Serial Shift Left, and Parallel Load.

A 2-bit opcode selects the desired operation, and the register width is configurable through a parameter. The design uses a synchronous active-high reset and provides a parallel output representing the current register contents.

## Features

- Parameterized register width (default: 4 bits).
- Synchronous active-high reset.
- Hold operation to retain the previous data.
- Serial right shift with configurable serial input.
- Serial left shift with configurable serial input.
- Parallel data loading.
- Parallel output reflecting the current register contents.
- Default case for invalid or unknown opcode values in simulation.

## Architecture and Operation

The internal register `P_out` stores the data. The 2-bit `opcode` selects the operation performed at the positive edge of the clock.

### Operation Table

| Opcode | Operation | Functionality |
|:---:|---|---|
| `00` | Hold | Retains the previous register value. |
| `01` | Shift Right | Shifts data right and loads `SR_in` into the MSB. |
| `10` | Shift Left | Shifts data left and loads `SL_in` into the LSB. |
| `11` | Parallel Load | Loads `P_in` into the register simultaneously. |

### Detailed Working

**1. Hold (`opcode = 00`)**

- Retains the previous register value.
- No new data is loaded.
- `P_out` remains unchanged.

**2. Serial Shift Right (`opcode = 01`)**

- Shifts all bits one position towards the LSB.
- Loads `SR_in` into the MSB.
- The previous LSB is discarded.

**3. Serial Shift Left (`opcode = 10`)**

- Shifts all bits one position towards the MSB.
- Loads `SL_in` into the LSB.
- The previous MSB is discarded.

**4. Parallel Load (`opcode = 11`)**

- Loads all bits of `P_in` into the register simultaneously.
- Updates the register contents at the next positive clock edge.

### Reset Behaviour

The design uses a synchronous, active-high reset.

At the next positive clock edge with `rst` asserted:

- Clears the register `P_out` to zero.
- Reset has the highest priority and overrides the selected opcode.

## Input and Output Ports

| Port | Direction | Width | Description |
|---|---|---|---|
| `clk` | Input | 1 bit | Clock signal |
| `rst` | Input | 1 bit | Synchronous active-high reset |
| `opcode` | Input | 2 bits | Operation selector |
| `P_in` | Input | `width` bits | Parallel data input |
| `SR_in` | Input | 1 bit | Serial input for right shift |
| `SL_in` | Input | 1 bit | Serial input for left shift |
| `P_out` | Output | `width` bits | Parallel data output |

## Parameter Configuration

The register width is configurable through the `width` parameter.

| Parameter | Default Value | Description |
|---|---:|---|
| `width` | 4 | Number of register bits |

The default configuration implements a 4-bit register. The parameter can be modified during module instantiation to support different register widths.

## Simulation

The design was verified using a Verilog testbench.

The testbench applies different input combinations and monitors signal behaviour using `$monitor`. It generates a VCD file using `$dumpfile` and `$dumpvars` for waveform analysis.

The simulation covers:

- Synchronous reset operation.
- Parallel loading with random input values.
- Serial shifting in the right direction.
- Serial shifting in the left direction.
- Hold operation.
- Changes in serial input values.
- Reset assertion during normal operation.
- Unknown/high-impedance opcode testing.

The testbench uses negative clock edges to change inputs, allowing the DUT to sample stable input values at positive clock edges.

## Waveform

![Waveform](waveform.png)

## Simulation Tools

- **Icarus Verilog** – RTL compilation and simulation.
- **GTKWave** – Waveform visualization.
- **Visual Studio Code** – RTL and testbench development.
- **Git** – Version control.
- **GitHub** – Source code hosting and project management.

## Repository Structure

```text
Universal_Shift_Register/
│
├── universal_shiftregister.v
├── universal_shiftregister_tb.v
├── universal_shiftregister.vcd
├── waveform.png
└── README.md
```

The VCD file is generated during simulation and can be excluded from version control if desired.

## Future Improvements

- Add a self-checking testbench with automated output verification.
- Add assertions to verify all four operating modes.
- Extend test scenarios for different parameter widths.
- Explore RTL synthesis and schematic generation.
- Evaluate area and timing after synthesis.

## Author

**Mokshita Khote**

Electronics and Telecommunication Engineering

Shri Govindram Seksaria Institute of Technology and Science (SGSITS), Indore