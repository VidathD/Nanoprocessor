----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/30/2026 10:45:32 AM
-- Design Name: 
-- Module Name: TB_Mux_2_to_4 - Behavioral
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

entity TB_Mux_2_to_4 is
--  Port ( );
end TB_Mux_2_to_4;

architecture Behavioral of TB_Mux_2_to_4 is
    -- Component Declaration
    component Mux_2_to_4
        Port ( D0 : in STD_LOGIC_VECTOR (3 downto 0);
               D1 : in STD_LOGIC_VECTOR (3 downto 0);
               S  : in STD_LOGIC;
               Y  : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    -- Signals
    signal D0 : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal D1 : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal S  : STD_LOGIC := '0';
    signal Y  : STD_LOGIC_VECTOR(3 downto 0);

begin
    -- Instantiate UUT
    UUT: Mux_2_to_4 port map (
        D0 => D0,
        D1 => D1,
        S  => S,
        Y  => Y
    );

    -- Stimulus process
    stim_proc: process
    begin
        -- Assign distinct 4-bit test values (Change these to your index numbers!)
        D0 <= "1010"; -- Decimal 10
        D1 <= "0011"; -- Decimal 3

        -- Select D0
        S <= '0';
        wait for 100 ns;

        -- Select D1
        S <= '1';
        wait for 100 ns;
        
        -- Change data and re-test
        D0 <= "1111"; 
        D1 <= "0000"; 
        S <= '0';
        wait for 100 ns;
        
        S <= '1';
        wait;
    end process;
end Behavioral;
