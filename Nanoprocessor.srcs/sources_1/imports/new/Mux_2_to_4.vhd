----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/30/2026 09:45:33 AM
-- Design Name: 
-- Module Name: Mux_2_to_4 - Behavioral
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
use IEEE.NUMERIC_STD.ALL;
use work.buses.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Mux_2_to_4 is
    Port ( D0 : in ROM;
           D1 : in ROM;
           S : in SL;
           Y : out ROM);
end Mux_2_to_4;

architecture Behavioral of Mux_2_to_4 is

    type ROM_Array is array (0 to 1) of ROM;
    signal Inputs : ROM_Array;

begin

    Inputs(0) <= D0;
    Inputs(1) <= D1;

    Y <= Inputs(to_integer(unsigned("0" & S)));
end Behavioral;

