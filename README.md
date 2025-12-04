# IITB-CPU — 16-bit Multicycle RISC Processor (EE-224 Course Project)

This repository contains the complete design and implementation of a **16-bit multicycle RISC processor** developed as part of the **EE-224: Digital Design** course at **IIT Bombay**.  
The CPU follows the **IITB-CPU Instruction Set Architecture**, a simplified teaching architecture inspired by the Little Computer Architecture. The design is implemented entirely in **VHDL**, with a clear separation between the **datapath**, **controller FSM**, and **supporting components**. The final design is tested using VHDL testbenches and demonstrated on an FPGA.

---

## Overview

The **IITB-CPU** is an 8-register, 16-bit processor that supports arithmetic, logical, memory, and branching operations. It uses a **multicycle execution model**, allowing efficient hardware reuse across instruction steps.

Key highlights:
- 16-bit data path  
- 8 general-purpose registers (R0–R7)  
- Register R7 serves as Program Counter (PC)  
- Two condition flags: **Carry (c)** and **Zero (z)**  
- R, I, and J-type instruction formats  
- 14 supported instructions  
- Fully implemented **controller FSM**  
- FPGA-ready integrated design  


---

## Architecture Summary

### **Datapath Components**
- Register File (8 × 16-bit)
- ALU supporting ADD, SUB, MUL, AND, ORA, IMP
- Instruction Register (IR)
- Data Memory Interface
- Temporary registers: A, B, ALUOut, MDR, etc.
- PC update logic
- Sign-extension units & immediate extractors
- Multiplexers for multicycle operation

### **Controller FSM**
Implements the instruction cycle:
1. **Fetch**
2. **Decode**
3. **Execute**
4. **Memory**
5. **Writeback**

Each instruction uses a unique sequence of micro-operations.

---

## Supported Instructions

| Type | Mnemonic | Description |
|------|----------|-------------|
| R | ADD, SUB, MUL | Arithmetic instructions |
| R | AND, ORA, IMP | Logical operations |
| I | ADI | Add immediate |
| I | LW, SW | Memory load/store |
| I | BEQ | Branch on equality |
| J | LHI, LLI | Load immediate (upper/lower) |
| J | JAL | Jump and link |
| R | JLR | Jump and link to register |

Instruction formats (R/I/J) follow the official IITB-CPU specification.

---

## Testing & Verification

The processor is validated using:
- **Module-level testbenches** (ALU, Register File, Memory)
- **Integrated CPU testbench**
- Tests covering:
  - Correct ALU ops  
  - Branching/PC update  
  - Memory reads/writes  
  - Immediate handling  
  - Jumps & subroutine linkage  

Simulation tools: ModelSim / Questa / GHDL (depending on environment)

---

## FPGA Deployment

The integrated VHDL design is synthesizable and tested on FPGA as part of the course evaluation.  
Typical workflow:
1. Synthesize top-level CPU design  
2. Map & route  
3. Load bitstream to FPGA  
4. Run sample programs in memory  
5. Validate instruction-by-instruction execution via PC & registers

---

## 📘 Documentation Provided

- Complete datapath diagrams  
- Controller FSM state diagrams  
- Instruction cycle micro-operations  
- Timing diagrams  
- Component descriptions  

---

## 🎯 Learning Outcomes

- Designing a complete multicycle CPU from scratch  
- Building datapath + controller interactions  
- FSM-controlled execution flow  
- VHDL coding for hardware systems  
- FPGA deployment and debugging  


