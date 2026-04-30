----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/30/2026 11:02:27 AM
-- Design Name: 
-- Module Name: TB_Slow_clk - Behavioral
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

entity TB_Slow_clk is
--  Port ( );
end TB_Slow_clk;

architecture Behavioral of TB_Slow_clk is

    -- Component Declaration for the Unit Under Test (UUT)
    component Slow_clk
        Port ( clk_in  : in  STD_LOGIC;
               clk_out : out STD_LOGIC);
    end component;

    -- Signals to connect to the UUT
    signal clk_in  : STD_LOGIC := '0';
    signal clk_out : STD_LOGIC;

    -- Clock period definition (Assuming 100 MHz input clock from BASYS 3)
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    UUT: Slow_clk port map (
        clk_in  => clk_in,
        clk_out => clk_out
    );

    -- Clock generation process
    -- This simulates the continuous 100 MHz fast clock from the FPGA board
    clk_process : process
    begin
        clk_in <= '0';
        wait for clk_period / 2; -- wait 5 ns
        clk_in <= '1';
        wait for clk_period / 2; -- wait 5 ns
    end process;

    -- Stimulus process
    stim_proc : process
    begin
        -- Hold here while the clock runs. 
        -- If you keep the count at 50,000,000 in your source file, you will need to
        -- run the simulation for over 500 ms (500,000,000 ns) to see a single toggle.
        -- If you temporarily change the count to 5 in your source file for testing, 
        -- you will see a toggle after 50 ns.
        wait for 1000 ms; 
        
        wait; -- Stop simulation
    end process;

end Behavioral;
