----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/05/2026 03:17:11 PM
-- Design Name: 
-- Module Name: TB_Divider_4_bit - Behavioral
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

entity TB_Divider_4_bit is
--  Port ( );
end TB_Divider_4_bit;

architecture Behavioral of TB_Divider_4_bit is
    -- Local aliases to avoid depending on work.Buses
    subtype DT is std_logic_vector(3 downto 0);
    subtype I is std_logic_vector(13 downto 0);
    subtype M is std_logic_vector(2 downto 0);
    subtype SL is std_logic;
    subtype ROM is std_logic_vector(3 downto 0);
    subtype Seg7 is std_logic_vector(6 downto 0);

    component Divider_4_bit
        Port ( 
            A : in  std_logic_vector(3 downto 0); 
            B : in  std_logic_vector(3 downto 0); 
            Q : out std_logic_vector(3 downto 0); 
           Error : out std_logic;
           Underflow: out std_logic                        
        );
    end component;
    
    signal A_tb : std_logic_vector(3 downto 0) := "0000";
    signal B_tb : std_logic_vector(3 downto 0) := "0000";
    signal Q_tb : std_logic_vector(3 downto 0);
    signal Error_tb : std_logic;
    signal Underflow_tb: std_logic;
    
begin
    uut: Divider_4_bit 
    port map (
        A => A_tb,
        B => B_tb,
        Q => Q_tb,
        Error => Error_tb,
        Underflow => Underflow_tb
    );
     process
       begin
   
           --index 240139A --11 1010 1010 0000 1011
                -- 240177L --11 1010 1010 0011 0001
                -- 240143F --11 1010 1010 0000 1111
                -- 240142C --11 1010 1010 0000 1110
                
           A_tb <= "1011"; B_tb <= "0001";
           wait for 100 ns;
   
           A_tb <= "1111"; B_tb <= "1110";
           wait for 100 ns;
   
           A_tb <= "0000"; B_tb <= "0011";
           wait for 100 ns;
   
           A_tb <= "0000"; B_tb <= "0000";
           wait for 100 ns;
   
           A_tb <= "1010"; B_tb <= "1010";
           wait for 100 ns;
   
   
           wait; 
       end process;

end Behavioral;
