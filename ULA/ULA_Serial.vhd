library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ULA_Serial is
    Port (
        CLK      : in  STD_LOGIC;                     -- Clock da placa (50 MHz)
        KEY0     : in  STD_LOGIC;                     -- RESET (ativo em baixo)
        KEY1     : in  STD_LOGIC;                     -- Entrada serial de A
        KEY2     : in  STD_LOGIC;                     -- Entrada serial de B
        KEY3     : in  STD_LOGIC;                     -- Entrada serial de SS
        LED0     : out STD_LOGIC;                     -- c_out
        LED1     : out STD_LOGIC;                     -- over
        LED2     : out STD_LOGIC;                     -- Indicador de entrada
        LED3     : out STD_LOGIC;                     -- Confirmação
        HEX0     : out STD_LOGIC_VECTOR(3 downto 0)   -- Saída de 4 bits
    );
end ULA_Serial;

architecture Behavioral of ULA_Serial is
    -- Registradores para armazenamento
    signal A_reg, B_reg : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal SS_reg       : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal bit_counter  : integer range 0 to 4 := 0;
    signal F_result     : STD_LOGIC_VECTOR(3 downto 0);
    
    -- Sinais para debounce e detecção de borda
    signal KEY1_sync, KEY2_sync, KEY3_sync : STD_LOGIC := '1';
    signal KEY1_prev, KEY2_prev, KEY3_prev : STD_LOGIC := '1';
    signal KEY1_pulse, KEY2_pulse, KEY3_pulse : STD_LOGIC := '0';
    
    -- Máquina de estados
    type state_type is (IDLE, INPUT_A, INPUT_B, INPUT_SS, COMPLETE);
    signal state : state_type := IDLE;
    
begin
    -- Sincronização e detecção de borda de descida
    process(CLK)
    begin
        if rising_edge(CLK) then
            -- Sincronização das entradas
            KEY1_sync <= KEY1;
            KEY2_sync <= KEY2;
            KEY3_sync <= KEY3;
            
            KEY1_prev <= KEY1_sync;
            KEY2_prev <= KEY2_sync;
            KEY3_prev <= KEY3_sync;
            
            -- Detecção de borda de descida
            KEY1_pulse <= '0';
            KEY2_pulse <= '0';
            KEY3_pulse <= '0';
            
            if KEY1_prev = '1' and KEY1_sync = '0' then
                KEY1_pulse <= '1';
            end if;
            
            if KEY2_prev = '1' and KEY2_sync = '0' then
                KEY2_pulse <= '1';
            end if;
            
            if KEY3_prev = '1' and KEY3_sync = '0' then
                KEY3_pulse <= '1';
            end if;
        end if;
    end process;

    -- Lógica principal de entrada serial
    process(CLK)
    begin
        if rising_edge(CLK) then
            if KEY0 = '0' then  -- Reset assíncrono
                A_reg <= "0000";
                B_reg <= "0000";
                SS_reg <= "00";
                bit_counter <= 0;
                LED2 <= '0';
                LED3 <= '0';
                state <= IDLE;
            else
                case state is
                    when IDLE =>
                        LED2 <= '0';
                        LED3 <= '0';
                        if KEY1_pulse = '1' then
                            state <= INPUT_A;
                            bit_counter <= 0;
                            LED2 <= '1';
                        end if;
                        
                    when INPUT_A =>
                        if KEY1_pulse = '1' then
                            A_reg <= '1' & A_reg(3 downto 1); -- Inserir 1
                            bit_counter <= bit_counter + 1;
                        elsif KEY1_sync = '1' and KEY1_prev = '0' then
                            A_reg <= '0' & A_reg(3 downto 1); -- Inserir 0
                            bit_counter <= bit_counter + 1;
                        end if;
                        
                        if bit_counter = 4 then
                            state <= INPUT_B;
                            bit_counter <= 0;
                        end if;
                        
                    when INPUT_B =>
                        if KEY2_pulse = '1' then
                            B_reg <= '1' & B_reg(3 downto 1);
                            bit_counter <= bit_counter + 1;
                        elsif KEY2_sync = '1' and KEY2_prev = '0' then
                            B_reg <= '0' & B_reg(3 downto 1);
                            bit_counter <= bit_counter + 1;
                        end if;
                        
                        if bit_counter = 4 then
                            state <= INPUT_SS;
                            bit_counter <= 0;
                        end if;
                        
                    when INPUT_SS =>
                        if KEY3_pulse = '1' then
                            SS_reg <= '1' & SS_reg(1);
                            bit_counter <= bit_counter + 1;
                        elsif KEY3_sync = '1' and KEY3_prev = '0' then
                            SS_reg <= '0' & SS_reg(1);
                            bit_counter <= bit_counter + 1;
                        end if;
                        
                        if bit_counter = 2 then
                            state <= COMPLETE;
                            LED3 <= '1';
                            LED2 <= '0';
                        end if;
                        
                    when COMPLETE =>
                        if KEY1_pulse = '1' or KEY2_pulse = '1' or KEY3_pulse = '1' then
                            state <= IDLE;
                            LED3 <= '0';
                        end if;
                end case;
            end if;
        end if;
    end process;

    -- Operações da ULA
    process(A_reg, B_reg, SS_reg)
        variable temp : signed(4 downto 0);
    begin
        case SS_reg is
            when "00" => -- Soma
                temp := signed('0' & A_reg) + signed('0' & B_reg);
                F_result <= std_logic_vector(temp(3 downto 0));
                LED0 <= temp(4);
                LED1 <= (A_reg(3) and B_reg(3) and not F_result(3)) or 
                       (not A_reg(3) and not B_reg(3) and F_result(3));
                        
            when "01" => -- Subtração
                temp := signed('0' & A_reg) - signed('0' & B_reg);
                F_result <= std_logic_vector(temp(3 downto 0));
                LED0 <= temp(4);
                LED1 <= (A_reg(3) and not B_reg(3) and not F_result(3)) or 
                       (not A_reg(3) and B_reg(3) and F_result(3));
                        
            when "10" => -- AND
                F_result <= A_reg and B_reg;
                LED0 <= '0';
                LED1 <= '0';
                        
            when "11" => -- OR
                F_result <= A_reg or B_reg;
                LED0 <= '0';
                LED1 <= '0';
                        
            when others =>
                F_result <= "0000";
                LED0 <= '0';
                LED1 <= '0';
        end case;
    end process;

    -- Saída HEX0
    HEX0 <= F_result;
end Behavioral;