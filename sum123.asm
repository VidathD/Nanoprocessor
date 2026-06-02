; sum123.asm - compute 1 + 2 + 3 -> result in R7
; assembler: assembler.py

MOVI R7, 0    ; clear accumulator
MOVI R1, 1
ADD  R7, R1   ; R7 = R7 + 1
MOVI R1, 2
ADD  R7, R1   ; R7 = R7 + 2
MOVI R1, 3
ADD  R7, R1   ; R7 = R7 + 3  -> result 6
JMP  7        ; loop at address 7
