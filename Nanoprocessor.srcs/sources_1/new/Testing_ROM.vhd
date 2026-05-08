----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 08:30:26 PM
-- Design Name: 
-- Module Name: Testing_ROM - Behavioral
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

entity Testing_ROM is
    Port ( address : in ROM;
           data : out I
    );
end Testing_ROM;

architecture Behavioral of Testing_ROM is

type rom_type is array (0 to 15) of I;

signal instruction_ROM : rom_type := (
    -- Two-register test program.
    -- Result is always written back to the first register (A), here R7.
    -- Values are interpreted as signed 4-bit two's-complement values.
    -- 0  MOVI R7, 5
    "11001110000101",
    -- 1  MOVI R1, 3
    "11000010000011",
    -- 2  MOVI R2, 2
    "11000100000010",
    -- 3  AND  R7, R1 -> 5 AND 3 = 1
    "00001110010000",
    -- 4  OR   R7, R2 -> 1 OR 2 = 3
    "00011110100000",
    -- 5  ADD  R7, R1 -> 3 + 3 = 6
    "00101110010000",
    -- 6  SUB  R7, R2 -> 6 - 2 = 4
    "01101110100000",
    -- 7  A AND NOT B, R7 AND NOT R1 -> 4 AND 12 = 4
    "01001110010000",
    -- 8  A OR NOT B, R7 OR NOT R2 -> 4 OR 13 = -3
    "01011110100000",
    -- 9  MUL  R7, R2 -> -3 * 2 = -6
    "10101110100000",
    -- 10 DIV  R7, R2 -> -6 / 2 = -3
    "10111110100000",
    -- 11 CMP  R7, R1, LT -> -3 < 3 = 1
    "10001110010000",
    -- 12 SHIFT R7 left -> 1 << 1 = 2
    "10011110000001",
    -- 13 MOV  R7, R1 -> 3
    "11011110010000",
    -- 14 MOVI R7, 0
    "11001110000000",
    -- 15 JZR 15 (loop once R7 is zero)
    "11110000001111"
 );
 
begin
data <= instruction_ROM(to_integer(unsigned(address)));

end Behavioral;
