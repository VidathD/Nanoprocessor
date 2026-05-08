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
use work.buses.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Mux_2_to_4 is
    Port ( D0 : in DT;
           D1 : in DT;
           S : in SL;
           Y : out DT);
end Mux_2_to_4;

architecture Behavioral of Mux_2_to_4 is

signal Sbar : SL;

begin
    Sbar<=not S;
    Y(0)<=(D0(0) and Sbar) or (D1(0) and S);
    Y(1)<=(D0(1) and Sbar) or (D1(1) and S);
    Y(2)<=(D0(2) and Sbar) or (D1(2) and S);
    Y(3)<=(D0(3) and Sbar) or (D1(3) and S);
end Behavioral;

