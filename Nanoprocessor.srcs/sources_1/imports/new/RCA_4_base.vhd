----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/17/2026 03:01:32 PM
-- Design Name: 
-- Module Name: RCA_4_base - Behavioral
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
use work.buses.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity RCA_4_base is
    Port ( 
        A     : in DT;
        B     : in DT;
        C_in  : in SL;
        S     : out DT;
        Overflow : out SL;
        Zero : out SL
    );
end RCA_4_base;

architecture Behavioral of RCA_4_base is

   component FA
     port (
         A     : in SL;
         B     : in SL;
         C_in  : in SL;
         S     : out SL;
         C_out : out SL
     );
   end component; 
        
   -- Internal carry signals
   signal C : std_logic_vector(3 downto 0);
   signal S_temp : DT;

begin
    -- Extracting specific bits from the vector for each Full Adder
    FA_0 : FA
     port map (
         A     => A(0),
         B     => B(0),
         C_in  => C_in,
         S     => S_temp(0),
         C_Out => C(0)
     );
     
    FA_1 : FA
     port map (
         A     => A(1),
         B     => B(1),
         C_in  => C(0),
         S     => S_temp(1),
         C_Out => C(1)
     );

    FA_2 : FA
     port map (
         A     => A(2),
         B     => B(2),
         C_in  => C(1),
         S     => S_temp(2),
         C_Out => C(2)
     );
    
    FA_3 : FA
     port map (
         A     => A(3),
         B     => B(3),
         C_in  => C(2),
         S     => S_temp(3),
         C_Out => C(3)
     );
     
     Overflow<=C(2) xor C(3);
     S<=S_temp;
     Zero<=not(S_temp(0) or S_temp(1) or S_temp(2) or S_temp(3));

end Behavioral;
