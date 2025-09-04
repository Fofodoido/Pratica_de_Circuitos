
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity circuito_ULA_tb is
end circuito_ULA_tb;

architecture Behavioral of circuito_ULA_tb is
    component ULA_exp6
        Port ( A : in  STD_LOGIC_VECTOR (3 downto 0);
               B : in  STD_LOGIC_VECTOR (3 downto 0);
               SS : in  STD_LOGIC_VECTOR (1 downto 0);
               F : out  STD_LOGIC_VECTOR (3 downto 0);
               over : out  STD_LOGIC;
               c_out : out  STD_LOGIC);
    end component;
    
    signal sA: STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal sB: STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal sF: STD_LOGIC_VECTOR (3 downto 0);
    signal sSS : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal sover: STD_LOGIC;
    signal sc_out: STD_LOGIC;
begin
    U: ULA_exp6 port map(
        A => sA,
        B => sB,
        SS => sSS,
        F => sF,
        over => sover,
        c_out => sc_out
    );

    stimulus : process
    begin
    --SOMA:
        sA <= "0000"; sB <= "0000"; sSS <= "00"; wait for 10 ns; --0+0 = 0
        sA <= "0001"; sB <= "0010"; sSS <= "00"; wait for 10 ns; --1+2 = 3
        sA <= "0001"; sB <= "0111"; sSS <= "00"; wait for 10 ns; --1+7 = 8 overflow = 1
        sA <= "0001"; sB <= "1111"; sSS <= "00"; wait for 10 ns; --1 + (-1) = 0 c_out = 1
        sA <= "1000"; sB <= "1010"; sSS <= "00"; wait for 10 ns; --(-8) + (-6) = -12 overflow = 1 e c_out = 1
     --SUBTRAÇÃO:   
        sA <= "0000"; sB <= "0000"; sSS <= "01"; wait for 10 ns; --0-0 = 0
        sA <= "0001"; sB <= "0001"; sSS <= "01"; wait for 10 ns; --1-1 = 0 c_out = 1
        sA <= "0111"; sB <= "1111"; sSS <= "01"; wait for 10 ns; --7 - (-1) = 8 overflow = 1
        sA <= "1000"; sB <= "0001"; sSS <= "01"; wait for 10 ns; --(-8) - 1 = -9 overflow = 1 e c_out = 1
     --AND
        sA <= "1000"; sB <= "0011"; sSS <= "10"; wait for 10 ns;
        sA <= "0100"; sB <= "1101"; sSS <= "10"; wait for 10 ns;
     --OR
        sA <= "1000"; sB <= "0111"; sSS <= "11"; wait for 10 ns;
        sA <= "1001"; sB <= "1111"; sSS <= "11"; wait for 10 ns;
        wait;
    end process stimulus;

end Behavioral;
