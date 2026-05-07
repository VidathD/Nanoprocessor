----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.05.2026 10:40:58
-- Design Name: 
-- Module Name: ALU - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.buses.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ALU is
    Port ( A : in DT;
           B : in DT;
           OpCode : in STD_LOGIC_VECTOR (3 downto 0);
           ShiftDir : in SL;
           CmpType : in STD_LOGIC_VECTOR (2 downto 0);
           Overflow : out SL;
           Underflow : out SL;
           Zero : out SL;
           Error : out SL;
           Result : out DT);
end ALU;

architecture Behavioral of ALU is
    component AND_4bit
        Port ( A : in DT;
               B : in DT;
               S : out DT);
    end component;
    
    component OR_4bit
        Port ( A : in DT;
               B : in DT;
               S : out DT);
    end component;
    
    component NOT_4bit
        Port ( A : in DT;
               Abar : out DT);
    end component;
    
    component Bar_to_Neg
        Port ( Abar : in DT;
               Aneg : out DT);
    end component;
    
    component Mux_2_to_4
        Port ( D0 : in DT;
               D1 : in DT;
               S : in SL;
               Y : out DT);
    end component;
    
    component RCA_4_base
        Port ( 
            A     : in DT;
            B     : in DT;
            C_in  : in SL;
            S     : out DT;
            Overflow : out SL;
            Zero : out SL
        );
    end component;
    
    component Multiplier_4_bit
        Port ( 
            A : in  DT;
            B : in  DT;
            P : out DT;
            Overflow : out SL
        );
    end component;
    
    component Divider_4_bit
        Port ( 
            A     : in  DT; 
            B     : in  DT; 
            Q     : out DT; 
            Error : out SL;
            Underflow : out SL;
            Overflow : out SL                 
        );
    end component;
    
    component Bit_Shifter_4_bit
        Port ( 
            A     : in  DT;
            Ctrl  : in  SL;
            Q     : out DT;
            Overflow : out SL
        );
    end component;
    
    component Mux_16_to_4
        Port ( D0 : in DT;
               D1 : in DT;
               D2 : in DT;
               D3 : in DT;
               D4 : in DT;
               D5 : in DT;
               D6 : in DT;
               D7 : in DT;
               D8 : in DT;
               D9 : in DT;
               D10 : in DT;
               D11 : in DT;
               D12 : in DT;
               D13 : in DT;
               D14 : in DT;
               D15 : in DT;
               S : in STD_LOGIC_VECTOR (3 downto 0);
               Y : out DT);
    end component;

-- Opcode mapping (3-bit standard ALU, then extended with bit 3):
-- 0000 (0):  AND (A AND B)
-- 0001 (1):  OR (A OR B)
-- 0010 (2):  ADD (A + B)
-- 0011 (3):  Bbar (NOT B)
-- 0100 (4):  A AND Bbar (A AND NOT B)
-- 0101 (5):  A OR Bbar (A OR NOT B)
-- 0110 (6):  SUB (A - B)
-- 0111 (7):  NEG (-B, two's complement)
-- 1000 (8):  CMP (Compare based on CmpType)
-- 1001 (9):  SHIFT (Bit shift)
-- 1010 (10): MUL (A * B)
-- 1011 (11): DIV (A / B)
-- 1100 (12): (unused - MOVI handled at writeback)
-- 1101 (13): MOV (Move = B)
-- 1110 (14): JMP (unused ALU operation)
-- 1111 (15): JZR (unused ALU operation)

signal Bbar : DT;
signal Bneg : DT;
signal ANDResult : DT;
signal ORResult : DT;
signal ADDResult : DT;
signal SubResult : DT;
signal AandBbar : DT;
signal AorBbar : DT;
signal CmpResult : DT;
signal ShiftResult : DT;
signal MulResult : DT;
signal DivResult : DT;
signal FinalResult : DT;
signal AddOvf, AddZero : SL;
signal MulOvf : SL;
signal DivErr : SL:='0';
signal DivUndf : SL:='0';
signal DivOvf : SL;
signal ShiftOvf : SL;
signal SubZero : SL;
signal SubNeg : SL;
signal SubPos : SL;
signal IsAdd : SL;
signal IsMul : SL;
signal IsShift : SL;
signal IsDiv : SL;

begin

    -- Compute NOT of B
    NOT_4bit_0 : NOT_4bit port map (
        A => B,
        Abar => Bbar
    );
    
    -- Compute NEG of B (two's complement)
    Bar_to_Neg_0 : Bar_to_Neg port map (
        Abar => Bbar,
        Aneg => Bneg
    );
    
    -- OpCode 0: AND (A AND B)
    AND_4bit_0 : AND_4bit port map (
        A => A,
        B => B,
        S => ANDResult
    );
    
    -- OpCode 1: OR (A OR B)
    OR_4bit_0 : OR_4bit port map (
        A => A,
        B => B,
        S => ORResult
    );
    
    -- OpCode 2: ADD (A + B)
    RCA_ADD : RCA_4_base port map (
        A => A,
        B => B,
        C_in => '0',
        S => ADDResult,
        Overflow => AddOvf,
        Zero => AddZero
    );
    
    -- OpCode 7: SUB (A - B) = A + (-B)
    RCA_SUB : RCA_4_base port map (
        A => A,
        B => Bneg,
        C_in => '0',
        S => SubResult,
        Overflow => open,
        Zero => open
    );
    
    -- OpCode 4: A AND Bbar (A AND NOT B)
    AandBbar <= A and Bbar;
    
    -- OpCode 5: A OR Bbar (A OR NOT B)
    AorBbar <= A or Bbar;

    SubZero <= not (SubResult(0) or SubResult(1) or SubResult(2) or SubResult(3));
    SubNeg <= SubResult(3);
    SubPos <= not SubResult(3) and not SubZero;
    
    -- OpCode 8: CMP (Compare A vs B, result based on CmpType in bits 2-0)
    -- CmpType values: 000=LT, 001=EQ, 010=GT, 011=LE, 100=GE
    CmpResult(3 downto 1) <= "000";
    CmpResult(0) <= ((not CmpType(2)) and (not CmpType(1)) and (not CmpType(0)) and SubNeg) or
                    ((not CmpType(2)) and (not CmpType(1)) and CmpType(0) and SubZero) or
                    ((not CmpType(2)) and CmpType(1) and (not CmpType(0)) and SubPos) or
                    ((not CmpType(2)) and CmpType(1) and CmpType(0) and (SubNeg or SubZero)) or
                    (CmpType(2) and (not CmpType(1)) and (not CmpType(0)) and (SubPos or SubZero));
    
    -- OpCode 9: SHIFT (Bit shift, direction in ShiftDir)
    BitShifter : Bit_Shifter_4_bit port map (
        A => A,
        Ctrl => ShiftDir,
        Q => ShiftResult,
        Overflow => ShiftOvf
    );
    
    -- OpCode 10: MUL (A * B)
    Multiplier : Multiplier_4_bit port map (
        A => A,
        B => B,
        P => MulResult,
        Overflow => MulOvf
    );
    
    -- OpCode 11: DIV (A / B)
    Divider : Divider_4_bit port map (
        A => A,
        B => B,
        Q => DivResult,
        Error => DivErr,
        Underflow => DivUndf,
        Overflow => DivOvf
    );

    IsAdd <= not OpCode(3) and not OpCode(2) and OpCode(1) and not OpCode(0);
    IsMul <= OpCode(3) and not OpCode(2) and OpCode(1) and not OpCode(0);
    IsShift <= not OpCode(3) and OpCode(2) and not OpCode(1) and OpCode(0);
    IsDiv <= not OpCode(3) and OpCode(2) and OpCode(1) and OpCode(0);
    
    -- Final Result Multiplexer - Route to Result based on OpCode
    Output_Mux : Mux_16_to_4 port map(
        D0 => ANDResult,
        D1 => ORResult,
        D2 => ADDResult,
        D3 => Bbar,
        D4 => AandBbar,
        D5 => AorBbar,
        D6 => SubResult,
        D7 => Bneg,
        D8 => CmpResult,
        D9 => ShiftResult,
        D10 => MulResult,
        D11 => DivResult,
        D12 => "0000",
        D13 => B,
        D14 => "0000",
        D15 => "0000",
        S => OpCode,
        Y => FinalResult
    );
    
    Result <= FinalResult;
    
    -- Zero flag: Result is all zeros
    Zero <= not(finalResult(0) or finalResult(1) or finalResult(2) or finalResult(3));
    
    -- Overflow flag: From ADD operation
    Overflow <= (IsAdd and AddOvf) or
                (IsMul and MulOvf) or
                (IsShift and ShiftOvf) or
                (IsDiv and DivOvf);
    
    -- Underflow flag: From DIV operation
    Underflow <= DivUndf;
    
    -- Error flag: From DIV operation (division by zero)
    Error <= DivErr;

end Behavioral;
