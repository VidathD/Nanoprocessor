----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/05/2026 01:34:33 PM
-- Design Name: 
-- Module Name: Bit_Shifter_4_bit - Behavioral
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

entity Bit_Shifter_4_bit is
    Port ( 
           A     : in  DT;
           Ctrl  : in  SL;
           Q     : out DT;
           Overflow : out SL
         );
end Bit_Shifter_4_bit;

architecture Behavioral of Bit_Shifter_4_bit is
begin

    Overflow <= Ctrl and (A(3) xor A(2));
    Q(0) <= A(1) and not Ctrl;
    Q(1) <= (A(0) and Ctrl) or (A(2) and not Ctrl);
    Q(2) <= (A(1) and Ctrl) or (A(3) and not Ctrl);
    Q(3) <= (A(2) and Ctrl) or (A(3) and not Ctrl);
end Behavioral;