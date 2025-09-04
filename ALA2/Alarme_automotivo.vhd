library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Alarme_automotivo is
    Port (
        F : in  STD_LOGIC;  -- Farol (1 = aceso)
        I : in  STD_LOGIC;  -- Ignição (1 = ligada)
        P : in  STD_LOGIC;  -- Porta (1 = aberta)
        A : out STD_LOGIC   -- Alarme (1 = disparado)
    );
end Alarme_automotivo;

architecture Logica of Alarme_automotivo is
begin
    A <= '0' when (F = '0' and I = '1') or  -- Farol aceso + ignição desligada
                  (P = '0' and I = '0')      -- Porta aberta + ignição ligada
         else '1';
end Logica;