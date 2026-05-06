----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.04.2026 14:33:57
-- Design Name: 
-- Module Name: Nanoprocessor - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Nanoprocessor is
    Port ( Clk : in SL;
           Reset : in SL;
           Zero : out SL;
           Overflow : out SL;
           Underflow : out SL;
           Error : out SL;
           Led : out DT;
           S_7Seg : out STD_LOGIC_VECTOR (6 downto 0);
           anode: out STD_LOGIC_VECTOR (3 downto 0));
           
end Nanoprocessor;

architecture Behavioral of Nanoprocessor is
    component ALU
        Port ( A : in DT;
               B : in DT;
               OpCode : in STD_LOGIC_VECTOR (3 downto 0);
               Overflow : out SL;
               Underflow : out SL;
               Zero : out SL;
               Error : out SL;
               Result : out DT);
    end component;
    
    component RegBank
        Port ( RegSel : in M;
               D : in DT;
               Res : in SL;
               Clk : in SL;
               RegVals : out DB);
    end component;
    
    component IDU
        Port ( Inst : in I;
           JumpCheck : in SL;
           JumpFlag : out SL;
           JumpAddr : out M;
           RegEn : out M;
           LoadSel : out SL;
           IVal : out DT;
           A : out M;
           B : out M;
           ALUOpcode : out STD_LOGIC_VECTOR (3 downto 0);
           BitShiftCtrl : out std_logic_vector (1 downto 0));
    end component;
   
    component Program_ROM
        Port ( address : in M;
               data : out I
        );
    end component;
    
    component Display_LUT
                Port ( pc_address  : in std_logic_vector (3 downto 0);
                   alu_result  : in std_logic_vector (3 downto 0); 
                   seg_pc_tens   : out std_logic_vector (6 downto 0); 
                   seg_pc_units  : out std_logic_vector (6 downto 0); 
                   seg_alu_sign  : out std_logic_vector (6 downto 0); 
                   seg_alu_mag   : out std_logic_vector (6 downto 0)  
                 );
    end component;
    
    component Mux_2_to_3
        Port ( D0 : in M;
           D1 : in M;
           S : in SL;
           Y : out M);
    end component;
    
    component Mux_2_to_4
        Port ( D0 : in DT;
               D1 : in DT;
               S : in SL;
               Y : out DT);
    end component;
    
    component Mux_8_to_4
        Port ( D0 : in DT;
           D1 : in DT;
           D2 : in DT;
           D3 : in DT;
           D4 : in DT;
           D5 : in DT;
           D6 : in DT;
           D7 : in DT;
           S : in M;
           Y : out DT);
    end component;
    
    component Slow_clk
        Port ( clk_in : in SL;
               clk_out : out SL);
    end component;
    
    component Program_Counter
        Port ( Clk : in SL;
               Res : in SL;
               D : in M;
               Q : out M);
    end component;
    
    component RCA_4
        Port ( 
            A     : in STD_LOGIC_VECTOR (3 DOWNTO 0);
            B     : in STD_LOGIC_VECTOR (3 DOWNTO 0);
            C_in  : in STD_LOGIC;
            S     : out STD_LOGIC_VECTOR (3 DOWNTO 0);
            C_out : out STD_LOGIC
        );
    end component;
    
signal s_clk : SL;
signal Ins : I;
signal IAddr : M;
signal DBus : DB;
signal WData : DT;
signal ZeroFlag : SL;
signal AVal,BVal : DT;
signal ALUOpcode : STD_LOGIC_VECTOR (3 downto 0);
signal SumVal : DT;
signal RegA,RegB,RegEn:M;
signal IVal : DT;
signal LoadSel : SL;
signal JumpAddr : M;
signal JumpFlag : SL;
signal InstPos : M;
signal InstInc : M;
signal InstIncCarry : SL;

signal ALU_Mag : STD_LOGIC_VECTOR (6 downto 0);
signal ALU_Sign : STD_LOGIC_VECTOR (6 downto 0);
signal PC_Ones : STD_LOGIC_VECTOR (6 downto 0);
signal PC_Tens : STD_LOGIC_VECTOR (6 downto 0);

signal refresh_counter : unsigned(19 downto 0) := (others => '0');
signal LED_activating_counter : std_logic_vector(1 downto 0);

begin
    Zero<=ZeroFlag;
    Led<=DBus(7);
    
    ALU_0 : ALU port map (

    );
    
    IDU_0 : IDU port map (
        Inst=>Ins,
        JumpCheck=>ZeroFlag,
        JumpFlag=>JumpFlag,
        JumpAddr=>JumpAddr,
        RegEn=>RegEn,
        LoadSel=>LoadSel,
        IVal=>IVal,
        A=>RegA,
        B=>RegB,
        ALUOpcode=>ALUOpcode   
    );
    
    RegBank_0 : RegBank port map (
        RegSel=>RegEn,
        D=>WData,
        Res=>Reset,
        Clk=>s_clk,
        RegVals=>DBus 
    );
    
    S7_LUT : Display_LUT port map(
<<<<<<< Updated upstream
            pc_address   => IAddr,      
            alu_result   => DBus(7),    
            seg_pc_tens  => PC_Tens,
            seg_pc_units => PC_Ones,
            seg_alu_sign => ALU_Sign,
            seg_alu_mag  => ALU_Mag
        );
=======
        pc_address => IAddr,
        alu_result => DBus(7),
        seg_pc_tens=>PC_Tens,
        seg_pc_units=>PC_Ones,
        seg_alu_sign=>ALU_Sign,
        seg_alu_mag=>ALU_Mag
    );
>>>>>>> Stashed changes
    
    Mux_A : Mux_8_to_4 port map (
        D0=>Dbus(0),
        D1=>Dbus(1),
        D2=>Dbus(2),
        D3=>Dbus(3),
        D4=>Dbus(4),
        D5=>Dbus(5),
        D6=>Dbus(6),
        D7=>Dbus(7),
        S=>RegA,
        Y=>AVal
    );
    
    Mux_B : Mux_8_to_4 port map (
        D0=>Dbus(0),
        D1=>Dbus(1),
        D2=>Dbus(2),
        D3=>Dbus(3),
        D4=>Dbus(4),
        D5=>Dbus(5),
        D6=>Dbus(6),
        D7=>Dbus(7),
        S=>RegB,
        Y=>BVal
    );
    
    PC_Mux : Mux_2_to_4 port map (
        D0=>InstInc,
        D1=>JumpAddr,
        S=>JumpFlag,
        Y=>InstPos
    );
    
    Reg_Write_Mux : Mux_2_to_4 port map (
        D0=>SumVal,
        D1=>IVal,
        S=>LoadSel,
        Y=>WData
    );
    
    P_ROM : Program_ROM port map (
        address=>IAddr,
        data=>Ins
    );
    
    Slow_Clock : Slow_clk port map (
        clk_in=>clk,
        clk_out=>s_clk
    );

    PC_0 : Program_Counter port map (
        Clk=>s_clk,
        Res=>Reset,
        D=>InstPos,
        Q=>IAddr
    );
    
    PC_Inc : RCA_4 port map (
        A=>IAddr,
        B=>"0001",
        S=>InstInc,
        C_out=>InstIncCarry,
        C_in=>'0'
    );
    -----display
    process(Clk)
        begin
            if rising_edge(Clk) then
                refresh_counter <= refresh_counter + 1;
            end if;
        end process;
    
      
        LED_activating_counter <= std_logic_vector(refresh_counter(19 downto 18));
    
        
        process(LED_activating_counter, PC_Tens, PC_Ones, ALU_Sign, ALU_Mag)
        begin
            case LED_activating_counter is
                when "00" =>
                    anode <= "0111";       
                    S_7Seg <= PC_Tens;
                    
                when "01" =>
                    anode <= "1011";         
                    S_7Seg <= PC_Ones;
                    
                when "10" =>
                    anode <= "1101";        
                    S_7Seg <= ALU_Sign;
                    
                when "11" =>
                    anode <= "1110";         
                    S_7Seg <= ALU_Mag;
                    
                when others =>
                    anode <= "1111";         
                    S_7Seg <= "1111111";
            end case;
        end process;
end Behavioral;
