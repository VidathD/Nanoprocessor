----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.04.2026 14:20:53
-- Design Name: 
-- Module Name: RegBank - Behavioral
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
use WORK.BUSES.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity RegBank is
    Port ( RegSel : in STD_LOGIC_VECTOR (2 downto 0);
           Data : in STD_LOGIC_VECTOR (3 downto 0);
           Res : in STD_LOGIC;
           Clk : in STD_LOGIC;
           RegVals : out buses_8x4);
end RegBank;

architecture Behavioral of RegBank is
    component Decoder_3_to_8
        Port ( I : in STD_LOGIC_VECTOR (2 downto 0);
               Y : out STD_LOGIC_VECTOR (7 downto 0));
    end component;
    
    component DReg
        Port ( D : in STD_LOGIC_VECTOR (3 downto 0);
               Res : in STD_LOGIC;
               Clk : in STD_LOGIC;
               En : in STD_LOGIC;
               Q : out STD_LOGIC_VECTOR (3 downto 0));
    end component;
        
signal RegSelArr : std_logic_vector (7 downto 0);

begin

    RegDecoder : Decoder_3_to_8
        port map(
            I  => RegSel,
            Y  => RegSelArr
        );
        
    R0 : DReg port map(
        D   => "0000",
        Res => Res,
        En  => '1',
        Clk => Clk,
        Q   => RegVals(0)
    );
    
    R1 : DReg port map(
        D   => Data,
        Res => Res,
        En  => RegSelArr(1),
        Clk => Clk,
        Q   => RegVals(1)
    );
    
    R2 : DReg port map(
        D   => Data,
        Res => Res,
        En  => RegSelArr(2),
        Clk => Clk,
        Q   => RegVals(2)
    );
        
    R3 : DReg port map(
        D   => Data,
        Res => Res,
        En  => RegSelArr(3),
        Clk => Clk,
        Q   => RegVals(3)
    );
    
    R4 : DReg port map(
        D   => Data,
        Res => Res,
        En  => RegSelArr(4),
        Clk => Clk,
        Q   => RegVals(4)
    );
    
    R5 : DReg port map(
        D   => Data,
        Res => Res,
        En  => RegSelArr(5),
        Clk => Clk,
        Q   => RegVals(5)
    );
    
    R6 : DReg port map(
        D   => Data,
        Res => Res,
        En  => RegSelArr(6),
        Clk => Clk,
        Q   => RegVals(6)
    );
    
    R7 : DReg port map(
        D   => Data,
        Res => Res,
        En  => RegSelArr(7),
        Clk => Clk,
        Q   => RegVals(7)
    );
    
end Behavioral;
