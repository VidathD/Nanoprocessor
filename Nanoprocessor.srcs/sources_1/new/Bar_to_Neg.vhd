----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.05.2026 11:23:26
-- Design Name: 
-- Module Name: Bar_to_Neg - Behavioral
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

entity Bar_to_Neg is
    Port ( Abar : in DT;
           Aneg : out DT);
end Bar_to_Neg;

architecture Behavioral of Bar_to_Neg is

signal c : std_logic_vector(3 downto 0);

begin

    Aneg(0) <= Abar(0) xor '1';
    c(0)    <= Abar(0) and '1';

    Aneg(1) <= Abar(1) xor c(0);
    c(1)    <= Abar(1) and c(0);
    
    Aneg(2) <= Abar(2) xor c(1);
    c(2)    <= Abar(2) and c(1);
    
    Aneg(3) <= Abar(3) xor c(2);

end Behavioral;
