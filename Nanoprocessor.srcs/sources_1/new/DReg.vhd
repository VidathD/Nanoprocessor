----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.04.2026 14:41:31
-- Design Name: 
-- Module Name: DReg - Behavioral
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

entity DReg is
    Port ( D : in DT;
           Res : in STD_LOGIC;
           Clk : in STD_LOGIC;
           En : in STD_LOGIC;
           Q : out DT);
end DReg;

architecture Behavioral of DReg is
-- Optimization pragmas for area reduction
(* SHREG_EXTRACT = "NO" *)
(* KEEP_HIERARCHY = "FALSE" *)
begin

    process (Clk) begin
        if (rising_edge(Clk)) then -- Check for rising edge of clock pulse
            if Res = '1' then      -- Clear output if reset is high
                Q <= "0000";
            elsif En = '1' then    -- Optimized: removed nested if
                Q <= D;
            end if;
        end if;
    end process;

end Behavioral;
