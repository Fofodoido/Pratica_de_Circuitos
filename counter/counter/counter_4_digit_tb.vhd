library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_4_digit_tb is
end counter_4_digit_tb;

architecture sim of counter_4_digit_tb is

    constant clk_hz     : integer := 50_000_000;   -- 50 MHz
    constant clk_period : time := 1 sec / clk_hz;

    signal clk          : std_logic := '1';
    signal rst          : std_logic := '1';

    -- Sinais de saída do contador (BCD)
    signal digit1_tb    : std_logic_vector(3 downto 0);
    signal digit2_tb    : std_logic_vector(3 downto 0);
    signal digit3_tb    : std_logic_vector(3 downto 0);
    signal digit4_tb    : std_logic_vector(3 downto 0);

begin

    -- Clock de 50 MHz
    clk <= not clk after clk_period / 2;

    -- Instância do DUT (Design Under Test)
    DUT : entity work.counter(rtl)
    port map (
        clock_i    => clk,
        reset_i    => rst,
        digit1_o   => digit1_tb,
        digit2_o   => digit2_tb,
        digit3_o   => digit3_tb,
        digit4_o   => digit4_tb
    );

    -- Processo de estimulação
    SEQUENCER_PROC : process
    begin
        rst <= '0';                      -- ativa reset
        wait for clk_period * 10;
        rst <= '1';                      -- libera reset
        wait for 5 sec;                  -- simula por 5 segundos
        assert false report "Fim da simulação." severity note;
        wait;
    end process;

end architecture;
