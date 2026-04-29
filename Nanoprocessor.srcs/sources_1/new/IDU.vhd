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
           A : out DT;
           B : out DT;
           SubCtrl : out SL);
end IDU;

architecture Behavioral of IDU is
    signal OpCode : std_logic_vector (1 downto 0) := Inst(11 downto 10);
    signal Reg : M := Inst(9 downto 7);
    signal RegB: M := Inst (6 downto 4);
    signal Data : DT := Inst(3 downto 0);

begin
    process begin
        if OpCode = "01" then
            LoadSel<='1';
            IVal<=Data;
            RegEn<=Reg;
            
        end if;
    end process;

end Behavioral;

