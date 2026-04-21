library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package Buses is

    type buses_8x4 is array (7 downto 0) of std_logic_vector(3 downto 0);
    type buses_4x8 is array (3 downto 0) of std_logic_vector(7 downto 0);
    
end package Buses;