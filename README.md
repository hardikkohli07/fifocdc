# Parameterized Asynchronous FIFO with Clock Domain Crossing (CDC)

A **parameterized Asynchronous FIFO** implemented in **SystemVerilog** for reliable data transfer between independent clock domains. The design employs **Gray code read/write pointers**, **multi-stage synchronizers**, and **SystemVerilog Assertions (SVA)** to ensure safe Clock Domain Crossing (CDC) with formal verification of critical properties.

## Overview

Clock Domain Crossing (CDC) is a fundamental challenge in modern SoC design, where data must be transferred safely between modules operating on unrelated clocks. This project implements a robust asynchronous FIFO architecture capable of handling arbitrary read/write clock frequencies while mitigating metastability risks.

The verification environment combines **concurrent SystemVerilog Assertions (SVA)** with **formal property checking** to validate FIFO correctness under worst-case clock relationships.

---

## Features

- ✅ Fully parameterized FIFO depth and data width
- ✅ 32-bit default data width
- ✅ Independent read and write clock domains
- ✅ Gray code read/write pointers
- ✅ Multi-stage synchronizers for CDC
- ✅ Safe full and empty flag generation
- ✅ Concurrent SystemVerilog Assertions (SVA)
- ✅ Formal property verification
- ✅ Robust operation across arbitrary clock frequency ratios

---

## Design Architecture

```
                  Write Clock Domain
                +----------------------+
                |  Write Controller    |
                |  Binary Pointer      |
                |  Gray Pointer        |
                +----------+-----------+
                           |
                           |
                     Dual-Port Memory
                           |
                           |
                +----------+-----------+
                |   Read Controller    |
                |  Binary Pointer       |
                |  Gray Pointer         |
                +----------------------+
                   Read Clock Domain
```

### Key Components

- Dual-port memory
- Binary read/write pointers
- Gray code conversion logic
- Multi-flop synchronizers
- Full/Empty detection logic
- Parameterized FIFO depth and width

---

## Clock Domain Crossing Strategy

To safely transfer pointer information between asynchronous clock domains:

- Binary pointers are converted to Gray code.
- Gray-coded pointers are synchronized using multi-stage flip-flop synchronizers.
- Full and Empty flags are generated using synchronized Gray pointers.
- Only one bit changes between successive Gray code values, minimizing metastability during synchronization.

This architecture is widely adopted in high-performance ASIC and FPGA FIFO implementations.

---

## Verification Methodology

The FIFO was verified using **SystemVerilog Assertions (SVA)** together with **formal property checking** to validate functional correctness independent of simulation stimulus.

### Assertion Categories

- Pointer stability
- Gray code correctness
- Full flag behavior
- Empty flag behavior
- Read/write legality
- Overflow prevention
- Underflow prevention
- Synchronizer correctness
- Reset behavior

---

## Formal Verification Properties

Formal property checking was used to prove critical FIFO invariants, including:

- No simultaneous Full and Empty states
- Correct Gray code transitions
- Pointer synchronization correctness
- Stable pointer propagation across clock domains
- No overflow
- No underflow
- Correct flag generation
- Safe operation under arbitrary read/write clock frequency ratios

These properties ensure reliable CDC operation even under worst-case asynchronous timing scenarios.

---

## Verification Scenarios

The following scenarios were exercised:

- Continuous writes with slower reads
- Continuous reads with slower writes
- Burst write operations
- Burst read operations
- Simultaneous read/write operations
- FIFO full condition
- FIFO empty condition
- Reset during active transfers
- Random clock frequency ratios
- Pointer wrap-around
- Boundary conditions

---

## Technologies Used

| Category | Tools / Languages |
|----------|-------------------|
| RTL Design | SystemVerilog |
| Verification | SystemVerilog Assertions (SVA) |
| Verification Method | Formal Property Checking |
| CDC Technique | Gray Code Synchronization |
| Synchronization | Multi-stage Flip-Flop Synchronizers |

---

## Project Structure

```
rtl/
│── async_fifo.sv
│── fifo_mem.sv
│── sync_ptr.sv
│── gray_counter.sv
│── fifo_ctrl.sv

verification/
│── assertions.sv
│── formal/
│── testbench/

README.md
```

---

## Verification Results

- Verified asynchronous FIFO operation across independent clock domains
- Validated Gray code pointer synchronization
- Proven correctness of Full and Empty flag generation
- Verified pointer stability using concurrent SVA
- Demonstrated safe CDC operation with formal property checking
- Confirmed zero overflow and underflow conditions
- Ensured reliable operation under worst-case clock frequency ratios

---

## Future Improvements

- Support programmable Almost Full and Almost Empty flags
- Add configurable synchronizer depth
- Integrate UVM-based constrained-random verification
- Collect functional coverage for CDC events
- Add asynchronous reset recovery verification
- Extend to AXI-Stream compatible FIFO interface

---

## Resume Highlights

- Designed a **32-bit parameterized Asynchronous FIFO** using Gray code pointers and multi-stage synchronizers for reliable data transfer across independent clock domains.
- Verified **Clock Domain Crossing (CDC)** integrity using concurrent **SystemVerilog Assertions (SVA)** for pointer synchronization and Full/Empty flag correctness.
- Applied **formal property checking** to prove pointer stability, flag generation, and safe FIFO operation under worst-case asynchronous clock frequency ratios, ensuring robust metastability mitigation.
