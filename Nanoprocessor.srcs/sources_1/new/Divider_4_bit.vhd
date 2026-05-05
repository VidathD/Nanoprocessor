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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Divider_4_bit is
    Port ( 
           A     : in  std_logic_vector (3 downto 0); 
           B     : in  std_logic_vector (3 downto 0); 
           Q     : out std_logic_vector (3 downto 0); 
           Error : out std_logic;
           Underflow: out std_logic                      
         );
end Divider_4_bit;

architecture Behavioral of Divider_4_bit is
begin

    process(A, B)
    begin
        Error <= '0';
        Underflow <= '0';
        -- Divide by Zero Check
        if (B = "0000") then
            Error <= '1';    
            Q <= "0000";     
            
        -- Check (-8 divided by -1)
        elsif (A = "1000" and B = "1111") then
            Error <= '1';    
            Q <= "0000";     
            
        
        else
            Error <= '0';    -- Keep Error LED OFF
            Q <= std_logic_vector(signed(A) / signed(B));
            
            if (signed(A) /= 0 and abs(signed(A)) < abs(signed(B))) then
                    Underflow <= '1';
                else
                    Underflow <= '0';
            end if;
        end if;
        
    end process;

end Behavioral;