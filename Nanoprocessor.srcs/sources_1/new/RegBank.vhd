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
    Port ( RegSel : in M;
           D : in DT;
           Res : in STD_LOGIC;
           Clk : in STD_LOGIC;
           RegVals : out DB);
end RegBank;

architecture Behavioral of RegBank is
    component Decoder_4_to_16
        Port ( I : in M;
               EN : in STD_LOGIC;
               Y : out bus16);
    end component;
    
    component DReg
        Port ( D : in DT;
               Res : in STD_LOGIC;
               Clk : in STD_LOGIC;
               En : in STD_LOGIC;
               Q : out DT);
    end component;
        
signal RegSelArr : bus16;

begin

    RegDecoder : Decoder_4_to_16
        port map(
            I  => RegSel,
            EN => '1',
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
        D   => D,
        Res => Res,
        En  => RegSelArr(1),
        Clk => Clk,
        Q   => RegVals(1)
    );
    
    R2 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(2),
        Clk => Clk,
        Q   => RegVals(2)
    );
        
    R3 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(3),
        Clk => Clk,
        Q   => RegVals(3)
    );
    
    R4 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(4),
        Clk => Clk,
        Q   => RegVals(4)
    );
    
    R5 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(5),
        Clk => Clk,
        Q   => RegVals(5)
    );
    
    R6 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(6),
        Clk => Clk,
        Q   => RegVals(6)
    );
    
    R7 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(7),
        Clk => Clk,
        Q   => RegVals(7)
    );
    
    R8 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(8),
        Clk => Clk,
        Q   => RegVals(8)
    );
    
    R9 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(9),
        Clk => Clk,
        Q   => RegVals(9)
    );
    
    R10 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(10),
        Clk => Clk,
        Q   => RegVals(10)
    );
        
    R11 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(11),
        Clk => Clk,
        Q   => RegVals(11)
    );
    
    R12 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(12),
        Clk => Clk,
        Q   => RegVals(12)
    );
    
    R13 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(13),
        Clk => Clk,
        Q   => RegVals(13)
    );
    
    R14 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(14),
        Clk => Clk,
        Q   => RegVals(14)
    );
    
    R15 : DReg port map(
        D   => D,
        Res => Res,
        En  => RegSelArr(15),
        Clk => Clk,
        Q   => RegVals(15)
    );
    
end Behavioral;
