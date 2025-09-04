library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top_tb is
end entity;

architecture sim of top_tb is
    -- Sinais de teste
    signal clk_tb      : std_logic := '0';
    signal rst_tb      : std_logic := '1';
    signal start_stop_tb : std_logic := '0';
    signal seg_tb      : std_logic_vector(6 downto 0);
    signal an_tb       : std_logic_vector(2 downto 0);
    
    -- Constantes
    constant CLK_PERIOD : time := 20 ns;  -- 50 MHz
    constant PULSE_WIDTH : time := 100 ns;
    
    -- Sinais auxiliares para verificação
    signal simulated_time : time := 0 ns;
begin

    -- Instanciação do DUT (Device Under Test)
    uut: entity work.top
        port map (
            clk        => clk_tb,
            rst        => rst_tb,
            start_stop => start_stop_tb,
            seg        => seg_tb,
            an         => an_tb
        );

    -- Geração do clock de 50 MHz
    clk_process: process
    begin
        while true loop
            clk_tb <= '0';
            wait for CLK_PERIOD/2;
            clk_tb <= '1';
            wait for CLK_PERIOD/2;
            simulated_time <= simulated_time + CLK_PERIOD;
        end loop;
    end process;

    -- Processo de estímulo
    stim_proc: process
    begin
        -- Inicialização com reset
        report "Aplicando reset inicial";
        rst_tb <= '1';
        wait for 200 ns;
        rst_tb <= '0';
        wait for 100 ns;
        
        -- Teste 1: Inicia o cronômetro e conta por 5 segundos
        report "Teste 1: Iniciando contagem por 5 segundos";
        start_stop_tb <= '1';  -- Pressiona start
        wait for PULSE_WIDTH;
        start_stop_tb <= '0';  -- Libera o botão
        wait for 5 sec - PULSE_WIDTH;
        
        -- Teste 2: Pausa por 2 segundos
        report "Teste 2: Pausando por 2 segundos";
        start_stop_tb <= '1';  -- Pressiona stop
        wait for PULSE_WIDTH;
        start_stop_tb <= '0';
        wait for 2 sec;
        
        -- Teste 3: Continua contagem por mais 3 segundos
        report "Teste 3: Continuando contagem por 3 segundos";
        start_stop_tb <= '1';  -- Pressiona start
        wait for PULSE_WIDTH;
        start_stop_tb <= '0';
        wait for 3 sec;
        
        -- Teste 4: Reset durante a contagem
        report "Teste 4: Reset durante a contagem";
        rst_tb <= '1';
        wait for PULSE_WIDTH;
        rst_tb <= '0';
        wait for 1 sec;
        
        -- Teste 5: Contagem até 1 minuto
        report "Teste 5: Contagem até 1 minuto";
        start_stop_tb <= '1';
        wait for PULSE_WIDTH;
        start_stop_tb <= '0';
        wait for 60 sec;
        
        -- Teste 6: Pausa e verifica se mantém o valor
        report "Teste 6: Verificando pausa";
        start_stop_tb <= '1';
        wait for PULSE_WIDTH;
        start_stop_tb <= '0';
        wait for 3 sec;
        
        -- Teste 7: Reset final
        report "Teste 7: Reset final";
        rst_tb <= '1';
        wait for PULSE_WIDTH;
        rst_tb <= '0';
        
        -- Finalização
        report "Simulação concluída após " & time'image(simulated_time);
        wait;
    end process;

    -- Processo de verificação (opcional)
    verification: process
    begin
        wait until rst_tb = '0' and start_stop_tb'event;
        
        -- Aqui você pode adicionar verificações automáticas
        -- Exemplo: verificar se os displays mostram os valores corretos
        
        wait;
    end process;

end architecture;