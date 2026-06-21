# Memory Management Unit Design using Verilog HDL

## Overview
This repository contains a hardware-level implementation of a Memory Management Unit (MMU) designed using Verilog HDL. The project demonstrates core computer architecture concepts by translating 16-bit virtual addresses into 16-bit physical addresses in real-time. It includes hardware-level memory protection, detecting and flagging both page faults and access permission violations.

## Repository Structure

```text
Memory-Management-Unit-Design-using-Verilog-HDL/
|-- hardware_logic/
|   `-- mmu.v                 # Core RTL combinational logic for the MMU
|-- testbenches/
|   `-- mmu_tb.v              # Verification testbench with formatted terminal logging
|-- simulation/
|   `-- .gitkeep              # Directory for compiled Icarus Verilog executables
|-- waveforms/
|   `-- .gitkeep              # Directory for GTKWave dump files
|-- images/
|   |-- mmu_execution_log.png       # Terminal execution output proof
|   `-- mmu_waveform_analysis.png   # Color-coded GTKWave timing analysis
|-- .gitignore                # Excludes generated simulation binaries (*.vvp, *.vcd)
`-- README.md                 # Project documentation

```

## Architecture Specifications

* **Virtual Address Space:** 16-bit (Split into 4-bit Virtual Page Number and 12-bit Page Offset)
* **Physical Address Space:** 16-bit
* **Page Size:** 4 KB
* **Internal Page Table:** 16 entries
* **Page Table Entry Format (7 bits):** [6] Valid Bit, [5] Read Permission, [4] Write Permission, [3:0] Physical Frame Number

## Prerequisites

To run this simulation locally, you need the following tools installed and added to your system PATH:

* Icarus Verilog (iverilog)
* GTKWave

## Execution Steps

Clone the repository:

```bash
git clone [https://github.com/m-karthikeya/Memory-Management-Unit-Design-using-Verilog-HDL.git](https://github.com/m-karthikeya/Memory-Management-Unit-Design-using-Verilog-HDL.git)
cd Memory-Management-Unit-Design-using-Verilog-HDL

```

1. Compile the Verilog source and testbench files:

```bash
iverilog -o simulation/mmu_sim.vvp hardware_logic/mmu.v testbenches/mmu_tb.v

```

2. Execute the compiled simulation:

```bash
vvp simulation/mmu_sim.vvp

```

3. Open the generated waveform for visual analysis:

```bash
gtkwave waveforms/mmu_simulation.vcd

```

## Visual Showcase

### Terminal Execution Log
The testbench is designed to output a readable, formatted ASCII table directly to the console. This log proves that the combinational logic correctly maps virtual addresses to physical frames and accurately catches protection and page faults.

![Terminal Execution Log showing virtual to physical address translation and system status](images/mmu_execution_log.png)

### Waveform Timing Analysis
The GTKWave simulation validates the real-time hardware execution. Inputs (Virtual Address, Read/Write requests) are tracked alongside successful physical address outputs and critical hardware exception flags (Page Fault, Protection Fault) to verify exact nanosecond timing.

![GTKWave timing analysis showing fault triggers and physical address generation](images/mmu_waveform_analysis.png)

## Future Scope

* **Translation Lookaside Buffer (TLB):** Implement a clocked hardware cache to store recent virtual-to-physical translations, significantly reducing memory access latency.
* **Hierarchical Paging:** Transition from a single-level page table to a multi-level structure to support a much larger 32-bit or 64-bit virtual memory space efficiently.
* **System-on-Chip (SoC) Integration:** Wrap the core MMU logic with standard interconnect protocols, such as an AMBA AXI4 interface, to allow seamless integration with modern microprocessors.
* **FPGA Prototyping:** Synthesize the Verilog RTL and deploy the bitstream to a physical FPGA board to evaluate actual hardware resource utilization (LUTs, Flip-Flops) and critical path timing delays.