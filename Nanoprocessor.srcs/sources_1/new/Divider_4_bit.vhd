----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/05/2026 01:05:02 PM
-- Design Name: 
-- Module Name: Divider_4_bit - Behavioral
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

entity Divider_4_bit is
    Port ( 
                     A     : in  DT; 
                     B     : in  DT; 
                     Q     : out DT; 
           Error : out std_logic;
           Underflow: out std_logic;
           Overflow : out std_logic                     
         );
end Divider_4_bit;

architecture Behavioral of Divider_4_bit is
    signal DivByZero : std_logic;
    signal DivSpecialOverflow : std_logic;
begin

    DivByZero <= not (B(0) or B(1) or B(2) or B(3));
    DivSpecialOverflow <= A(3) and (not A(2)) and (not A(1)) and (not A(0)) and B(3) and B(2) and B(1) and B(0);

    Error <= DivByZero;
    Overflow <= DivSpecialOverflow;

    process(A, B)
    begin
        Underflow <= '0';
        if (DivByZero = '1') then
            Q <= "0000";     
        elsif (DivSpecialOverflow = '1') then
            Q <= "0000";     
        else
            Q <= std_logic_vector(signed(A) / signed(B));
            if (signed(A) /= 0 and abs(signed(A)) < abs(signed(B))) then
                    Underflow <= '1';
                else
                    Underflow <= '0';
            end if;
        end if;
        
    end process;

end Behavioral;