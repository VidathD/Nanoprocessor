----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 10:17:43 PM
-- Design Name: 
-- Module Name: RCA_3 - Behavioral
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

entity RCA_3 is
    Port ( A0 : in SL;
           A1 : in SL;
           A2 : in SL;
           S0 : out SL;
           S1 : out SL;
           S2 : out SL); 
end RCA_3;

-- Optimization pragmas for carry chain propagation
architecture Behavioral of RCA_3 is
component FA
port (
    A: in SL;
    B : in SL;
    C_in: in SL;
    S: out SL;
    C_out : out SL);
 end component;

SIGNAL FA0_S, FA0_C, FA1_S, FA1_C, FA2_S : std_logic;

begin

    FA_0 : FA
        port map (
            A => A0,
            B => '1',
            C_in => '0',
            S => S0,
            C_Out => FA0_C);
     
    FA_1 : FA
        port map (
            A => A1,
            B => '0',
            C_in => FA0_C,
            S => S1,
            C_Out => FA1_C);
         
    FA_2 : FA
        port map (
            A => A2,
            B => '0',
            C_in => FA1_C,
            S => S2,
            C_Out => open);

end Behavioral;
