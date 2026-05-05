----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.05.2026 10:40:58
-- Design Name: 
-- Module Name: ALU - Behavioral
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

entity ALU is
    Port ( A : in DT;
           B : in DT;
           OpCode : in STD_LOGIC_VECTOR (3 downto 0);
           Overflow : out SL;
           Underflow : out SL;
           Zero : out SL;
           Error : out SL;
           Result : out DT);
end ALU;

architecture Behavioral of ALU is
    component AND_4bit
        Port ( A : in DT;
               B : in DT;
               S : out DT);
    end component;
    
    component OR_4bit
        Port ( A : in DT;
               B : in DT;
               S : out DT);
    end component;
    
    component NOT_4bit
        Port ( A : in DT;
               Abar : out DT);
    end component;
    
    component Bar_to_Neg
        Port ( Abar : in DT;
               Aneg : out DT);
    end component;
    
    component Mux_2_to_4
        Port ( D0 : in DT;
               D1 : in DT;
               S : in SL;
               Y : out DT);
    end component;
    
    component RCA_4_base
        Port ( 
            A     : in DT;
            B     : in DT;
            C_in  : in SL;
            S     : out DT;
            Overflow : out SL;
            Zero : out SL
        );
    end component;
    
    component Multiplier_4_bit
        Port ( 
               A        : in  STD_LOGIC_VECTOR (3 downto 0);
               B        : in  STD_LOGIC_VECTOR (3 downto 0);
               P        : out STD_LOGIC_VECTOR (3 downto 0);
               Overflow : out STD_LOGIC
             );
    end component;
    
    component Divider_4_bit
        Port ( 
               A     : in  std_logic_vector (3 downto 0); 
               B     : in  std_logic_vector (3 downto 0); 
               Q     : out std_logic_vector (3 downto 0); 
               Error : out std_logic;
               Underflow : out std_logic                    
             );
    end component;
    
    component Bit_Shifter_4_bit
        Port ( 
               A     : in  std_logic_vector (3 downto 0);
               Ctrl  : in  std_logic_vector (1 downto 0);
               Q     : out std_logic_vector (3 downto 0);
               Overflow : out std_logic
             );
    end component;
    
    
    

signal Bbar : DT;
signal Bneg : DT;
signal Bfwd : DT;
signal BfwdSum : DT;
signal Overflows : std_logic_vector(2 downto 0);
signal RCAResult : DT;
signal LessThan : DT;
signal Equal : DT;
signal SumZero : SL;
signal GreaterThan : DT;
signal shiftCtrl : std_logic_vector (1 downto 0);
signal S : ALUOut;

begin

    AND_4bit_0 : AND_4bit port map (
        A=>A,
        B=>Bfwd,
        S=>S(0)
    );
    
    OR_4bit_0 : OR_4bit port map (
        A=>A,
        B=>Bfwd,
        S=>S(1)
    );
    
    NOT_4bit_0 : NOT_4bit port map (
        A=>B,
        Abar=>Bbar
    );
    
    Bar_to_Neg_0 : Bar_to_Neg port map (
        Abar=>Bbar,
        Aneg=>Bneg
    );
    
    Bbar_Mux : Mux_2_to_4 port map (
        D0=>B,
        D1=>Bbar,
        S=>OpCode(2),
        Y=>Bfwd
    );
    
    Bneg_Mux : Mux_2_to_4 port map (
        D0=>Bfwd,
        D1=>Bneg,
        S=>OpCode(2),
        Y=>BfwdSum
    );
    
    RCA : RCA_4_base port map (
        A=>A,
        B=>BfwdSum,
        C_in=>'0',
        S=>RCAResult,
        Overflow=>Overflows(0),
        Zero=>SumZero
    );
    
    Mutliplier : Multiplier_4_bit port map (
        A=>A,
        B=>B,
        P=>S(8),
        Overflow=>Overflows(1)
    );
    
    Divider : Divider_4_bit port map (
        A=>A,
        B=>B,
        Q=>S(9),
        Error=>Error,
        Underflow=>Underflow
    );
    
    BitShifter : Bit_Shifter_4_bit port map (
        A=>A,
        Ctrl=>ShiftCtrl,
        Q=>S(7),
        Overflow=>Overflows(3)
    );
    
    Zero<=SumZero;
    
    S(2)<=RCAResult;
    
    LessThan(0)<=RCAResult(3);
    LessThan(3 downto 1)<="000";
    
    Equal(0)<=not SumZero;
    Equal(3 downto 1)<="000";
    
    GreaterThan(0)<=not Equal(0) and not LessThan(0);
    GreaterThan(3 downto 1)<="000";
    
    
    

    

end Behavioral;
