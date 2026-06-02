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
--use work.buses.all;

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
    subtype DT is std_logic_vector(3 downto 0);
--    subtype I is std_logic_vector(11 downto 0);
    subtype I is std_logic_vector(13 downto 0);
    subtype M is std_logic_vector(2 downto 0);
--    subtype R is std_logic_vector(3 downto 0);
    subtype bus8 is std_logic_vector(7 downto 0);
    subtype bus16 is std_logic_vector(15 downto 0);
    subtype SL is std_logic;
    subtype ROM is std_logic_vector(3 downto 0);
    subtype Seg7 is std_logic_vector(6 downto 0);
    
    component Nanoprocessor
        Port ( Clk : in SL;
               Reset : in SL;
               Zero : out SL;
               Overflow : out SL;
               Underflow : out SL;
               ZeroDivError : out SL;
               Led : out DT;
               S_7Seg : out Seg7;
               anode: out STD_LOGIC_VECTOR (3 downto 0));
    end component;

-- instantiate entity directly and use common bus types
signal Clk, Reset : SL;
signal Zero, Overflow, Underflow, ZeroDivError : SL;
signal Led : DT;
signal S_7Seg : Seg7;
signal anode : STD_LOGIC_VECTOR (3 downto 0);

begin
    UUT : Nanoprocessor port map (
        Clk => Clk,
        Reset => Reset,
        Zero => Zero,
        Overflow => Overflow,
        Underflow => Underflow,
        ZeroDivError => ZeroDivError,
        Led => Led,
        S_7Seg => S_7Seg,
        anode => anode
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
            wait for 10 ns;
            Clk <= '1';
            wait for 10 ns;
        end loop;
    end process;
    

end Behavioral;
