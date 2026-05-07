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
           CompCtrl : out std_logic_vector (1 downto 0));
end IDU;

architecture Behavioral of IDU is
    signal OpCode : std_logic_vector (3 downto 0) := Inst(13 downto 10);
    signal Is_Jump : std_logic;

begin
    A<=Inst(9 downto 7);
    B<=Inst(6 downto 4);
    IVal<=Inst(3 downto 0);
    LoadSel<=Inst(11);
    ShiftDir<=Inst(0);
    CompCtrl<=Inst(1 downto 0);
    
    ALUOpcode<=OpCode;
    
    JumpAddr<=Inst(3 downto 0);
    Is_Jump <= Inst (13) and Inst (12) and Inst(11) and Inst(10);
    JumpFlag<= Is_Jump and JumpCheck;
    
    RegEn(0) <= (not Is_Jump) and Inst(7);
    RegEn(1) <= (not Is_Jump) and Inst(8);
    RegEn(2) <= (not Is_Jump) and Inst(9);

end Behavioral;

