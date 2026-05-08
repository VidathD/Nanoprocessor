# Nanoprocessor

Description
- The Nanoprocessor project is a small 4-bit educational CPU implemented in VHDL targeting the Basys3 board. It provides a 14-bit instruction format (CCCAAABBBDDDD), a 4-bit register bank (8 registers R0–R7), a simple ALU (add, sub, logic, shift, mul, div), a 4-bit program counter (16-word ROM), and a multiplexed 4-digit 7-segment display + 4 LEDs for quick debugging.

Port mappings (Basys3)
- Clock: `Clk` -> pin W5
- Reset (button): `Reset` -> pin U18
- LEDs (4-bit): `Led[0]` -> U16, `Led[1]` -> E19, `Led[2]` -> U19, `Led[3]` -> V19
- Status LEDs: `Zero` -> P1, `Overflow` -> L1
- 7-segment segments (S_7Seg[0..6]): W7, W6, U8, V8, U5, V5, U7
- 7-segment anodes (anode[0..3]): U2, U4, V4, W4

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

| Mnemonic | Opcode (bin) | Description | Encoding template | Notes |
|---|---:|---|---|---|
| AND   | 0000 | Result = A & B | 0000 AAA BBB 0000 | `AND A,B` (write A := A & B)
| OR    | 0001 | Result = A | B | 0001 AAA BBB 0000 | `OR A,B`
| ADD   | 0010 | A + B | 0010 AAA BBB 0000 | `ADD A,B`
| BNOT  | 0011 | Bitwise NOT of B | 0011 AAA BBB xxxx | ALU output is `NOT B`; `AAA` is still destination register
| ANDN  | 0100 | A & (not B) | 0100 AAA BBB 0000 | `ANDN A,B`
| ORN   | 0101 | A | (not B) | 0101 AAA BBB 0000 | `ORN A,B`
| SUB   | 0110 | A - B | 0110 AAA BBB 0000 | `SUB A,B`
| NEG   | 0111 | Two's complement of B (`-B`) | 0111 AAA BBB xxxx | ALU output is `-B`; `AAA` is destination
| CMP   | 1000 | Compare A vs B | 1000 AAA BBB xttt | Compare type is in `D[2:0]`; `D[3]` is don't care
| SHIFT | 1001 | Shift A (direction in D[0]) | 1001 AAA BBB xxxd | `dir=0` left, `dir=1` right; `D[3:1]` don't care
| MUL   | 1010 | A * B | 1010 AAA BBB 0000 | `MUL A,B`
| DIV   | 1011 | A / B | 1011 AAA BBB 0000 | `DIV A,B` (ZeroDivError on divide by 0)
| MOVI  | 1100 | Move immediate to register A | 1100 AAA --- iiii | `MOVI A,imm` imm = 4-bit value
| MOV   | 1101 | Move B -> A | 1101 AAA BBB 0000 | `MOV A,B`
| JMP   | 1110 | Jump to address D (4-bit) | 1110 xxx xxx aaaa | `JumpAddr = D[3:0]`; A/B fields are don't care
| JZR   | 1111 | Jump if selected register is zero | 1111 rrr xxx aaaa | `rrr` selects register to test (`R0`..`R7`), jump target is `aaaa`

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
- `JZR`: `A[2:0]` selects which register is tested for zero, and `D[3:0]` is jump address.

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
JZR R7, 12   ; jump to ROM address 12 only if R7 == 0
```

You can paste the contents of `rom_out.bin` directly into the `instruction_ROM` initializer in `Program_ROM.vhd`.
# Nanoprocessor
Nanoprocessor design competition for CS1050 CODD module
