----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/05/2026 08:34:46 AM
-- Design Name: 
-- Module Name: Multiplier_4bit - Behavioral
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

entity Multiplier_4_bit is
    Port ( 
           A        : in  STD_LOGIC_VECTOR (3 downto 0);
           B        : in  STD_LOGIC_VECTOR (3 downto 0);
           P        : out STD_LOGIC_VECTOR (3 downto 0);
           Overflow : out STD_LOGIC
         );
end Multiplier_4_bit;

architecture Behavioral of Multiplier_4_bit is

    signal Full_Result : signed(7 downto 0);
    
begin

    
    Full_Result <= signed(A) * signed(B);

    
    P <= std_logic_vector(Full_Result(3 downto 0));

    --check overflow
    process(Full_Result)
        begin
            
            if (Full_Result(7 downto 3) = "00000" or Full_Result(7 downto 3) = "11111") then
                Overflow <= '0';
            
            else
                Overflow <= '1';
            end if;
    end process;

end Behavioral;