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
    component DReg
        Port ( D : in DT;
               Res : in STD_LOGIC;
               Clk : in STD_LOGIC;
               En : in STD_LOGIC;
               Q : out DT);
    end component;
        
signal RegSelArr : bus8;

begin

    -- Optimized: Direct combinational logic instead of 3-to-8 decoder
    RegSelArr(0) <= '0'; -- R0 is always read-only
    RegSelArr(1) <= '1' when (RegSel = "001") else '0';
    RegSelArr(2) <= '1' when (RegSel = "010") else '0';
    RegSelArr(3) <= '1' when (RegSel = "011") else '0';
    RegSelArr(4) <= '1' when (RegSel = "100") else '0';
    RegSelArr(5) <= '1' when (RegSel = "101") else '0';
    RegSelArr(6) <= '1' when (RegSel = "110") else '0';
    RegSelArr(7) <= '1' when (RegSel = "111") else '0';
        
    -- Optimized: R0 is hardwired to 0000 (read-only register)
    RegVals(0) <= "0000";
    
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
    
end Behavioral;
