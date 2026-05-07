----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07.05.2026 15:08:04
-- Design Name: 
-- Module Name: TB_Nanoprocessor - Behavioral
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

entity TB_Nanoprocessor is
--  Port ( );
end TB_Nanoprocessor;

architecture Behavioral of TB_Nanoprocessor is

    component Nanoprocessor
        Port ( Clk : in std_logic;
               Reset : in std_logic;
               Zero : out std_logic;
               Overflow : out std_logic;
               Underflow : out std_logic;
               ZeroDivError : out std_logic;
               Led : out std_logic_vector(3 downto 0);
               S_7Seg : out std_logic_vector(6 downto 0);
               anode: out STD_LOGIC_VECTOR (3 downto 0));
    end component;

signal Clk,Reset,Zero,Overflow,Underflow,ZeroDivError : std_logic;
signal Led : std_logic_vector(3 downto 0);
signal S_7Seg : std_logic_vector(6 downto 0);
signal anode : STD_LOGIC_VECTOR (3 downto 0);

begin
    UUT : Nanoprocessor port map (
        Clk=>Clk,
        Reset=>Reset,
        Zero=>Zero,
        Overflow=>Overflow,
        Underflow=>Underflow,
        ZeroDivError=>ZeroDivError,
        Led=>Led,
        S_7Seg=>S_7Seg,
        anode=>anode
    );
    process begin
        Reset<='1';
        wait for 200 ns;
        Reset<='0';
        wait;
    end process;
    
    process begin
        loop
            Clk <= '0';
            wait for 5 ns;
            Clk <= '1';
            wait for 5 ns;
        end loop;
    end process;
    

end Behavioral;
