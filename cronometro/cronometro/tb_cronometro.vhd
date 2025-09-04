-- Arquivo: tb_cronometro.vhd

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_cronometro is
end tb_cronometro;

architecture behavior of tb_cronometro is

    -- Componentes do DUT
    component cronometro
        Port (
            clk       : in  STD_LOGIC;
            rst       : in  STD_LOGIC;
            start     : in  STD_LOGIC;
            stop      : in  STD_LOGIC;
            anodo     : out STD_LOGIC_VECTOR (2 downto 0);
            segmentos : out STD_LOGIC_VECTOR (6 downto 0)
        );
    end component;

    -- Sinais de teste
    signal clk_tb       : STD_LOGIC := '0';
    signal rst_tb       : STD_LOGIC := '0';
    signal start_tb     : STD_LOGIC := '0';
    signal stop_tb      : STD_LOGIC := '0';
    signal anodo_tb     : STD_LOGIC_VECTOR (2 downto 0);
    signal segmentos_tb : STD_LOGIC_VECTOR (6 downto 0);

begin

    -- Instância do DUT
    uut: cronometro
        Port Map (
            clk       => clk_tb,
            rst       => rst_tb,
            start     => start_tb,
            stop      => stop_tb,
            anodo     => anodo_tb,
            segmentos => segmentos_tb
        );

    -- Geração de clock (50 MHz => 20 ns período)
    clk_process :process
    begin
        while true loop
            clk_tb <= '0';
            wait for 10 ns;
            clk_tb <= '1';
            wait for 10 ns;
        end loop;
    end process;

    -- Estímulos de teste
    stim_proc: process
    begin
        -- Reset inicial
        rst_tb <= '1';
        wait for 100 ns;
        rst_tb <= '0';

        -- Iniciar contagem
        start_tb <= '1';
        wait for 100 ns;
        start_tb <= '0';

        -- Deixar contar por 3 segundos reais (simulados: 3000 * 50ms)
        wait for 6 sec;

        -- Parar contagem
        stop_tb <= '1';
        wait for 100 ns;
        stop_tb <= '0';

        wait for 2 sec;

        -- Reiniciar contagem
        rst_tb <= '1';
        wait for 100 ns;
        rst_tb <= '0';

        -- Iniciar novamente
        start_tb <= '1';
        wait for 100 ns;
        start_tb <= '0';

        wait for 4 sec;

        -- Finalizar simulação
        wait;
    end process;

end behavior;