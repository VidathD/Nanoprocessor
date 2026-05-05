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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Bit_Shifter_4_bit is
    Port ( 
           A     : in  std_logic_vector (3 downto 0);
           Ctrl  : in  std_logic_vector (1 downto 0);
           Q     : out std_logic_vector (3 downto 0);
           Overflow : out std_logic
         );
end Bit_Shifter_4_bit;

architecture Behavioral of Bit_Shifter_4_bit is
begin

process(A,Ctrl)
    begin
        
        Overflow <= '0';

        --  No Shift 
        if (Ctrl = "00") then
            Q <= A;
            
        -- Shift Left (Multiply by 2)
        elsif (Ctrl = "01") then
            Q <= std_logic_vector(shift_left(unsigned(A), 1));
            

            if ((A(3) xor A(2)) = '1') then
                Overflow <= '1';
            else
                Overflow <= '0';
            end if;
            
        -- Shift Right (Divide positive numbers)
        elsif (Ctrl = "10") then
            Q <= std_logic_vector(shift_right(unsigned(A), 1));
            
        -- Shift Right (Divide negative numbers)
        elsif (Ctrl = "11") then
            Q <= std_logic_vector(shift_right(signed(A), 1));
            

            
        end if;
    end process;

end Behavioral;