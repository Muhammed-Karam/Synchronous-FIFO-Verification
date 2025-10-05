# Synchronous FIFO Verification Project

A comprehensive SystemVerilog verification environment for a parameterized Synchronous FIFO (First-In-First-Out) memory buffer, employing advanced verification methodologies including constrained-random testing, functional coverage, and assertion-based verification.

## 🎯 Overview

This project implements a production-ready verification environment for a synchronous FIFO design. The FIFO serves as a critical component in digital systems for managing data flow between different processing stages, providing temporary storage with sequential read/write access.

The verification environment demonstrates industry-standard practices using:
- **Object-Oriented Programming (OOP)** for modular, reusable components
- **Constrained-Random Testing** for comprehensive corner-case coverage
- **Functional Coverage** to measure verification completeness
- **Assertion-Based Verification** for real-time protocol checking
- **Self-Checking Testbench** with golden reference model

## ✨ Features

- **Parameterized Design**: Configurable data width and depth
- **Complete Verification Suite**: 
  - Transaction-level modeling
  - Coverage-driven verification
  - Scoreboard with reference model
  - Event-driven monitoring
- **Comprehensive Assertions**: 13+ SVA properties covering all design requirements
- **High Coverage Metrics**:
  - 100% Code Coverage (Statement, Branch, Condition)
  - 100% Functional Coverage
  - 100% Assertion Coverage
- **Robust Error Detection**: Overflow, underflow, and boundary condition handling

## 📐 Design Specifications

### Parameters
- `FIFO_WIDTH`: Data input/output and memory word width (default: 16 bits)
- `FIFO_DEPTH`: Memory depth (default: 8 locations)

### Key Features
- Synchronous read and write operations
- Full/Empty/Almost-full/Almost-empty status flags
- Write acknowledge signal
- Overflow and underflow detection
- Pointer wraparound handling
- Simultaneous read/write capability

### Interface Signals

| Signal | Direction | Width | Description |
|--------|-----------|-------|-------------|
| `clk` | Input | 1 | Clock signal |
| `rst_n` | Input | 1 | Active-low asynchronous reset |
| `data_in` | Input | FIFO_WIDTH | Write data |
| `wr_en` | Input | 1 | Write enable |
| `rd_en` | Input | 1 | Read enable |
| `data_out` | Output | FIFO_WIDTH | Read data |
| `full` | Output | 1 | FIFO full flag |
| `empty` | Output | 1 | FIFO empty flag |
| `almostfull` | Output | 1 | Almost full flag (DEPTH-1) |
| `almostempty` | Output | 1 | Almost empty flag (count=1) |
| `wr_ack` | Output | 1 | Write acknowledge |
| `overflow` | Output | 1 | Overflow flag |
| `underflow` | Output | 1 | Underflow flag |

## 🏗️ Verification Environment

The verification environment follows a layered architecture:

```
┌─────────────────────────────────────────────────┐
│              FIFO_top (Top Module)              │
│  ┌───────────┐  ┌─────────┐  ┌──────────────┐   │
│  │  Clock    │  │  DUT    │  │  Interface   │   │
│  │Generator  │  │ (FIFO)  │  │  (FIFO_if)   │   │
│  └───────────┘  └─────────┘  └──────────────┘   │
│  ┌───────────────────────────────────────────┐  │
│  │         Testbench (FIFO_tb)               │  │
│  │  • Transaction Generation                 │  │
│  │  • Constrained Random Stimulus            │  │
│  │  • Interface Driving                      │  │
│  └───────────────────────────────────────────┘  │
│  ┌───────────────────────────────────────────┐  │
│  │         Monitor (FIFO_monitor)            │  │
│  │  ┌─────────────┐  ┌──────────────────┐    │  │
│  │  │  Coverage   │  │   Scoreboard     │    │  │
│  │  │  Collector  │  │ (Reference Model)│    │  │
│  │  └─────────────┘  └──────────────────┘    │  │
│  └───────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
```

### Components

1. **Transaction Class** (`FIFO_transaction_pkg.sv`)
   - Encapsulates all FIFO signals
   - Implements constrained-random generation
   - Configurable read/write enable distributions

2. **Coverage Class** (`FIFO_coverage_pkg.sv`)
   - 7 cross-coverage groups
   - Monitors all flag combinations with read/write operations
   - Intelligent ignore bins for impossible states

3. **Scoreboard Class** (`FIFO_scoreboard_pkg.sv`)
   - Golden reference model using SystemVerilog queues
   - Automatic output checking
   - Error and success statistics

4. **Monitor Module** (`FIFO_monitor.sv`)
   - Event-driven signal sampling
   - Coordinates coverage and checking
   - Test completion detection

5. **Testbench** (`FIFO_tb.sv`)
   - Generates 10,000+ random transactions
   - Directed reset testing
   - Event-based synchronization

## 🚀 Getting Started

### Prerequisites

- **QuestaSim/ModelSim** (tested with QuestaSim 2021.3)
- **SystemVerilog** support
- Basic understanding of FIFO architectures and verification methodologies


## 🎮 Running Simulations

### Using QuestaSim

```bash
# Navigate to simulation directory
cd sim/

# Run the complete simulation
vsim -do run.do
```

### Viewing Results

The simulation generates waveforms and coverage databases:
- **Waveforms**: View in QuestaSim GUI
- **Coverage Reports**:
  - `code_coverage_report.txt`
  - `assertion_coverage.txt`
  - `fcover_report.txt`

## 📊 Coverage Reports

### Achieved Coverage Metrics

| Coverage Type | Percentage |
|--------------|-----------|
| Statement Coverage | 100% |
| Branch Coverage | 100% |
| Condition Coverage | 100% |
| Toggle Coverage | 100% |
| Functional Coverage | 100% |
| Assertion Coverage | 100% |

### Coverage Highlights

- **12 Verification Requirements** fully covered
- **10,000+ Random Transactions** executed
- **Zero Errors** in final design
- **All corner cases** verified including:
  - Simultaneous read/write operations
  - Pointer wraparound
  - Overflow/underflow conditions
  - Full/empty boundary conditions

## 🐛 Bug Fixes

The original design had 5 critical bugs that were identified and fixed:

1. **Missing Reset for wr_ack**: Added proper reset initialization
2. **Missing Reset for underflow and data_out**: Added reset logic
3. **Incorrect almostfull Threshold**: Fixed from DEPTH-2 to DEPTH-1
4. **Incorrect underflow Assignment**: Changed from combinational to registered
5. **Missing Simultaneous Read/Write Handling**: Added proper count logic for edge cases


## 📈 Results


### Key Test Scenarios Verified
✅ Reset functionality  
✅ Write operations with acknowledgment  
✅ Read operations with correct data  
✅ Overflow detection and handling  
✅ Underflow detection and handling  
✅ Full/Empty flag accuracy  
✅ Almost-full/Almost-empty thresholds  
✅ Pointer wraparound  
✅ Simultaneous read/write (empty FIFO)  
✅ Simultaneous read/write (full FIFO)  
✅ Count accuracy  
✅ FIFO ordering (First-In-First-Out)  

## 📚 Documentation

Detailed documentation is available in the `docs/` directory:

- **Verification Plan**: Complete test plan with stimulus, coverage, and checking strategies
- **Bug Report**: Detailed analysis of all bugs found and fixes applied
- **Coverage Reports**: Full coverage analysis with explanations
- **Design Specifications**: Complete interface and functional requirements
- **QuestaSim Snippets**: Waveform examples showing key scenarios

