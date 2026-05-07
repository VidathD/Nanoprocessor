----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/30/2026 10:47:37 AM
-- Design Name: 
-- Module Name: TB_Mux_8_to_4 - Behavioral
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

entity TB_Mux_8_to_4 is
--  Port ( );
end TB_Mux_8_to_4;

architecture Behavioral of TB_Mux_8_to_4 is
    -- Local aliases to avoid depending on work.Buses
    subtype DT is std_logic_vector(3 downto 0);
    subtype I is std_logic_vector(13 downto 0);
    subtype M is std_logic_vector(2 downto 0);
    subtype SL is std_logic;
    subtype ROM is std_logic_vector(3 downto 0);
    subtype Seg7 is std_logic_vector(6 downto 0);

    component Mux_8_to_4
        Port ( D0 : in std_logic_vector(3 downto 0);
               D1 : in std_logic_vector(3 downto 0);
               D2 : in std_logic_vector(3 downto 0);
               D3 : in std_logic_vector(3 downto 0);
               D4 : in std_logic_vector(3 downto 0);
               D5 : in std_logic_vector(3 downto 0);
               D6 : in std_logic_vector(3 downto 0);
               D7 : in std_logic_vector(3 downto 0);
               S  : in STD_LOGIC_VECTOR (2 downto 0);
               Y  : out std_logic_vector(3 downto 0));
    end component;

    -- Data signals
    signal D0, D1, D2, D3, D4, D5, D6, D7 : std_logic_vector(3 downto 0) := (others => '0');
    signal S : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Y : std_logic_vector(3 downto 0);

begin
    -- Instantiate UUT
    UUT: Mux_8_to_4 port map (
        D0 => D0, D1 => D1, D2 => D2, D3 => D3, 
        D4 => D4, D5 => D5, D6 => D6, D7 => D7,
        S => S, Y => Y
    );


--index
-- 240139A --11 1010 1010 0000 1011
-- 240177L --11 1010 1010 0011 0001
-- 240143F --11 1010 1010 0000 1111
-- 240142C --11 1010 1010 0000 1110
--We use last 3 bits of indexes of 4 members
--last 3 bits {011, 001, 111, 110}


    -- Stimulus process
    stim_proc: process
    begin
        -- Provide distinct data to each of the 8 inputs
        D0 <= "0000"; -- 0
        D1 <= "0001"; -- 1
        D2 <= "0010"; -- 2
        D3 <= "0011"; -- 3
        D4 <= "0100"; -- 4
        D5 <= "0101"; -- 5
        D6 <= "0110"; -- 6
        D7 <= "0111"; -- 7

        -- Loop through all 8 possible select values
        S <= "011"; wait for 100 ns; -- Should output D0 (0000)
        S <= "001"; wait for 100 ns; -- Should output D1 (0001)
        S <= "111"; wait for 100 ns; -- Should output D2 (0010)
        S <= "110"; wait for 100 ns; -- Should output D3 (0011)
        
        --S <= "100"; wait for 100 ns; -- Should output D4 (0100)
        --S <= "101"; wait for 100 ns; -- Should output D5 (0101)
        --S <= "110"; wait for 100 ns; -- Should output D6 (0110)
        --S <= "111"; wait for 100 ns; -- Should output D7 (0111)

        wait;
    end process;
end Behavioral;
