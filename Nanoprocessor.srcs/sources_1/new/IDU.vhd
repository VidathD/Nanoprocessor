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
    
    CmpType <= Inst(2 downto 0);
    
    ShiftDir <= Inst(0);
    
    Is_MOVI <= Inst(13) and Inst(12) and not Inst(11) and not Inst(10);  -- OpCode 12: MOVI
    Is_MOV  <= Inst(13) and Inst(12) and not Inst(11) and Inst(10);      -- OpCode 13: MOV
    Is_JMP  <= Inst(13) and Inst(12) and Inst(11) and not Inst(10);  -- OpCode 14: JMP
    Is_JZR  <= Inst(13) and Inst(12) and Inst(11) and Inst(10);      -- OpCode 15: JZR
    
    Is_Jump <= Is_JMP or (Is_JZR and JumpCheck);
    -- Jump instructions do not write back, whether taken or not.
    WriteEnable <= not (Is_JMP or Is_JZR);
    
    JumpAddr <= Inst(3 downto 0);
    JumpFlag <= Is_Jump;
    
    LoadSel <= Is_MOVI;
    
    RegEn(0) <= WriteEnable and Inst(7); 
    RegEn(1) <= WriteEnable and Inst(8);
    RegEn(2) <= WriteEnable and Inst(9);

end Behavioral;

