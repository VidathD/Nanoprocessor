----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/21/2026 02:38:13 PM
-- Design Name: 
-- Module Name: Add_Sub_4_bit - Behavioral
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

entity Add_Sub_4_bit is
    Port(
        A_AS     : in DT;
        B_AS     : in DT;
        CTRL     : in SL;
        S_AS     : out DT;
        Zero     : out SL;
        OverFlow : out SL
    );
end Add_Sub_4_bit;

architecture Behavioral of Add_Sub_4_bit is


    component RCA_4
        Port ( 
            A     : in DT;
            B     : in DT;
            C_in  : in SL;
            S     : out DT;
            Overflow : out SL
        );
    end component;

    SIGNAL B_inter, S_inter: DT;

begin

    -- XOR logic: 
    B_inter(0) <= B_AS(0) XOR CTRL; 
    B_inter(1) <= B_AS(1) XOR CTRL;
    B_inter(2) <= B_AS(2) XOR CTRL;
    B_inter(3) <= B_AS(3) XOR CTRL;


    RCA_4_0 : RCA_4
        port map(
            A     => A_AS,
            B     => B_inter,
            C_in  => CTRL,
            S     => S_inter,
            Overflow => OverFlow
        );

    Zero<= not(S_inter(0) or S_inter(1) or S_inter(2) or S_inter(3));

    S_AS <= S_inter;

end Behavioral;