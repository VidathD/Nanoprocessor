----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/17/2026 03:01:32 PM
-- Design Name: 
-- Module Name: RCA_4 - Behavioral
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

entity RCA_4 is
    Port ( 
        A     : in STD_LOGIC_VECTOR (3 DOWNTO 0);
        B     : in STD_LOGIC_VECTOR (3 DOWNTO 0);
        C_in  : in STD_LOGIC;
        S     : out STD_LOGIC_VECTOR (3 DOWNTO 0);
        C_out : out STD_LOGIC
    );
end RCA_4;

architecture Behavioral of RCA_4 is

   component FA
     port (
         A     : in std_logic;
         B     : in std_logic;
         C_in  : in std_logic;
         S     : out std_logic;
         C_out : out std_logic
     );
   end component; 
        
   -- Internal carry signals
   SIGNAL FA0_C, FA1_C, FA2_C : std_logic; 

begin
    -- Extracting specific bits from the vector for each Full Adder
    FA_0 : FA
     port map (
         A     => A(0),
         B     => B(0),
         C_in  => C_in,
         S     => S(0),
         C_Out => FA0_C
     );
     
    FA_1 : FA
     port map (
         A     => A(1),
         B     => B(1),
         C_in  => FA0_C,
         S     => S(1),
         C_Out => FA1_C
     );

    FA_2 : FA
     port map (
         A     => A(2),
         B     => B(2),
         C_in  => FA1_C,
         S     => S(2),
         C_Out => FA2_C
     );
    
    FA_3 : FA
     port map (
         A     => A(3),
         B     => B(3),
         C_in  => FA2_C,
         S     => S(3),
         C_Out => C_out
     );

end Behavioral;
