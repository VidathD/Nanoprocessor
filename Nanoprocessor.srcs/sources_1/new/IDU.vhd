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
           JumpAddr : out M;
           RegEn : out M;
           LoadSel : out SL;
           IVal : out DT;
           A : out M;
           B : out M;
           SubCtrl : out SL);
end IDU;

-- Optimized: Removed unused signals OpCode and Reg
architecture Behavioral of IDU is
    -- We must declare both internal wires here
    signal Is_Jump  : std_logic;
    signal Write_En : std_logic; 

begin
    -- 1. Direct Wiring (Slicing the instruction)
    A        <= Inst(9 downto 7);
    B        <= Inst(6 downto 4);
    IVal     <= Inst(3 downto 0);
    LoadSel  <= Inst(11);
    JumpAddr <= Inst(2 downto 0);
    
    -- 2. Optimized Logic (The Master Switches)
    Is_Jump  <= Inst(11) and Inst(10);
    JumpFlag <= Is_Jump and JumpCheck;
    SubCtrl  <= Inst(10) and (not Inst(11));
    
    -- 3. The "Safety Lock" Optimization
    Write_En <= not Is_Jump; 
    
    RegEn(0) <= Write_En and Inst(7);
    RegEn(1) <= Write_En and Inst(8);
    RegEn(2) <= Write_En and Inst(9);

end Behavioral;

