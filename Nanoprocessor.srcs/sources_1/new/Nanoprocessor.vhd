----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.04.2026 14:33:57
-- Design Name: 
-- Module Name: Nanoprocessor - Behavioral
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

entity Nanoprocessor is
    Port ( Clk : in SL;
           Rest : in SL;
           Zero : out SL;
           Overflow : out SL;
           Led : out DT;
           S_7Seg : out STD_LOGIC_VECTOR (6 downto 0);
           anode: out STD_LOGIC_VECTOR (3 downto 0));
           
end Nanoprocessor;

architecture Behavioral of Nanoprocessor is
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
    
    component RegBank
        Port ( RegSel : in M;
               D : in DT;
               Res : in STD_LOGIC;
               Clk : in STD_LOGIC;
               RegVals : out DB);
    end component;
    
    component IDU
        Port ( Inst : in I;
           JumpCheck : in SL;
           JumpFlag : out SL;
           JumpAddr : out M;
           RegEn : out M;
           LoadSel : out SL;
           IVal : out DT;
           A : out M;
           B : out M;
           SubCtrl : out SL);
    end component;
   
    component Program_ROM
        Port ( address : in std_logic_vector (2 downto 0);
               data : out std_logic_vector (11 downto 0)
        );
    end component;
    
    component LUT_16_7
        Port ( address : in STD_LOGIC_VECTOR (3 downto 0);
               data : out STD_LOGIC_VECTOR (6 downto 0));
    end component;
    
    

begin
    anode<="1110";


end Behavioral;
