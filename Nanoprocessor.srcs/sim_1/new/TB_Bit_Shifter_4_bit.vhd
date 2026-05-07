----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/05/2026 03:53:45 PM
-- Design Name: 
-- Module Name: TB_Bit_Shifter_4_bit - Behavioral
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

entity TB_Bit_Shifter_4_bit is
--  Port ( );
end TB_Bit_Shifter_4_bit;

architecture Behavioral of TB_Bit_Shifter_4_bit is
    -- Local aliases to avoid depending on work.Buses
    subtype DT is std_logic_vector(3 downto 0);
    subtype I is std_logic_vector(13 downto 0);
    subtype M is std_logic_vector(2 downto 0);
    subtype SL is std_logic;
    subtype ROM is std_logic_vector(3 downto 0);
    subtype Seg7 is std_logic_vector(6 downto 0);

component Bit_Shifter_4_bit
    Port ( 
        A : in  std_logic_vector(3 downto 0);
        Ctrl : in  std_logic;
        Q : out std_logic_vector(3 downto 0);
        Overflow : out std_logic
    );
end component;
    signal A_tb:std_logic_vector(3 downto 0) := "0000";
    signal Ctrl_tb : std_logic := '0';
    signal Q_tb:std_logic_vector(3 downto 0);
    signal Overflow_tb: std_logic;
begin
    
uut: Bit_Shifter_4_bit 
    port map (
    A => A_tb,
    Ctrl=>Ctrl_tb,
    Q => Q_tb,
    Overflow => Overflow_tb
);

process 
    begin

       --index 240139A --11 1010 1010 0000 1011
        -- 240177L --11 1010 1010 0011 0001
        -- 240143F --11 1010 1010 0000 1111
        -- 240142C --11 1010 1010 0000 1110
        
    A_tb <= "1011"; Ctrl_tb <= '0';
        wait for 100 ns;

     A_tb <= "1111"; Ctrl_tb <= '1';
        wait for 100 ns;

     A_tb <= "0000"; Ctrl_tb <= '0';
        wait for 100 ns;

     A_tb <= "0000"; Ctrl_tb <= '1';
        wait for 100 ns;
        
     A_tb <= "1011"; Ctrl_tb <= '1';
        wait for 100 ns;
     
        wait ;
end process;

end Behavioral;
