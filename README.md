# Nanoprocessor

Description
- The Nanoprocessor project is a small 4-bit educational CPU implemented in VHDL targeting the Basys3 board. It provides a 14-bit instruction format (CCCAAABBBDDDD), a 4-bit register bank (8 registers R0–R7), a simple ALU (add, sub, logic, shift, mul, div), a 4-bit program counter (16-word ROM), and a multiplexed 4-digit 7-segment display + 4 LEDs for quick debugging.

Port mappings (Basys3)

| Signal | Pin | Description |
|--------|-----|-------------|
| `Clk` | W5 | System clock (100 MHz) |
| `Reset` | U18 | Reset button (active low) |
| `Led[0]` | U16 | 4-bit LED output (shows R7 value) |
| `Led[1]` | E19 | |
| `Led[2]` | U19 | |
| `Led[3]` | V19 | |
| `Zero` | P1 | Status flag: ALU result is zero |
| `Overflow` | L1 | Status flag: Arithmetic overflow |
| `Underflow` | P3 | Status flag: Division underflow |
| `ZeroDivError` | N3 | Status flag: Divide by zero error |
| `S_7Seg[0]` | W7 | 7-segment segment output (bit a) |
| `S_7Seg[1]` | W6 | (bit b) |
| `S_7Seg[2]` | U8 | (bit c) |
| `S_7Seg[3]` | V8 | (bit d) |
| `S_7Seg[4]` | U5 | (bit e) |
| `S_7Seg[5]` | V5 | (bit f) |
| `S_7Seg[6]` | U7 | (bit g) |
| `anode[0]` | U2 | 7-segment digit select (digit 0: PC tens) |
| `anode[1]` | U4 | (digit 1: PC units) |
| `anode[2]` | V4 | (digit 2: ALU sign) |
| `anode[3]` | W4 | (digit 3: ALU magnitude) |

What is displayed
- LEDs: show the 4-bit value of register R7 (driven by `Led <= DBus(7)` in `Nanoprocessor.vhd`).
- Seven-segment display: multiplexed across four digits. The firmware cycles the four digits showing, in order:
  - Digit 0 (anode = "0111"): PC tens (`PC_Tens`)
  - Digit 1 (anode = "1011"): PC units (`PC_Ones`)
  - Digit 2 (anode = "1101"): ALU sign (`ALU_Sign`)
  - Digit 3 (anode = "1110"): ALU magnitude (`ALU_Mag`)

Features
- 4-bit wide registers and ALU (DT = 4 bits)
- 14-bit instruction format: bits [13:10]=opcode, [9:7]=A, [6:4]=B, [3:0]=D
- 16-word program ROM (4-bit address)
- ALU operations: logical, arithmetic, compare, shift, multiply, divide
- Flags: Zero, Overflow, ZeroDivError
- On-board Basys3 constraints provided (see `Basys3Labs.xdc`)

Instruction set and machine code
Format: C[13:10] A[9:7] B[6:4] D[3:0]

| # | Mnemonic | Opcode (bin) | Description | Assembly syntax | Machine code format | Notes |
|---|---|---:|---|---|---|---|
| 0 | AND | 0000 | `A := A AND B` | `AND A, B` | `0000 AAA BBB 0000` | Bitwise AND; result written to A |
| 1 | OR | 0001 | `A := A OR B` | `OR A, B` | `0001 AAA BBB 0000` | Bitwise OR; result written to A |
| 2 | ADD | 0010 | `A := A + B` | `ADD A, B` | `0010 AAA BBB 0000` | Arithmetic add; sets Overflow if signed overflow |
| 3 | BNOT | 0011 | `A := NOT B` | `BNOT A, B` | `0011 AAA BBB xxxx` | Bitwise NOT of B; result written to A |
| 4 | ANDN | 0100 | `A := A AND (NOT B)` | `ANDN A, B` | `0100 AAA BBB 0000` | AND-NOT operation |
| 5 | ORN | 0101 | `A := A OR (NOT B)` | `ORN A, B` | `0101 AAA BBB 0000` | OR-NOT operation |
| 6 | SUB | 0110 | `A := A - B` | `SUB A, B` | `0110 AAA BBB 0000` | Arithmetic subtract; sets Overflow if signed overflow |
| 7 | NEG | 0111 | `A := -B` | `NEG A, B` | `0111 AAA BBB xxxx` | Two's complement negation of B; result written to A |
| 8 | CMP | 1000 | Compare `A` vs `B` | `CMP A, B, type` | `1000 AAA BBB xttt` | Sets result based on compare type (see table below); D[2:0] is compare type |
| 9 | SHIFT | 1001 | Shift `A` left/right | `SHIFT A, B, dir` | `1001 AAA BBB xxxd` | D[0]: 0=left shift, 1=right shift; result written to A |
| 10 | MUL | 1010 | `A := A * B` | `MUL A, B` | `1010 AAA BBB 0000` | 4-bit signed multiply; sets Overflow if result out of range |
| 11 | DIV | 1011 | `A := A / B` | `DIV A, B` | `1011 AAA BBB 0000` | 4-bit signed divide; sets ZeroDivError if B==0 |
| 12 | MOVI | 1100 | `A := imm` | `MOVI A, imm` | `1100 AAA --- iiii` | Move 4-bit immediate value to register A; B field ignored |
| 13 | MOV | 1101 | `A := B` | `MOV A, B` | `1101 AAA BBB 0000` | Copy register B to register A |
| 14 | JMP | 1110 | Jump to addr | `JMP addr` | `1110 xxx xxx aaaa` | Unconditional jump; D[3:0] is target address (0-15); A/B ignored |
| 15 | JZR | 1111 | Jump if global Zero flag set | `JZR addr` | `1111 xxx xxx aaaa` | Conditional jump if the global ALU Zero flag (`Zero`) is set; D[3:0]=target addr; A/B fields are ignored |

Compare types (for `CMP` instruction, encode into D[2:0]):
- 000: LT (A < B)
- 001: EQ (A == B)
- 010: GT (A > B)
- 011: LE (A <= B)
- 100: GE (A >= B)

Control-bit usage summary
- `CMP`: only `D[2:0]` are used for compare type.
- `SHIFT`: only `D[0]` is used for direction.
- `JMP`: full jump address is `D[3:0]` (4-bit, 0-15); A/B fields are ignored.
-- `JZR`: `D[3:0]` is jump address. `JZR` tests the global ALU Zero flag (`Zero`) — A/B fields are ignored.

Notes on encoding and addressing
- Registers: `R0`..`R7` encoded as 3-bit values in A or B fields.
- Immediate fields in `MOVI` are 4-bit unsigned values (0..15).
- Program ROM address width is 4 bits (0..15). Labels resolve to ROM addresses.

Assembler
- A simple two-pass assembler is included: `assembler.py` (see below). It supports labels, registers `R0`-`R7`, immediates (decimal, 0x.. hex, 0b.. binary), comments (`;` or `#`), and outputs binary and hex ROM files.

How to use the assembler
- The assembler reads a plain text assembly file and writes a VHDL-ready ROM listing plus helper outputs.
- Basic command:

```bash
python assembler.py sum123.asm rom_out
```

- This creates:
  - `rom_out.bin`: copy-paste friendly ROM lines with comments
  - `rom_out.hex`: 16 hex words, one per line
- The ROM output is padded to 16 entries with `NOP` / zero words automatically.

Example assembly
```asm
MOVI R7, 0
MOVI R1, 1
ADD R7, R1
MOVI R1, 2
ADD R7, R1
MOVI R1, 3
ADD R7, R1
JMP 7
```

`JZR` syntax in assembler
```asm
JZR 12        ; jump to ROM address 12 if global ALU Zero flag is set
```

You can paste the contents of `rom_out.bin` directly into the `instruction_ROM` initializer in `Program_ROM.vhd`.
