library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity ula2 is 
    port (
        -- Entradas
        clk       : in  STD_LOGIC;
        rst       : in  STD_LOGIC;
        A, B      : in  STD_LOGIC;
        SEL       : in  STD_LOGIC;
        -- Saídas
        c_out     : out STD_LOGIC;
        over      : out STD_LOGIC;
        oper      : out STD_LOGIC_VECTOR(1 downto 0);
        display   : out STD_LOGIC_VECTOR(6 downto 0);
        anode     : out STD_LOGIC_VECTOR(3 downto 0)
    );
end ula2;

architecture rtl of ula2 is
    -- Estados dos botões para detecção de borda
    signal A_reg, A_last    : STD_LOGIC := '0';
    signal B_reg, B_last    : STD_LOGIC := '0';
    signal SEL_reg, SEL_last: STD_LOGIC := '0';
    signal A_sync, B_sync, SEL_sync : STD_LOGIC := '0';

    -- Sinais para os valores de A e B (4 bits)
    signal a_value, b_value  : unsigned(3 downto 0) := (others => '0');
    signal operation         : unsigned(1 downto 0) := (others => '0');
    signal result            : signed(3 downto 0) := (others => '0');
    signal result_5bits      : signed(4 downto 0) := (others => '0');
    
    -- Sinais para o display
    signal anode_sel         : integer range 0 to 3 := 0;
    signal digit_value       : integer range 0 to 15 := 0;
    signal negative          : STD_LOGIC := '0';
    signal display_reg       : STD_LOGIC_VECTOR(6 downto 0) := (others => '0');
    
    -- Divisor de clock
    signal clk_div           : integer := 0;
    signal slow_clk          : STD_LOGIC := '0';
    
    -- Controle de debounce
    signal debounce_count    : integer := 0;
    constant DEBOUNCE_LIMIT  : integer := 50000;  -- Para clock de 50MHz = 1ms
    
    -- Atributos para evitar otimização
    attribute preserve : boolean;
    attribute preserve of A: signal is true;
    attribute preserve of B: signal is true;
    attribute preserve of SEL: signal is true;
begin

    -- Divisor de clock para multiplexação
    process (clk)
    begin
        if rising_edge(clk) then
            if clk_div = 25000 then
                clk_div <= 0;
                slow_clk <= not slow_clk;
            else
                clk_div <= clk_div + 1;
            end if;
        end if;
    end process;

    -- Sincronização dupla para evitar metastabilidade
    process (clk)
    begin
        if rising_edge(clk) then
            -- Primeiro estágio de sincronização
            A_sync <= A;
            B_sync <= B;
            SEL_sync <= SEL;
            
            -- Segundo estágio de sincronização
            A_reg <= A_sync;
            A_last <= A_reg;
            B_reg <= B_sync;
            B_last <= B_reg;
            SEL_reg <= SEL_sync;
            SEL_last <= SEL_reg;
        end if;
    end process;

    -- Processo principal
    process (clk)
        variable temp_result : signed(4 downto 0);
    begin
        if rising_edge(clk) then
            -- Reset
            if rst = '0' then
                a_value <= (others => '0');
                b_value <= (others => '0');
                operation <= (others => '0');
                result <= (others => '0');
                negative <= '0';
                c_out <= '0';
                over <= '0';
                debounce_count <= 0;
            else
                -- Debounce para botão A
                if A_last = '1' and A_reg = '0' and debounce_count = 0 then
                    if a_value = 15 then 
                        a_value <= (others => '0');
                    else 
                        a_value <= a_value + 1;
                    end if;
                    debounce_count <= DEBOUNCE_LIMIT;
                end if;
                
                -- Debounce para botão B
                if B_last = '1' and B_reg = '0' and debounce_count = 0 then
                    if b_value = 15 then 
                        b_value <= (others => '0');
                    else 
                        b_value <= b_value + 1;
                    end if;
                    debounce_count <= DEBOUNCE_LIMIT;
                end if;
                
                -- Debounce para botão SEL
                if SEL_last = '1' and SEL_reg = '0' and debounce_count = 0 then
                    if operation = 3 then 
                        operation <= (others => '0');
                    else 
                        operation <= operation + 1;
                    end if;
                    debounce_count <= DEBOUNCE_LIMIT;
                end if;
                
                -- Atualização do contador de debounce
                if debounce_count > 0 then
                    debounce_count <= debounce_count - 1;
                end if;

                -- Execução das operações
                case operation is
                    when "00" =>  -- Soma
                        temp_result := resize(signed(a_value), 5) + resize(signed(b_value), 5);
                        result <= temp_result(3 downto 0);
                        c_out <= temp_result(4);
                        
                        -- Detecção de overflow para soma
                        if (a_value(3) = b_value(3)) and (temp_result(3) /= a_value(3)) then
                            over <= '1';
                        else
                            over <= '0';
                        end if;
                        
                    when "01" =>  -- Subtração
                        temp_result := resize(signed(a_value), 5) - resize(signed(b_value), 5);
                        result <= temp_result(3 downto 0);
                        c_out <= temp_result(4);
                        
                        -- Detecção de overflow para subtração
                        if (a_value(3) /= b_value(3)) and (temp_result(3) /= a_value(3)) then
                            over <= '1';
                        else
                            over <= '0';
                        end if;
                        
                    when "10" =>  -- AND
                        result <= signed(a_value and b_value);
                        c_out <= '0';
                        over <= '0';
                        
                    when "11" =>  -- OR
                        result <= signed(a_value or b_value);
                        c_out <= '0';
                        over <= '0';
                        
                    when others =>
                        result <= (others => '0');
                        c_out <= '0';
                        over <= '0';
                end case;

                -- Sinal negativo para exibição
                negative <= result(3);
            end if;
        end if;
    end process;
    
    -- LEDs indicadores de operação
    oper <= std_logic_vector(operation);

    -- Controle de multiplexação dos displays
    process (slow_clk)
    begin
        if rising_edge(slow_clk) then
            if anode_sel = 3 then
                anode_sel <= 0;
            else
                anode_sel <= anode_sel + 1;
            end if;
        end if;
    end process;
    
    -- Seleção do display ativo
    anode <= "1110" when anode_sel = 0 else
             "1101" when anode_sel = 1 else
             "1011" when anode_sel = 2 else
             "0111";

    -- Seleção do valor a ser exibido
    process (anode_sel, a_value, b_value, negative, result)
        variable abs_value : integer range 0 to 15;
    begin
        case anode_sel is
            when 0 => 
                digit_value <= to_integer(a_value);
            when 1 => 
                digit_value <= to_integer(b_value);
            when 2 => 
                if negative = '1' then
                    digit_value <= 10;  -- '-'
                else
                    digit_value <= 11;  -- Espaço vazio
                end if;
            when 3 => 
                if negative = '1' then
                    abs_value := to_integer(unsigned(not result + 1));  -- Correção para complemento de 2
                else
                    abs_value := to_integer(unsigned(result));
                end if;
                digit_value <= abs_value;
        end case;
    end process;

    -- Decodificação para display de 7 segmentos (cátodo comum)
    process (digit_value)
    begin
        case digit_value is
            when 0  => display_reg <= "0000001"; -- '0'
            when 1  => display_reg <= "1001111"; -- '1'
            when 2  => display_reg <= "0010010"; -- '2'
            when 3  => display_reg <= "0000110"; -- '3'
            when 4  => display_reg <= "1001100"; -- '4'
            when 5  => display_reg <= "0100100"; -- '5'
            when 6  => display_reg <= "0100000"; -- '6'
            when 7  => display_reg <= "0001111"; -- '7'
            when 8  => display_reg <= "0000000"; -- '8'
            when 9  => display_reg <= "0000100"; -- '9'
            when 10 => display_reg <= "1111110"; -- '-' 
            when 11 => display_reg <= "1111111"; -- Espaço vazio
            when others => display_reg <= "0110000"; -- 'E' (erro)
        end case;
    end process;
    
    display <= display_reg;

end rtl;