library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_ula2 is
end tb_ula2;

architecture sim of tb_ula2 is
    -- Sinais para conectar ao DUT
    signal clk       : STD_LOGIC := '0';
    signal rst       : STD_LOGIC := '0';
    signal A         : STD_LOGIC := '0';
    signal B         : STD_LOGIC := '0';
    signal SEL       : STD_LOGIC := '0';
    
    signal c_out     : STD_LOGIC;
    signal over      : STD_LOGIC;
    signal oper      : STD_LOGIC_VECTOR(1 downto 0);
    signal display   : STD_LOGIC_VECTOR(6 downto 0);
    signal anode     : STD_LOGIC_VECTOR(3 downto 0);

    -- Constantes e controle
    constant clk_period : time := 20 ns;
    signal test_case : integer := 0;
    
    -- Função para converter std_logic_vector para string hexadecimal
    function hstr(slv: std_logic_vector) return string is
        variable hexlen: integer;
        variable longslv: std_logic_vector(67 downto 0) := (others => '0');
        variable hex: string(1 to 16);
        variable fourbit: std_logic_vector(3 downto 0);
    begin
        hexlen := (slv'left+1 - slv'right)/4;
        if (slv'left+1 - slv'right) mod 4 /= 0 then
            hexlen := hexlen + 1;
        end if;
        
        longslv(slv'left downto slv'right) := slv;
        for i in hexlen-1 downto 0 loop
            fourbit := longslv(i*4 + 3 downto i*4);
            case fourbit is
                when "0000" => hex(hexlen-i) := '0';
                when "0001" => hex(hexlen-i) := '1';
                when "0010" => hex(hexlen-i) := '2';
                when "0011" => hex(hexlen-i) := '3';
                when "0100" => hex(hexlen-i) := '4';
                when "0101" => hex(hexlen-i) := '5';
                when "0110" => hex(hexlen-i) := '6';
                when "0111" => hex(hexlen-i) := '7';
                when "1000" => hex(hexlen-i) := '8';
                when "1001" => hex(hexlen-i) := '9';
                when "1010" => hex(hexlen-i) := 'A';
                when "1011" => hex(hexlen-i) := 'B';
                when "1100" => hex(hexlen-i) := 'C';
                when "1101" => hex(hexlen-i) := 'D';
                when "1110" => hex(hexlen-i) := 'E';
                when "1111" => hex(hexlen-i) := 'F';
                when "ZZZZ" => hex(hexlen-i) := 'Z';
                when "UUUU" => hex(hexlen-i) := 'U';
                when "XXXX" => hex(hexlen-i) := 'X';
                when others => hex(hexlen-i) := '?';
            end case;
        end loop;
        return hex(1 to hexlen);
    end hstr;

begin

    -- Instância do DUT
    uut: entity work.ula2
        port map (
            clk       => clk,
            rst       => rst,
            A         => A,
            B         => B,
            SEL       => SEL,
            c_out     => c_out,
            over      => over,
            oper      => oper,
            display   => display,
            anode     => anode
        );

    -- Geração do clock
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
    end process;

    -- Processo principal de testes
    stimulus_process: process
        variable error_count : integer := 0;
    begin
        -- Inicialização
        wait for 100 ns;
        report "Iniciando testes da ULA";
        
        -- ========== TESTE 1: OPERAÇÃO SOMA ==========
        test_case <= 1;
        report "Teste 1: Soma básica (3 + 2)";
        
        -- Reset inicial
        rst <= '0';
        wait for 40 ns;
        rst <= '1';
        wait for 40 ns;
        
        -- Incrementar A (3x)
        for i in 1 to 3 loop
            A <= '1';
            wait for 40 ns;
            A <= '0';
            wait for 40 ns;
        end loop;
        
        -- Incrementar B (2x)
        for i in 1 to 2 loop
            B <= '1';
            wait for 40 ns;
            B <= '0';
            wait for 40 ns;
        end loop;
        
        -- Selecionar soma (00)
        SEL <= '1';
        wait for 40 ns;
        SEL <= '0';
        wait for 40 ns;
        
        -- Aguarda estabilização
        wait for 100 ns;
        
        -- Verificações
        if oper /= "00" then
            report "Operação incorreta. Obtido: " & hstr(oper) & " Esperado: 00" severity error;
            error_count := error_count + 1;
        end if;
        
        -- ========== TESTE 2: OVERFLOW NA SOMA ==========
        test_case <= 2;
        report "Teste 2: Overflow na soma (7 + 1)";
        
        -- Reset
        rst <= '0';
        wait for 40 ns;
        rst <= '1';
        wait for 40 ns;
        
        -- Incrementar A (7x)
        for i in 1 to 7 loop
            A <= '1';
            wait for 40 ns;
            A <= '0';
            wait for 40 ns;
        end loop;
        
        -- Incrementar B (1x)
        B <= '1';
        wait for 40 ns;
        B <= '0';
        wait for 40 ns;
        
        -- Selecionar soma (00)
        SEL <= '1';
        wait for 40 ns;
        SEL <= '0';
        wait for 40 ns;
        
        -- Aguarda estabilização
        wait for 100 ns;
        
        -- Verificações
        if over /= '1' then
            report "Falha em detectar overflow. Obtido: " & STD_LOGIC'image(over) & " Esperado: 1" severity error;
            error_count := error_count + 1;
        end if;
        
        -- ========== TESTE 3: OPERAÇÃO SUBTRAÇÃO ==========
        test_case <= 3;
        report "Teste 3: Subtração básica (5 - 2)";
        
        -- Reset
        rst <= '0';
        wait for 40 ns;
        rst <= '1';
        wait for 40 ns;
        
        -- Incrementar A (5x)
        for i in 1 to 5 loop
            A <= '1';
            wait for 40 ns;
            A <= '0';
            wait for 40 ns;
        end loop;
        
        -- Incrementar B (2x)
        for i in 1 to 2 loop
            B <= '1';
            wait for 40 ns;
            B <= '0';
            wait for 40 ns;
        end loop;
        
        -- Selecionar subtração (01 - 2 pressionamentos)
        for i in 1 to 2 loop
            SEL <= '1';
            wait for 40 ns;
            SEL <= '0';
            wait for 40 ns;
        end loop;
        
        -- Aguarda estabilização
        wait for 100 ns;
        
        -- ========== TESTE 4: OVERFLOW NA SUBTRAÇÃO ==========
        test_case <= 4;
        report "Teste 4: Overflow na subtração (7 - (-1))";
        
        -- Reset
        rst <= '0';
        wait for 40 ns;
        rst <= '1';
        wait for 40 ns;
        
        -- Incrementar A (7x) = 7 (0111)
        for i in 1 to 7 loop
            A <= '1';
            wait for 40 ns;
            A <= '0';
            wait for 40 ns;
        end loop;
        
        -- Incrementar B (15x) = -1 (1111) em complemento de 2
        for i in 1 to 15 loop
            B <= '1';
            wait for 40 ns;
            B <= '0';
            wait for 40 ns;
        end loop;
        
        -- Selecionar subtração (01)
        for i in 1 to 2 loop
            SEL <= '1';
            wait for 40 ns;
            SEL <= '0';
            wait for 40 ns;
        end loop;
        
        -- Aguarda estabilização
        wait for 100 ns;
        
        -- Verificações
        if over /= '1' then
            report "Falha em detectar overflow. Obtido: " & STD_LOGIC'image(over) & " Esperado: 1" severity error;
            error_count := error_count + 1;
        end if;
        
        -- ========== TESTE 5: OPERAÇÃO AND ==========
        test_case <= 5;
        report "Teste 5: Operação AND (12 AND 10)";
        
        -- Reset
        rst <= '0';
        wait for 40 ns;
        rst <= '1';
        wait for 40 ns;
        
        -- Incrementar A (12x)
        for i in 1 to 12 loop
            A <= '1';
            wait for 40 ns;
            A <= '0';
            wait for 40 ns;
        end loop;
        
        -- Incrementar B (10x)
        for i in 1 to 10 loop
            B <= '1';
            wait for 40 ns;
            B <= '0';
            wait for 40 ns;
        end loop;
        
        -- Selecionar AND (10 - 3 pressionamentos)
        for i in 1 to 3 loop
            SEL <= '1';
            wait for 40 ns;
            SEL <= '0';
            wait for 40 ns;
        end loop;
        
        -- Aguarda estabilização
        wait for 100 ns;
        
        -- Verificações
        if oper /= "10" then
            report "Operação incorreta. Obtido: " & hstr(oper) & " Esperado: 10" severity error;
            error_count := error_count + 1;
        end if;
        
        -- ========== TESTE 6: OPERAÇÃO OR ==========
        test_case <= 6;
        report "Teste 6: Operação OR (12 OR 10)";
        
        -- Reset
        rst <= '0';
        wait for 40 ns;
        rst <= '1';
        wait for 40 ns;
        
        -- Incrementar A (12x)
        for i in 1 to 12 loop
            A <= '1';
            wait for 40 ns;
            A <= '0';
            wait for 40 ns;
        end loop;
        
        -- Incrementar B (10x)
        for i in 1 to 10 loop
            B <= '1';
            wait for 40 ns;
            B <= '0';
            wait for 40 ns;
        end loop;
        
        -- Selecionar OR (11 - 4 pressionamentos)
        for i in 1 to 4 loop
            SEL <= '1';
            wait for 40 ns;
            SEL <= '0';
            wait for 40 ns;
        end loop;
        
        -- Aguarda estabilização
        wait for 100 ns;
        
        -- Verificações
        if oper /= "11" then
            report "Operação incorreta. Obtido: " & hstr(oper) & " Esperado: 11" severity error;
            error_count := error_count + 1;
        end if;
        
        -- ========== RESULTADO FINAL ==========
        if error_count = 0 then
            report "Todos os testes passaram com sucesso!" severity note;
        else
            report "Falhas encontradas: " & integer'image(error_count) & " erros" severity error;
        end if;
        
        wait;
    end process;

end sim;