----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.05.2026 21:43:43
-- Design Name: 
-- Module Name: Test_ROM - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;
use work.buses.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Test_ROM is
    Port ( address : in ROM;
           data : out I
    );
end Test_ROM;

architecture Behavioral of Test_ROM is

type rom_type is array (0 to 7) of I;

signal instruction_ROM : rom_type := (
     "101110000001", -- ROM 0: MOVI R7, 1  (Start in R7 = 1)
     "100010000010", -- ROM 1: MOVI R1, 2  (Store 2 in R1)
     "001110010000", -- ROM 2: ADD R7, R1  (R7 = 1 + 2 = 3)
     "100100000011", -- ROM 3: MOVI R2, 3  (Store 3 in R2)
     "010100000000", -- ROM 4: NEG R2      (R2 = -3)
     "001110100000", -- ROM 5: ADD R7, R2  (R7 = 3 + (-3) = 0)
     "110010000000", -- ROM 6: JZR R1, 0   (Jump to ROM 0 if R1 is zero, but R1 is 2, so continue)
     "110000000111"  -- ROM 7: JZR R0, 7   (Jump to ROM 7 if R0 is zero, but R0 is always 0, so jump to ROM 7 continuously)
 );
 
begin
data <= instruction_ROM(to_integer(unsigned(address)));

end Behavioral;