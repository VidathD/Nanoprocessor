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
           S : in M;
           Y : out DT);
end Mux_8_to_4;

architecture Behavioral of Mux_8_to_4 is
    component Decoder_3_to_8
        port(
            I: in M;
            Y: out bus8);
    end component;

signal Y_dec : bus8;

begin

Decoder_3_to_8_0: Decoder_3_to_8 port map (
    I  => S,
    Y  => Y_dec
);

Y(0) <= (Y_dec(0) AND D0(0)) OR (Y_dec(1) AND D1(0)) OR (Y_dec(2) AND D2(0)) OR (Y_dec(3) AND D3(0)) OR
        (Y_dec(4) AND D4(0)) OR (Y_dec(5) AND D5(0)) OR (Y_dec(6) AND D6(0)) OR (Y_dec(7) AND D7(0));

Y(1) <= (Y_dec(0) AND D0(1)) OR (Y_dec(1) AND D1(1)) OR (Y_dec(2) AND D2(1)) OR (Y_dec(3) AND D3(1)) OR
        (Y_dec(4) AND D4(1)) OR (Y_dec(5) AND D5(1)) OR (Y_dec(6) AND D6(1)) OR (Y_dec(7) AND D7(1));

Y(2) <= (Y_dec(0) AND D0(2)) OR (Y_dec(1) AND D1(2)) OR (Y_dec(2) AND D2(2)) OR (Y_dec(3) AND D3(2)) OR
        (Y_dec(4) AND D4(2)) OR (Y_dec(5) AND D5(2)) OR (Y_dec(6) AND D6(2)) OR (Y_dec(7) AND D7(2));

Y(3) <= (Y_dec(0) AND D0(3)) OR (Y_dec(1) AND D1(3)) OR (Y_dec(2) AND D2(3)) OR (Y_dec(3) AND D3(3)) OR
        (Y_dec(4) AND D4(3)) OR (Y_dec(5) AND D5(3)) OR (Y_dec(6) AND D6(3)) OR (Y_dec(7) AND D7(3));
end Behavioral;
