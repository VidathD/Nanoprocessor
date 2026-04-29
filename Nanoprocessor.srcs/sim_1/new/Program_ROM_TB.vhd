----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 08:36:13 PM
-- Design Name: 
-- Module Name: Program_ROM_TB - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Program_ROM_TB is
--  Port ( );
end Program_ROM_TB;

architecture Behavioral of Program_ROM_TB is

    component Program_ROM
        Port ( address : in std_logic_vector (2 downto 0);
               data    : out std_logic_vector (11 downto 0));
    end component;
    
    signal tb_address : std_logic_vector (2 downto 0) := "000";
    signal tb_data    : std_logic_vector (11 downto 0);
    
begin

    UUT: Program_ROM port map (
        address => tb_address,
        data    => tb_data
    );
    process
        begin
                -- Test Address 0 ( MOVI R7, 1 -> 101110000001)
                tb_address <= "000";
                wait for 100 ns;
                
                -- Test Address 1 ( MOVI R1, 2 -> 100010000010)
                tb_address <= "001";
                wait for 100 ns;
                
                -- Test Address 2 (R7, R1 -> 001110010000)
                tb_address <= "010";
                wait for 100 ns;
                
                -- Test Address 3 ( R2, 3 -> 100100000011)
                tb_address <= "011";
                wait for 100 ns;
                
                -- Test Address 4 ( ADD R7, R2 -> 001110100000)
                tb_address <= "100";
                wait for 100 ns;
                
                -- Test Address 5 (JZR R0, 5 -> 110000000101)
                tb_address <= "101";
                wait for 100 ns;
                
                -- Test Address 6 (Empty)
                tb_address <= "110";
                wait for 100 ns;
                
                -- Test Address 7 (Empty)
                tb_address <= "111";
                wait for 100 ns;

                wait;
            end process;

end Behavioral;
