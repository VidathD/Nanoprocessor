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

--process(A,Ctrl)
--    begin
        
--        Overflow <= '0';

--        --  No Shift 
--        if (Ctrl = "00") then
--            Q <= A;
            
--        -- Shift Left (Multiply by 2)
--        elsif (Ctrl = "01") then
--            Q <= std_logic_vector(shift_left(unsigned(A), 1));
            

--            if ((A(3) xor A(2)) = '1') then
--                Overflow <= '1';
--            else
--                Overflow <= '0';
--            end if;
            
--        -- Shift Right (Divide positive numbers)
--        elsif (Ctrl = "10") then
--            Q <= std_logic_vector(shift_right(unsigned(A), 1));
            
--        -- Shift Right (Divide negative numbers)
--        elsif (Ctrl = "11") then
--            Q <= std_logic_vector(shift_right(signed(A), 1));
            

            
--        end if;
--    end process;
    process (Ctrl) begin
        if (Ctrl='1') then
            Overflow<=A(3) xor A(2);
            Q(0)<='0';
            Q(1)<=A(0);
            Q(2)<=A(1);
            Q(3)<=A(2);
        else
            Overflow<='0';
            Q(0)<=A(1);
            Q(1)<=A(2);
            Q(2)<=A(3);
            Q(3)<=A(3);
        end if;
    end process;
end Behavioral;