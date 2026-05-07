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
    -- Full smoke-test program:
    -- 0  MOVI R1, 1
    -- 1  MOVI R2, 2
    -- 2  AND  R3, R1, R2
    -- 3  OR   R4, R1, R2
    -- 4  ADD  R5, R1, R2
    -- 5  Bbar R6, R1
    -- 6  A AND Bbar, R7 = R5 and not R2
    -- 7  A OR Bbar,  R6 = R5 or not R2
    -- 8  SUB  R7, R5, R2
    -- 9  NEG  R6, -R2
    -- 10 CMP  R3, R1, R2, LT
    -- 11 SHIFT R5, R4, left
    -- 12 MUL  R5, R2, R2
    -- 13 DIV  R5, R4, R2
    -- 14 MOV  R6, R5
    -- 15 JMP  15 (halt loop)
    "11001110000001",
    "11000010000010",
    "10101110010000",
    "11000010000011",
    "10101110010000",
    "11000010000100",
    "10101110010000",
    "01011100100000",
    "11100000001001",
    "01111100100000",
    "10000110100000",
    "10011011000001",
    "10101010100000",
    "10111010100000",
    "11011101010000",
    "11100000001111"
 );
 
begin
data <= instruction_ROM(to_integer(unsigned(address)));

end Behavioral;
