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
use IEEE.NUMERIC_STD.ALL;
use work.buses.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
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
           ZeroDivError : out SL;
           Led : out DT;
           S_7Seg : out Seg7;
           anode: out STD_LOGIC_VECTOR (3 downto 0));
           
end Nanoprocessor;

architecture Behavioral of Nanoprocessor is
    component ALU
        Port ( A : in DT;
               B : in DT;
               OpCode : in STD_LOGIC_VECTOR (3 downto 0);
               ShiftDir : in SL;
               CmpType : in STD_LOGIC_VECTOR (2 downto 0);
               Overflow : out SL;
               Underflow : out SL;
               Zero : out SL;
               ZeroDivError : out SL;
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
           JumpAddr : out ROM;
           RegEn : out M;
           LoadSel : out SL;
           IVal : out DT;
           A : out M;
           B : out M;
           ALUOpcode : out STD_LOGIC_VECTOR (3 downto 0);
           ShiftDir : out SL;
           CmpType : out STD_LOGIC_VECTOR (2 downto 0));
    end component;
   
    component Program_ROM
        Port ( address : in ROM;
               data : out I
        );
    end component;
    
--    component Testing_ROM
--        Port ( address : in ROM;
--               data : out I
--        );
--    end component;
    
    component Display_LUT
                Port ( pc_address  : in ROM;
                   alu_result  : in DT; 
                   seg_pc_tens   : out Seg7; 
                   seg_pc_units  : out Seg7; 
                   seg_alu_sign  : out Seg7; 
                   seg_alu_mag   : out Seg7  
                 );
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
               D : in ROM;
               Q : out ROM);
    end component;
    
    component RCA_4_base
        Port ( 
            A     : in DT;
            B     : in DT;
            C_in  : in SL;
            S     : out DT;
            Overflow : out SL
        );
    end component;
    
signal s_clk : SL;
signal Ins : I;
signal IAddr : ROM;
signal DBus : DB;
signal WData : DT;
signal ZeroFlag : SL;
signal AVal,BVal : DT;
signal ALUOpcode : STD_LOGIC_VECTOR (3 downto 0);
signal ALUResult : DT;
signal RegA,RegB,RegEn:M;
signal IVal : DT;
signal LoadSel : SL;
signal JumpAddr : ROM;
signal JumpFlag : SL;
signal InstPos : ROM;
signal InstInc : ROM;
signal ShiftDir : SL;
signal CmpType : STD_LOGIC_VECTOR (2 downto 0);
signal ALU_Mag : Seg7;
signal ALU_Sign : Seg7;
signal PC_Ones : Seg7;
signal PC_Tens : Seg7;
signal RegAIsZero : SL;

signal refresh_counter : unsigned(19 downto 0) := (others => '0');
signal LED_activating_counter : std_logic_vector(1 downto 0);

begin
    Zero<=ZeroFlag;
    Led<=DBus(7);
    RegAIsZero <= not (AVal(0) or AVal(1) or AVal(2) or AVal(3));
    
    ALU_0 : ALU port map (
        A=>AVal,
        B=>BVal,
        OpCode=>ALUOpcode,
        ShiftDir=>ShiftDIr,
        CmpType=>CmpType,
        Overflow=>Overflow,
        Underflow=>Underflow,
        Zero=>ZeroFlag,
        ZeroDivError=>ZeroDivError,
        Result=>ALUResult
    );
    
    IDU_0 : IDU port map (
        Inst=>Ins,
        JumpCheck=>RegAIsZero,
        JumpFlag=>JumpFlag,
        JumpAddr=>JumpAddr,
        RegEn=>RegEn,
        LoadSel=>LoadSel,
        IVal=>IVal,
        A=>RegA,
        B=>RegB,
        ALUOpcode=>ALUOpcode,
        ShiftDir=>ShiftDir,
        CmpType=>CmpType
    );
    
    RegBank_0 : RegBank port map (
        RegSel=>RegEn,
        D=>WData,
        Res=>Reset,
        Clk=>s_clk,
        RegVals=>DBus 
    );
    
    S7_LUT : Display_LUT port map(
            pc_address   => IAddr,      
            alu_result   => DBus(7),    
            seg_pc_tens  => PC_Tens,
            seg_pc_units => PC_Ones,
            seg_alu_sign => ALU_Sign,
            seg_alu_mag  => ALU_Mag
        );
    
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
        D0=>ALUResult,
        D1=>IVal,
        S=>LoadSel,
        Y=>WData
    );
    
    P_ROM : Program_ROM port map (
        address=>IAddr,
        data=>Ins
    );
    
--    T_ROM : Testing_ROM port map (
--        address=>IAddr,
--        data=>Ins
--    );
    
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
    
    PC_Inc : RCA_4_base port map (
        A=>IAddr,
        B=>"0001",
        S=>InstInc,
        C_in=>'0',
        Overflow=>open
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
