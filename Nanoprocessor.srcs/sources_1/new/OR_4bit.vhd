----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.05.2026 10:54:19
-- Design Name: 
-- Module Name: OR_4bit - Behavioral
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

entity OR_4bit is
    Port ( A : in DT;
           B : in DT;
           S : out DT);
end OR_4bit;

architecture Behavioral of OR_4bit is

begin
    
    S(0)<=A(0) or B(0);
    S(1)<=A(1) or B(1);
    S(2)<=A(2) or B(2);
    S(3)<=A(3) or B(3);

end Behavioral;
