# MIPS-32 Processor (R-type & I-type Support)

## 📜 Overview
This project implements a **MIPS 32-bit processor** in Verilog HDL, capable of executing **both R-type and I-type instruction sets**.  
It is designed using a modular approach with separate units for instruction decoding, ALU operations, control logic, and memory access.

The design follows the classic **single-cycle MIPS architecture** and supports basic arithmetic, logic, load/store, and branch/jump instructions.

---

## ⚙️ Features
- Supports **R-type instructions** (ADD, SUB, AND, OR, SLT, etc.)
- Supports **I-type instructions** (LW, SW, ADDI, BEQ, etc.)
- **Single-cycle** datapath implementation
- ALU with **3-bit ALUControl** input and multiple operations
- Main Controller generates **ALUOp** signals to drive ALU control logic
- Works with a **6-bit Opcode** and **6-bit Function** field
- Parameterized modules for flexibility (e.g., `mux2` with configurable width)
- Clear separation of **Control Unit** and **Datapath**

---

## 🖼 Block Diagram
*(Insert your main datapath diagram here)*  


---

## 🏗 Architecture

### 1. **Instruction Fields**
- **Opcode (6 bits)**: Specifies the operation category (e.g., R-type, Load/Store, Branch).
- **Funct (6 bits)**: Used in R-type instructions to specify the exact ALU operation.
- **rs, rt, rd (5 bits each)**: Source and destination registers.
- **Immediate (16 bits)**: Used in I-type instructions for constants or offsets.

---

### 2. **Control Unit**
The **Control Unit** is split into two parts:

#### **Main Decoder (`maindec`)**
- Takes **Opcode** as input
- Generates:
  - `RegWrite` – Enable register file write
  - `RegDst` – Destination register select
  - `ALUSrc` – ALU input source (register/immediate)
  - `Branch` – Branch enable
  - `MemWrite` – Memory write enable
  - `MemToReg` – Write data to register from memory
  - `Jump` – Jump control
  - **ALUOp (2 bits)** – Passed to ALU Decoder

#### **ALU Decoder (`aludec`)**
- Takes **Funct** (for R-type) and **ALUOp** as inputs
- Generates:
  - **ALUControl (3 bits)** – Selects the exact ALU operation (ADD, SUB, AND, OR, SLT, etc.)

---

### 3. **ALU (Arithmetic Logic Unit)**
- **Inputs:**
  - `SrcA`, `SrcB` – Operands
  - `ALUControl` – Operation selection (3 bits)
- **Outputs:**
  - `ALUResult` – Computed result
  - `Zero` – Flag for branch decision

**ALUOp to ALUControl Mapping Example:**
| ALUOp | Funct     | ALUControl | Operation |
|-------|-----------|------------|-----------|
| 00    | XXXXXXXX  | 010        | ADD       |
| 01    | XXXXXXXX  | 110        | SUB       |
| 10    | 100000    | 010        | ADD       |
| 10    | 100010    | 110        | SUB       |
| 10    | 100100    | 000        | AND       |
| 10    | 100101    | 001        | OR        |
| 10    | 101010    | 111        | SLT       |

---

### 4. **Datapath Components**
- **Program Counter (PC)** – Holds the current instruction address
- **Instruction Memory** – Stores instructions
- **Register File** – 32 registers, supports simultaneous read/write
- **Sign-Extend Unit** – Extends immediate values to 32 bits
- **ALU** – Performs arithmetic and logic operations
- **Data Memory** – For LW and SW instructions
- **PC MUX** – Chooses next PC based on branch/jump conditions

## 🚀 Future Scope
- **Add J-type instruction** (Jump) for full MIPS support.
- **Implement pipelined architecture** to improve performance.
- **Hazard detection and forwarding logic** to handle pipeline data hazards.
- **Support for more instructions** (e.g., NOR, XOR, MULT).
- **Integrate cache memory** for faster access.

---

## 🛠️ Tools Used
- **Verilog HDL** for design
- **Xilinx Vivado / ModelSim** for simulation
- **GTKWave** for waveform viewing

---

## 📌 References
- *Computer Organization and Design* – David A. Patterson, John L. Hennessy
- MIPS ISA Documentation
