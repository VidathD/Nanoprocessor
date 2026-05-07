----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.04.2026 19:26:48
-- Design Name: 
-- Module Name: IDU - Behavioral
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
use work.buses.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity IDU is
    Port ( Inst : in I;
           JumpCheck : in SL;
           JumpFlag : out SL;
           JumpAddr : out ROM;
           RegEn : out M;
           LoadSel : out SL;
           IVal : out DT;
           A : out M;
           B : out M;
           ALUOpcode : out std_logic_vector (3 downto 0);
           ShiftDir : out SL;
           CmpType : out std_logic_vector (2 downto 0));
end IDU;

architecture Behavioral of IDU is
    signal Is_Jump : std_logic;
    signal Is_MOVI : std_logic;
    signal Is_MOV : std_logic;
    signal Is_JMP : std_logic;
    signal Is_JZR : std_logic;
    signal WriteEnable : std_logic;

begin
    -- Instruction format: CCCCAAABBBDDDD
    -- C[13:10] = OpCode
    -- A[9:7] = Register A (destination)
    -- B[6:4] = Register B (source)
    -- D[3:0] = Data/Immediate/Control bits
    
    ALUOpcode <= Inst(13 downto 10);
    A <= Inst(9 downto 7);
    B <= Inst(6 downto 4);
    IVal <= Inst(3 downto 0);
    
    -- Extract comparison type from bits 2-0 (used for OpCode 8: CMP)
    CmpType <= Inst(2 downto 0);
    
    -- Shift direction from bit 0 (used for OpCode 9: SHIFT)
    ShiftDir <= Inst(0);
    
    -- Instruction type detection
    Is_MOVI <= not Inst(13) and Inst(12) and Inst(11) and not Inst(10);  -- OpCode 12: MOVI
    Is_MOV  <= not Inst(13) and Inst(12) and Inst(11) and Inst(10);      -- OpCode 13: MOV
    Is_JMP  <= Inst(13) and Inst(12) and not Inst(11) and not Inst(10);  -- OpCode 14: JMP
    Is_JZR  <= Inst(13) and Inst(12) and not Inst(11) and Inst(10);      -- OpCode 15: JZR
    
    Is_Jump <= Is_JMP or (Is_JZR and JumpCheck);
    WriteEnable <= not Is_Jump;
    
    JumpAddr <= Inst(3 downto 0);
    JumpFlag <= Is_Jump;
    
    -- Register enable: only for non-jump and non-MOV/MOVI instructions that write results
    -- MOVI writes IVal to register A
    -- MOV writes B (from ALU) to register A
    -- JMP and JZR don't write
    LoadSel <= Is_MOVI;  -- Select IVal for MOVI only
    
    -- RegEn: Enable write to registers A, B, C based on instruction type
    -- For most operations, write to destination register A
    RegEn(0) <= WriteEnable and Inst(7);  -- Write to R0 if bit 7 set and not jump
    RegEn(1) <= WriteEnable and Inst(8);  -- Write to R1 if bit 8 set and not jump
    RegEn(2) <= WriteEnable and Inst(9);  -- Write to R2 if bit 9 set and not jump

end Behavioral;

