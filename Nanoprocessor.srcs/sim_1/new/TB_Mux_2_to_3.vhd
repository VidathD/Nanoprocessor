----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/30/2026 10:43:26 AM
-- Design Name: 
-- Module Name: TB_Mux_2_to_3 - Behavioral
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

entity TB_Mux_2_to_3 is
--  Port ( );
end TB_Mux_2_to_3;

--index
-- 240139A --11 1010 1010 0000 1011
-- 240177L --11 1010 1010 0011 0001
-- 240143F --11 1010 1010 0000 1111
-- 240142C --11 1010 1010 0000 1110

architecture Behavioral of TB_Mux_2_to_3 is
    -- Component Declaration
    component Mux_2_to_3
        Port ( D0 : in STD_LOGIC_VECTOR (2 downto 0);
               D1 : in STD_LOGIC_VECTOR (2 downto 0);
               S  : in STD_LOGIC;
               Y  : out STD_LOGIC_VECTOR (2 downto 0));
    end component;

    -- Signals to connect to the UUT (Unit Under Test)
    signal D0 : STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
    signal D1 : STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
    signal S  : STD_LOGIC := '0';
    signal Y  : STD_LOGIC_VECTOR(2 downto 0);

begin
    -- Instantiate the Unit Under Test (UUT)
    UUT: Mux_2_to_3 port map (
        D0 => D0,
        D1 => D1,
        S  => S,
        Y  => Y
    );

    -- Stimulus process
    --we use last 3 indexes of 4 members to implement this
    stim_proc: process
    begin
        -- Provide distinct inputs
        D0 <= "011"; 
        D1 <= "001"; 

        -- Test Select = '0' (Should output D0: 011)
        S <= '0';
        wait for 100 ns;

        -- Test Select = '1' (Should output D1: 001)
        S <= '1';
        wait for 100 ns;

        -- Change data and re-test
        D0 <= "111";
        D1 <= "110";
        S <= '0';
        wait for 100 ns;
        
        S <= '1';
        wait; -- Wait forever
    end process;
end Behavioral;
