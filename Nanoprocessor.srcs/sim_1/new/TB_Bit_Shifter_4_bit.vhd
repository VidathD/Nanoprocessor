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

component Bit_Shifter_4_bit
        Port ( 
       A     : in  std_logic_vector (3 downto 0);
       Ctrl  : in  std_logic_vector (1 downto 0);
       Q     : out std_logic_vector (3 downto 0);
       Overflow : out std_logic
     );
end component;
    signal A_tb:std_logic_vector (3 downto 0):= "0000";
    signal Ctrl_tb:std_logic_vector (1 downto 0):= "00";
    signal Q_tb:std_logic_vector (3 downto 0);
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
        
       A_tb <= "1011"; Ctrl_tb <= "00";
        wait for 100 ns;

        A_tb <= "1111"; Ctrl_tb <= "11";
        wait for 100 ns;

        A_tb <= "0000"; Ctrl_tb <= "10";
        wait for 100 ns;

        A_tb <= "0000"; Ctrl_tb <= "01";
        wait for 100 ns;
        
        A_tb <= "1011"; Ctrl_tb <= "01";
        wait for 100 ns;
     
        wait ;
end process;

end Behavioral;
