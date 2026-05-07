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
    -- Local aliases to avoid depending on work.Buses
    subtype DT is std_logic_vector(3 downto 0);
    subtype I is std_logic_vector(13 downto 0);
    subtype M is std_logic_vector(2 downto 0);
    subtype SL is std_logic;
    subtype ROM is std_logic_vector(3 downto 0);
    subtype Seg7 is std_logic_vector(6 downto 0);

    component Program_ROM
        Port ( address : in std_logic_vector(3 downto 0);
               data    : out std_logic_vector(13 downto 0));
    end component;

    signal tb_address : std_logic_vector(3 downto 0) := "0000";
    signal tb_data    : std_logic_vector(13 downto 0);
    
begin

    UUT: Program_ROM port map (
        address => tb_address,
        data    => tb_data
    );
    process
    begin
        tb_address <= "0000";
        wait for 50 ns;

        tb_address <= "0001";
        wait for 50 ns;

        tb_address <= "0010";
        wait for 50 ns;

        tb_address <= "0011";
        wait for 50 ns;

        tb_address <= "0100";
        wait for 50 ns;

        tb_address <= "0101";
        wait for 50 ns;

        tb_address <= "0110";
        wait for 50 ns;

        tb_address <= "0111";
        wait for 50 ns;

        tb_address <= "1000";
        wait for 50 ns;

        tb_address <= "1001";
        wait for 50 ns;

        tb_address <= "1010";
        wait for 50 ns;

        tb_address <= "1011";
        wait for 50 ns;

        tb_address <= "1100";
        wait for 50 ns;

        tb_address <= "1101";
        wait for 50 ns;

        tb_address <= "1110";
        wait for 50 ns;

        tb_address <= "1111";
        wait for 50 ns;

        wait;
    end process;

end Behavioral;
