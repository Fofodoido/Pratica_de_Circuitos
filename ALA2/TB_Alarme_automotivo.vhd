library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Alarme_automotivo is
end TB_Alarme_automotivo;

architecture Simulacao of TB_Alarme_automotivo is
    signal P, I, F, A : STD_LOGIC;
begin
 
    UUT: entity work.Alarme_automotivo port map (P, I, F, A);
    
    process
    begin
        -- Caso 111 LIGADO (Caso iv)
        P <= '1'; I <= '1'; F <= '1'; wait for 10 ns;
        
        -- Caso 110 LIGADO (Caso iii)
        P <= '1'; I <= '1'; F <= '0'; wait for 10 ns;
        
        -- Caso 101 LIGADO (Caso ii)
        P <= '1'; I <= '0'; F <= '1'; wait for 10 ns;
        
        -- Caso 100
        P <= '1'; I <= '0'; F <= '0'; wait for 10 ns;
        
        -- Caso 011
        P <= '0'; I <= '1'; F <= '1'; wait for 10 ns;
        
        -- 010
        P <= '0'; I <= '1'; F <= '0'; wait for 10 ns;
        
        -- Caso 001 LIGADO (Caso i)
        P <= '0'; I <= '0'; F <= '1'; wait for 10 ns;
        
        -- 000
        P <= '0'; I <= '0'; F <= '0'; wait for 10 ns;
        
        wait;
    end process;
end Simulacao;