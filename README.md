# 8-Bit ALU in Verilog

A combinational **8-bit Arithmetic Logic Unit (ALU)** designed in Verilog, verified with **Icarus Verilog** and **GTKWave**, with a schematic generated using **Yosys** and **Graphviz**.

## Features

- 8-bit inputs (`a`, `b`) and 8-bit output (`result`)
- 3-bit operation selector (`sel`) supporting 8 operations
- 9-bit internal adder (`add_temp`) to capture unsigned addition carry-out
- Status flags: `carry_out`, `zero`, and `negative`
- Latch-free combinational `always @(*)` block with default assignments

## Operation Table

| `sel` | Operation | Expression | Notes |
| :---: | :--- | :--- | :--- |
| `3'b000` | Addition | `a + b` | Lower 8 bits to `result`; bit 8 to `carry_out` |
| `3'b001` | Subtraction | `a - b` | Two's complement subtraction |
| `3'b010` | Bitwise AND | `a & b` | Bit-by-bit AND |
| `3'b011` | Bitwise OR | `a \| b` | Bit-by-bit OR |
| `3'b100` | Bitwise XOR | `a ^ b` | Bit-by-bit XOR |
| `3'b101` | Bitwise NOT | `~a` | Inverts all bits of operand `a` |
| `3'b110` | Shift Right | `a >> 1` | Logical right shift by 1 bit |
| `3'b111` | Shift Left | `a << 1` | Logical left shift by 1 bit |

## Status Flags

| Flag | Condition | Description |
| :--- | :--- | :--- |
| `carry_out` | `add_temp[8]` (when `sel == 3'b000`) | High when unsigned addition overflows 8 bits |
| `zero` | `result == 8'b0000_0000` | High when the output result is zero |
| `negative` | `result[7]` | MSB of `result` (sign bit in two's complement) |

## Repository Files

- `alu_8_bit.v` — 8-bit ALU RTL design
- `test_8_alu.v` — Testbench covering all opcodes and flag edge cases
- `alu_schematic.svg` — Schematic generated with Yosys + Graphviz
- `waveform_alu.png` — GTKWave simulation waveform screenshot
- `.gitignore` — Excludes compiled outputs (`sim.out`), `.vcd`, and `.dot` files

## Simulation Verification

The testbench (`tb_alu_8_bit`) runs four test groups (10 ns per vector, 110 ns total):

1. **Opcode Sweep (`a = 10, b = 5`):** Runs all 8 operations (`sel = 3'b000` to `3'b111`)
2. **Carry & Zero Check (`255 + 1`):** Verifies `result = 0`, `carry_out = 1`, `zero = 1`
3. **Zero Check (`15 - 15`):** Verifies `result = 0`, `zero = 1`
4. **Negative Check (`5 - 10`):** Verifies two's complement `-5` with `negative = 1`

### Waveform

![ALU Simulation Waveform](waveform_alu.png)

### RTL Schematic (Yosys)

![ALU Schematic](alu_schematic.svg)

## How to Run

### 1. Simulate with Icarus Verilog & GTKWave

```bash
iverilog -o sim.out alu_8_bit.v test_8_alu.v
vvp sim.out
gtkwave alu_8_bit.vcd
```

### 2. Regenerate the Schematic with Yosys

Launch `yosys`, then run:

```text
read_verilog alu_8_bit.v
proc
opt
show -format svg -prefix alu_schematic
```

## Tools Used

- **Icarus Verilog (`iverilog` / `vvp`)** — Compilation and simulation
- **GTKWave** — Waveform inspection
- **Yosys & Graphviz (`dot`)** — Schematic generation
-