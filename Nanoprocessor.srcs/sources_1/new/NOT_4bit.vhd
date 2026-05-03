----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.05.2026 11:04:54
-- Design Name: 
-- Module Name: NOT_4bit - Behavioral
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

entity NOT_4bit is
    Port ( A : in DT;
       Abar : out DT);
end NOT_4bit;

architecture Behavioral of NOT_4bit is

begin

    Abar(0)<=not A(0);
    Abar(1)<=not A(1);
    Abar(2)<=not A(2);
    Abar(3)<=not A(3);

end Behavioral;
