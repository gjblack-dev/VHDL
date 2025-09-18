# 🖥️ Custom 16-bit VHDL CPU

This project is a fully custom **16-bit microprocessor** designed and implemented in **VHDL** on the **Altera DE1-SoC FPGA board**. The CPU was built completely from the ground up with a **custom instruction set**, pipeline-like fetch/execute stages, and memory integration.

---

## 🚀 Features
- **Custom Instruction Set Architecture (ISA)**  
  - **R-Type (Register operations):** Arithmetic and logic instructions (ADD, SUB, AND, OR, etc.).  
  - **I-Type (Immediate & Memory operations):** Load/store instructions with 8-bit immediates.  
  - **O-Type (Branching & Jumps):** Branch on condition and jump instructions for control flow.  

- **Components Implemented**
  - Program Counter (PC) with offset handling
  - Instruction ROM & Instruction Register
  - Decoder/Control Unit
  - Register File (32 general-purpose registers)
  - 16-bit ALU with status register (flags)
  - RAM (256 x 16-bit memory space)
  - Multiplexers & DEMUX for data flow control

- **Execution Model**
  - **Fetch Stage:** PC fetches instructions from ROM, instructions stored in IR, support for stalls and flushes.  
  - **Execute Stage:** Decoder interprets instructions, ALU computes results, memory accessed when required.  
  - Status flags latched in the SREG (e.g., Zero flag used for branches).  

---

## 🛠️ Development & Testing
- Developed incrementally in **stages**:
  1. Fetch Stage (PC, ROM, IR)  
  2. Execution Stage (Decoder, Register File, ALU, RAM, SREG)  
- Verified with **test instruction sequences**:
  - Load Immediate  
  - Register arithmetic (ADD, SUB, DEC)  
  - Branch with stall/flush  
  - Store to memory (e.g., `STORE R17 → 0x25`)  

---

## 📊 Future Improvements
- Add a **stack pointer**  
- Expand instruction set with more advanced operations  
- Build a **custom assembler** to translate human-readable assembly into machine code  
- Increase RAM and ROM sizes for larger programs  
- Refactor VHDL for scalability and maintainability  

---

## 💻 Platform
- **FPGA Board:** Altera DE1-SoC  
- **Language:** VHDL  
- **Tools:** Quartus Prime, ModelSim (for simulation)  

---

## 📷 Demo
> Example test: Store R17 into memory address `0x25` after arithmetic and branch execution.

---
