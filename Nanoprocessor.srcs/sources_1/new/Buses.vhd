library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package Buses is

    type buses_8x4 is array (7 downto 0) of std_logic_vector(3 downto 0);
    
    subtype DT is std_logic_vector(3 downto 0);
    subtype I is std_logic_vector(13 downto 0);
    subtype M is std_logic_vector(2 downto 0);
    subtype bus8 is std_logic_vector(7 downto 0);
    subtype bus16 is std_logic_vector(15 downto 0);
    subtype DB is buses_8x4;
    subtype SL is std_logic;
    subtype ROM is std_logic_vector(3 downto 0);
    subtype Seg7 is std_logic_vector(6 downto 0);
    
    
end package Buses;