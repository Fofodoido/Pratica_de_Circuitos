-- Arquivo: cronometro.vhd

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity cronometro is
    Port ( clk         : in  STD_LOGIC;
           rst         : in  STD_LOGIC;
           start       : in  STD_LOGIC;
           stop        : in  STD_LOGIC;
           anodo       : out STD_LOGIC_VECTOR (2 downto 0);
           segmentos   : out STD_LOGIC_VECTOR (6 downto 0));
end cronometro;

architecture Behavioral of cronometro is

    signal clk_1hz       : STD_LOGIC := '0';
    signal contador_1hz  : INTEGER range 0 to 49_999_999 := 0; -- para clock de 50MHz

    signal minutos       : INTEGER range 0 to 9 := 0;
    signal segundos      : INTEGER range 0 to 59 := 0;

    signal contando      : BOOLEAN := FALSE;

    signal display_sel   : INTEGER range 0 to 2 := 0;
    signal digito        : INTEGER range 0 to 9;

begin

    -- Divisor de clock para gerar pulso de 1Hz
    process(clk, rst)
    begin
        if rst = '1' then
            contador_1hz <= 0;
            clk_1hz <= '0';
        elsif rising_edge(clk) then
            if contador_1hz = 49_999_999 then
                clk_1hz <= not clk_1hz;
                contador_1hz <= 0;
            else
                contador_1hz <= contador_1hz + 1;
            end if;
        end if;
    end process;

    -- Lógica de contagem
    process(clk_1hz, rst)
    begin
        if rst = '1' then
            minutos <= 0;
            segundos <= 0;
            contando <= FALSE;
        elsif rising_edge(clk_1hz) then
            if start = '1' then
                contando <= TRUE;
            elsif stop = '1' then
                contando <= FALSE;
            end if;

            if contando then
                if segundos = 59 then
                    segundos <= 0;
                    if minutos < 9 then
                        minutos <= minutos + 1;
                    end if;
                else
                    segundos <= segundos + 1;
                end if;
            end if;
        end if;
    end process;

    -- Multiplexação dos 3 displays
    process(clk)
    begin
        if rising_edge(clk) then
            case display_sel is
                when 0 =>  -- segundos unidades
                    digito <= segundos mod 10;
                    anodo <= "110";
                when 1 =>  -- segundos dezenas
                    digito <= segundos / 10;
                    anodo <= "101";
                when others =>  -- minutos unidade
                    digito <= minutos;
                    anodo <= "011";
            end case;
            display_sel <= (display_sel + 1) mod 3;
        end if;
    end process;

    -- Codificador BCD para 7 segmentos
    process(digito)
    begin
        case digito is
            when 0 => segmentos <= "1000000";
            when 1 => segmentos <= "1111001";
            when 2 => segmentos <= "0100100";
            when 3 => segmentos <= "0110000";
            when 4 => segmentos <= "0011001";
            when 5 => segmentos <= "0010010";
            when 6 => segmentos <= "0000010";
            when 7 => segmentos <= "1111000";
            when 8 => segmentos <= "0000000";
            when 9 => segmentos <= "0010000";
            when others => segmentos <= "1111111";
        end case;
    end process;

end Behavioral;
