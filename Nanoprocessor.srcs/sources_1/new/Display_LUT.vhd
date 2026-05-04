----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/03/2026 11:39:13 PM
-- Design Name: 
-- Module Name: Display_LUT - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Display_LUT is
    Port ( 
           
           pc_address  : in std_logic_vector (3 downto 0);
           alu_result  : in std_logic_vector (3 downto 0); 
           
           
           seg_pc_tens   : out std_logic_vector (6 downto 0); 
           seg_pc_units  : out std_logic_vector (6 downto 0); 
           seg_alu_sign  : out std_logic_vector (6 downto 0); 
           seg_alu_mag   : out std_logic_vector (6 downto 0)  
         );
end Display_LUT;

architecture Behavioral of Display_LUT is
    type rom_type is array (0 to 15) of std_logic_vector(6 downto 0);

    --display 1 (0 or 1)
    signal pc_tens_ROM : rom_type := (
        "1000000", "1000000", "1000000", "1000000", -- 0 to 3  (Shows '0')
        "1000000", "1000000", "1000000", "1000000", -- 4 to 7  (Shows '0')
        "1000000", "1000000",                       -- 8 to 9  (Shows '0')
        "1111001", "1111001", "1111001", "1111001", -- 10 to 13 (Shows '1')
        "1111001", "1111001"                        -- 14 to 15 (Shows '1')
    );

    --display 2 (0 to 9)
    signal pc_units_ROM : rom_type := (
        "1000000", --  0 -> 0
        "1111001", --  1 -> 1
        "0100100", --  2 -> 2
        "0110000", --  3 -> 3
        "0011001", --  4 -> 4
        "0010010", --  5 -> 5
        "0000010", --  6 -> 6
        "1111000", --  7 -> 7
        "0000000", --  8 -> 8
        "0010000", --  9 -> 9
        "1000000", --  10 -> 0 (for 10)
        "1111001", --  11 -> 1 (for 11)
        "0100100", --  12 -> 2 (for 12)
        "0110000", --  13 -> 3 (for 13)
        "0011001", --  14 -> 4 (for 14)
        "0010010"  --  15 -> 5 (for 15)
    );

    --ALU sign (- or +)
    signal alu_sign_ROM : rom_type := (
        "1111111", "1111111", "1111111", "1111111", -- 0 to 3   
        "1111111", "1111111", "1111111", "1111111", -- 4 to 7   
        "0111111", "0111111", "0111111", "0111111", -- -8 to -5 
        "0111111", "0111111", "0111111", "0111111"  -- -4 to -1 
    );

    --ALU magnitude
    signal alu_mag_ROM : rom_type := (
        "1000000", -- 0 (0000) -> 0
        "1111001", -- 1 (0001) -> 1
        "0100100", -- 2 (0010) -> 2
        "0110000", -- 3 (0011) -> 3
        "0011001", -- 4 (0100) -> 4
        "0010010", -- 5 (0101) -> 5
        "0000010", -- 6 (0110) -> 6
        "1111000", -- 7 (0111) -> 7
        "0000000", -- -8 (1000) -> 8
        "1111000", -- -7 (1001) -> 7
        "0000010", -- -6 (1010) -> 6
        "0010010", -- -5 (1011) -> 5
        "0011001", -- -4 (1100) -> 4
        "0110000", -- -3 (1101) -> 3
        "0100100", -- -2 (1110) -> 2
        "1111001"  -- -1 (1111) -> 1
    );

begin

    seg_pc_tens  <= pc_tens_ROM(to_integer(unsigned(pc_address)));
    seg_pc_units <= pc_units_ROM(to_integer(unsigned(pc_address)));
    
    seg_alu_sign <= alu_sign_ROM(to_integer(unsigned(alu_result)));
    seg_alu_mag  <= alu_mag_ROM(to_integer(unsigned(alu_result)));

end Behavioral;