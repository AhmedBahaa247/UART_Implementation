# UART Transmitter (TX) – Verilog RTL

## Overview

This project implements a **UART (Universal Asynchronous Receiver/Transmitter) Transmitter** in Verilog. The design follows a modular RTL architecture where each transmission stage is implemented as an independent hardware block and integrated into a top-level transmitter.

This repository contains **only the UART Transmitter (TX)**. The UART Receiver (RX) will be developed in a future repository/update, after which both modules will be integrated into a complete UART communication system.

---

## Features

* Parameterizable UART transmitter
* FSM-based transmission control
* Parallel-to-serial data serialization
* Configurable parity generation
* Start and stop bit insertion
* Modular RTL design
* Simulation and waveform verification using QuestaSim

---

## Project Structure

```
├── UART_TX_TOP.v      # Top-level transmitter
├── FSM.sv             # UART control finite state machine
├── Serializer.v       # Parallel-to-serial converter
├── Parity_Calc.v      # Parity generation logic
├── MUX.v              # Output bit selection
├── TX_TB.v            # Dedicated testbench
├── wave.do            # Waveform configuration
└── run.do             # Simulation script
```

---

## Verification

The design has been functionally verified using a dedicated Verilog testbench in **QuestaSim**. Waveform analysis was used to validate the correct transmission sequence, including:

* Start bit generation
* Data serialization
* Optional parity bit
* Stop bit generation
* FSM state transitions

---

## Future Improvements

* UART Receiver (RX) implementation
* Integration of TX and RX into a complete UART system
* SystemVerilog/UVM verification environment
* FPGA implementation and hardware validation

---

## Tools

* Verilog / SystemVerilog
* QuestaSim

---

## Author

Ahmed
Electronic and Electrical Communications Engineering Student
