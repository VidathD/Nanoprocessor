----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/30/2026 09:53:10 AM
-- Design Name: 
-- Module Name: Mux_8_to_4 - Behavioral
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

entity Mux_8_to_4 is
    Port ( D0 : in DT;
           D1 : in DT;
           D2 : in DT;
           D3 : in DT;
           D4 : in DT;
           D5 : in DT;
           D6 : in DT;
           D7 : in DT;
           S : in STD_LOGIC_VECTOR (2 downto 0);
           Y : out DT);
end Mux_8_to_4;

architecture Behavioral of Mux_8_to_4 is

    type DT_Array is array (0 to 7) of DT;
    signal Inputs : DT_Array;

begin

    Inputs(0) <= D0;
    Inputs(1) <= D1;
    Inputs(2) <= D2;
    Inputs(3) <= D3;
    Inputs(4) <= D4;
    Inputs(5) <= D5;
    Inputs(6) <= D6;
    Inputs(7) <= D7;

    Y <= Inputs(to_integer(unsigned(S)));
end Behavioral;
