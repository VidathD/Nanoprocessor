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
    -- Program: compute 1 + 2 + 3 and store result in R7, then loop.
    -- 0: MOVI R7, 0      ; clear accumulator
    "11001110000000",
    -- 1: MOVI R1, 1
    "11000010000001",
    -- 2: ADD  R7, R1      ; R7 += R1 (0 + 1)
    "00101110010000",
    -- 3: MOVI R1, 2
    "11000010000010",
    -- 4: ADD  R7, R1      ; R7 += 2
    "00101110010000",
    -- 5: MOVI R1, 3
    "11000010000011",
    -- 6: ADD  R7, R1      ; R7 += 3 -> R7 = 6
    "00101110010000",
    -- 7: JMP 7            ; loop here
    "11100000000111",
    -- 8..15: unused filled with zeros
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
