----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 08:30:26 PM
-- Design Name: 
-- Module Name: Program_ROM - Behavioral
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
use ieee.numeric_std.all;
use work.buses.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Program_ROM is
    Port ( address : in ROM;
           data : out I
    );
end Program_ROM;

architecture Behavioral of Program_ROM is

type rom_type is array (0 to 15) of I;

signal instruction_ROM : rom_type := (
--     "101110000001", -- ROM 0: MOVI R7, 1  (Start in R7 = 1)
--     "100010000010", -- ROM 1: MOVI R1, 2  (Store 2 in R1)
--     "001110010000", -- ROM 2: ADD R7, R1  (R7 = 1 + 2 = 3)
--     "011110010000", -- ROM 3: SUB R7, R1  (R7 = 3 - 2 = 1)  
--     "001110010000", -- ROM 4: ADD R7, R1  (R7 = 1 + 2 = 3)  
--     "100100000011", -- ROM 5: MOVI R2, 3  (Store 3 in R2)
--     "001110100000", -- ROM 6: ADD R7, R2  (R7 = 3 + 3 = 6)
--     "110000000111"  -- ROM 7: JZR R0, 7   (Halt program ) 
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000",
    "00000000000000"
 );
 
begin
data <= instruction_ROM(to_integer(unsigned(address)));

end Behavioral;
