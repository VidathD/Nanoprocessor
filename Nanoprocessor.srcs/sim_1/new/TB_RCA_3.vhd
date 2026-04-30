library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_RCA_3 is
--  Port ( );
end TB_RCA_3;

architecture Behavioral of TB_RCA_3 is

COMPONENT RCA_3
PORT(
A0,A1,A2,B0,B1,B2,C_in : IN STD_LOGIC;
S0,S1,S2: OUT STD_LOGIC
);
END COMPONENT;
SIGNAL A0,A1,A2,B0,B1,B2,C_in,S0,S1,S2 : STD_LOGIC;
begin
UUT: RCA_3 PORT MAP(
A0 => A0,
A1 => A1,
A2 => A2,
B0 => B0,
B1 => B1,
B2 => B2,
C_in => C_in,
S0 => S0,
S1 => S1,
S2 => S2
);

process
begin
A0<='1'; A1<='0'; A2<='0';
B0<='0'; B1<='0'; B2<='1';
C_in <='0';
WAIT FOR 100ns;
A0<='0'; A1<='0'; A2<='0';
B0<='0'; B1<='1'; B2<='0';
WAIT FOR 100ns;
A0<='0'; A1<='0'; A2<='1';
B0<='1'; B1<='1'; B2<='1'; 
WAIT FOR 100ns;
A0<='0'; A1<='1'; A2<='1';
B0<='1'; B1<='1'; B2<='1'; 
WAIT FOR 100ns;
A0<='1'; A1<='0'; A2<='1';
B0<='0'; B1<='1'; B2<='0';
WAIT FOR 100ns;
A0<='0'; A1<='1'; A2<='0';
B0<='0'; B1<='1'; B2<='0';
WAIT FOR 100ns;
A0<='0'; A1<='0'; A2<='0'; 
B0<='1'; B1<='1'; B2<='1';
WAIT FOR 100ns;
A0<='0'; A1<='1'; A2<='1'; 
B0<='1'; B1<='0'; B2<='1'; 
WAIT FOR 100ns;
A0<='1'; A1<='0'; A2<='1'; 
B0<='0'; B1<='0'; B2<='0'; 
wait;
end process;


end Behavioral;
