#!/usr/bin/env python3
"""Simple two-pass assembler for the Nanoprocessor.

Usage:
  python assembler.py input.asm output_prefix

Produces `output_prefix.bin` (14-bit binary per line) and `output_prefix.hex` (16-bit hex per line where upper bits are zero).
"""
import sys
import re

OPCODES = {
    'AND': 0,
    'OR': 1,
    'ADD': 2,
    'BNOT': 3,
    'RES': 3,
    'ANDN': 4,
    'ORN': 5,
    'SUB': 6,
    'NEG': 7,
    'SLT': 7,
    'CMP': 8,
    'SHIFT': 9,
    'MUL': 10,
    'DIV': 11,
    'MOVI': 12,
    'MOV': 13,
    'JMP': 14,
    'JZR': 15,
}

CMP_TYPES = {'LT':0,'EQ':1,'GT':2,'LE':3,'GE':4}

REG_RE = re.compile(r'^R([0-7])$', re.IGNORECASE)

def parse_reg(tok):
    m = REG_RE.match(tok)
    if not m:
        raise ValueError(f"Invalid register '{tok}'")
    return int(m.group(1))

def parse_imm(tok):
    tok = tok.strip()
    if tok.startswith('0x') or tok.startswith('0X'):
        return int(tok,16)
    if tok.startswith('0b') or tok.startswith('0B'):
        return int(tok,2)
    return int(tok,10)

def tokenize(line):
    # remove comments
    line = re.split(r'[;#]', line, maxsplit=1)[0]
    line = line.strip()
    if not line:
        return []
    # labels (handled in pass 1). split by whitespace and commas
    parts = [p.strip() for p in re.split(r'[\s,]+', line) if p.strip()]
    return parts

def first_pass(lines):
    labels = {}
    addr = 0
    for ln, raw in enumerate(lines, start=1):
        s = re.split(r'[;#]', raw, maxsplit=1)[0].strip()
        if not s:
            continue
        # label definition
        if s.endswith(':'):
            name = s[:-1].strip()
            if not name:
                raise SyntaxError(f"Empty label on line {ln}")
            if name in labels:
                raise SyntaxError(f"Duplicate label '{name}' on line {ln}")
            labels[name] = addr
            continue
        # inline label at start: LABEL: instr ...
        m = re.match(r'^([A-Za-z_][A-Za-z0-9_]*):(.*)$', s)
        if m:
            name = m.group(1)
            rest = m.group(2).strip()
            if name in labels:
                raise SyntaxError(f"Duplicate label '{name}' on line {ln}")
            labels[name] = addr
            if not rest:
                continue
            s = rest
        # otherwise an instruction line -> consumes one address
        addr += 1
        if addr > 16:
            raise MemoryError("Program too large for 4-bit PC (max 16 instructions)")
    return labels

def encode_instruction(parts, labels):
    # parts: list of tokens, first token is mnemonic
    mnem = parts[0].upper()
    if mnem not in OPCODES:
        raise ValueError(f"Unknown mnemonic '{mnem}'")
    op = OPCODES[mnem]
    A = 0; B = 0; D = 0
    if mnem in ('AND','OR','ADD','BNOT','ANDN','ORN','SUB','NEG','SLT','MUL','DIV','MOV'):
        # expect A,B
        if len(parts) < 3:
            raise ValueError(f"{mnem} expects two operands")
        A = parse_reg(parts[1].upper())
        B = parse_reg(parts[2].upper())
        D = 0
    elif mnem == 'MOVI':
        if len(parts) < 3:
            raise ValueError("MOVI expects dest and immediate")
        A = parse_reg(parts[1].upper())
        imm = parts[2]
        if imm in labels:
            D = labels[imm]
        else:
            D = parse_imm(imm)
        if not (0 <= D <= 15):
            raise ValueError("Immediate out of range (0..15)")
    elif mnem == 'CMP':
        if len(parts) < 4:
            raise ValueError("CMP expects A,B,type")
        A = parse_reg(parts[1].upper())
        B = parse_reg(parts[2].upper())
        t = parts[3].upper()
        if t in CMP_TYPES:
            D = CMP_TYPES[t]
        else:
            D = parse_imm(t) if t.isdigit() else 0
        D = D & 0x7
    elif mnem == 'SHIFT':
        if len(parts) < 4:
            raise ValueError("SHIFT expects A,B,dir")
        A = parse_reg(parts[1].upper())
        B = parse_reg(parts[2].upper())
        dirr = parts[3].upper()
        if dirr in ('L','LEFT','0'):
            D = 0
        elif dirr in ('R','RIGHT','1'):
            D = 1
        else:
            D = int(dirr) & 1
    elif mnem == 'JMP':
        if len(parts) < 2:
            raise ValueError("JMP expects an address or label")
        target = parts[1]
        if target in labels:
            D = labels[target]
        else:
            D = parse_imm(target)
        if not (0 <= D <= 15):
            raise ValueError("Jump address out of range (0..15)")
    elif mnem == 'JZR':
        # Current encoding: JZR uses the global ALU Zero flag. A/B fields are ignored.
        # Encoding: 1111 xxx xxx aaaa  (D[3:0] = target address)
        if len(parts) < 2:
            raise ValueError("JZR expects an address or label")
        # Accept both `JZR addr` and legacy `JZR R, addr` but ignore any register operand
        if len(parts) >= 3:
            # if second token is a register, treat third as target; otherwise treat second as target
            maybe_reg = parts[1].upper()
            if REG_RE.match(maybe_reg):
                target = parts[2]
            else:
                target = parts[1]
        else:
            target = parts[1]
        A = 0
        B = 0
        if target in labels:
            D = labels[target]
        else:
            D = parse_imm(target)
        if not (0 <= D <= 15):
            raise ValueError("Jump address out of range (0..15)")
    else:
        pass
    word = ((op & 0xF) << 10) | ((A & 0x7) << 7) | ((B & 0x7) << 4) | (D & 0xF)
    return word

def assemble(lines):
    labels = first_pass(lines)
    out_words = []
    addr = 0
    for raw in lines:
        line = re.split(r'[;#]', raw, maxsplit=1)[0].strip()
        if not line:
            continue
        if line.endswith(':'):
            continue
        m = re.match(r'^([A-Za-z_][A-Za-z0-9_]*):(.*)$', line)
        if m:
            rest = m.group(2).strip()
            if not rest:
                continue
            line = rest
        parts = [p for p in re.split(r'[\s,]+', line) if p]
        if not parts:
            continue
        word = encode_instruction(parts, labels)
        # store tuple (word, parsed tokens for comment formatting)
        out_words.append((word, parts))
        addr += 1
    return out_words

def pretty_source(parts):
    if not parts:
        return 'NOP'
    mnem = parts[0].upper()
    if mnem in ('AND','OR','ADD','ANDN','ORN','SUB','SLT','MUL','DIV','MOV') and len(parts) >= 3:
        return f"{mnem} {parts[1].upper()}, {parts[2].upper()}"
    if mnem == 'MOVI' and len(parts) >= 3:
        return f"{mnem} {parts[1].upper()}, {parts[2]}"
    if mnem == 'CMP' and len(parts) >= 4:
        return f"{mnem} {parts[1].upper()}, {parts[2].upper()}, {parts[3].upper()}"
    if mnem == 'SHIFT' and len(parts) >= 4:
        return f"{mnem} {parts[1].upper()}, {parts[2].upper()}, {parts[3].upper()}"
    if mnem == 'JMP' and len(parts) >= 2:
        return f"{mnem} {parts[1]}"
    if mnem == 'JZR':
        # Prefer showing the jump target only (global Zero flag). Show last token as target.
        if len(parts) >= 2:
            target = parts[-1]
            return f"{mnem} {target}"
    return ' '.join(parts)

def format_rom_line(index, word, parts, is_last=False):
    comment = pretty_source(parts) if parts else 'NOP'
    comment = f"ROM {index}: {comment}"
    comma = '' if is_last else ','
    return f'     "{format(word, "014b")}"{comma} -- {comment}'

def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 1
    inf = argv[1]
    outp = argv[2]
    with open(inf, 'r') as f:
        lines = f.readlines()
    insts = assemble(lines)
    # pad with zeros up to 16 words (ROM size), keep empty comment
    while len(insts) < 16:
        insts.append((0, ''))
    with open(outp + '.bin','w') as fb:
        for i, (w, parts) in enumerate(insts):
            fb.write(format_rom_line(i, w, parts, is_last=(i == len(insts) - 1)) + '\n')
    with open(outp + '.hex','w') as fh:
        for w, _c in insts:
            fh.write(format(w & 0xFFFF, '04X') + '\n')
    print(f"Wrote {len(insts)} words to {outp}.bin and {outp}.hex")
    return 0

if __name__ == '__main__':
    sys.exit(main(sys.argv))
