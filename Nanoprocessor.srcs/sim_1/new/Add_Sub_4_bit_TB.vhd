----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/29/2026 10:00:47 PM
-- Design Name: 
-- Module Name: Add_Sub_4_bit_TB - Behavioral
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

entity Add_Sub_4_bit_TB is
--  Port ( );
end Add_Sub_4_bit_TB;

architecture Behavioral of Add_Sub_4_bit_TB is

component Add_Sub_4_bit
        Port(
            A_AS     : in STD_LOGIC_VECTOR (3 DOWNTO 0);
            B_AS     : in STD_LOGIC_VECTOR (3 DOWNTO 0);
            CTRL     : in STD_LOGIC;
            S_AS     : out STD_LOGIC_VECTOR(3 DOWNTO 0);
            Zero     : out STD_LOGIC;
            OverFlow : out STD_LOGIC
        );
    end component;

    signal tb_A_AS     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal tb_B_AS     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal tb_CTRL     : STD_LOGIC := '0';
    
    signal tb_S_AS     : STD_LOGIC_VECTOR(3 downto 0);
    signal tb_Zero     : STD_LOGIC;
    signal tb_OverFlow : STD_LOGIC;
    
begin

    UUT: Add_Sub_4_bit port map (
        A_AS     => tb_A_AS,
        B_AS     => tb_B_AS,
        CTRL     => tb_CTRL,
        S_AS     => tb_S_AS,
        Zero     => tb_Zero,
        OverFlow => tb_OverFlow
    );

    process
    begin
     
        --index 240139A --11 1010 1010 0000 1011
             -- 240177L --11 1010 1010 0011 0001
             -- 240143F --11 1010 1010 0000 1111
             -- 240142C --11 1010 1010 0000 1110
             
        --Addition
        tb_CTRL <= '0'; 

        tb_A_AS <= "1011"; 
        tb_B_AS <= "0001";
        wait for 100 ns;   

        tb_A_AS <= "1111"; 
        tb_B_AS <= "1110"; 
        wait for 100 ns;   

        tb_A_AS <= "0000"; 
        tb_B_AS <= "0011"; 
        wait for 100 ns;
        
        --Substraction
        tb_CTRL <= '1'; 
        
        tb_A_AS <= "1010"; 
        tb_B_AS <= "1010"; 
        wait for 100 ns;   

        tb_A_AS <= "1011"; 
        tb_B_AS <= "0001"; 
        wait for 100 ns;  

        tb_A_AS <= "1111"; 
        tb_B_AS <= "1110"; 
        wait for 100 ns;   


        wait;
    end process;           
end Behavioral;
