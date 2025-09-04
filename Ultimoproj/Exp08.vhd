library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Exp08 is
 Port (
        CLK    : in  STD_LOGIC;
        RESET  : in  STD_LOGIC;  -- KEY0 (ativo baixo)
        A      : in  STD_LOGIC;  -- KEY1 (ativo baixo)
        B      : in  STD_LOGIC;  -- KEY2 (ativo baixo)
        SS     : in  STD_LOGIC;  -- KEY3 (ativo baixo)
        F      : out STD_LOGIC_VECTOR(3 downto 0);  -- Saída direta para os 4 displays
        c_out  : out STD_LOGIC;  -- LED0
        over   : out STD_LOGIC;  -- LED1
        S1     : out STD_LOGIC;  -- LED2
        S0     : out STD_LOGIC   -- LED3
    );
end Exp08;

architecture Behavioral of Exp08 is
    signal reg_A, reg_B : UNSIGNED (3 downto 0) := "0000";
    signal op_mode      : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal arith_result : UNSIGNED(4 downto 0);
    signal logic_result : UNSIGNED(3 downto 0);
    
    -- Sinais de debounce
    signal db_A, db_B, db_SS, db_reset : STD_LOGIC := '0';
    signal prev_A, prev_B, prev_SS, prev_reset : STD_LOGIC := '0';
begin
    -- Circuitos de debounce para todos os botões
    process(CLK)
    begin
        if rising_edge(CLK) then
            -- Debounce para A (KEY1)
            prev_A <= A;
            if A = '0' and prev_A = '1' then  -- Botões ativos baixo
                db_A <= '1';
            else
                db_A <= '0';
            end if;
            
            -- Debounce para B (KEY2)
            prev_B <= B;
            if B = '0' and prev_B = '1' then
                db_B <= '1';
            else
                db_B <= '0';
            end if;
            
            -- Debounce para SS (KEY3)
            prev_SS <= SS;
            if SS = '0' and prev_SS = '1' then
                db_SS <= '1';
            else
                db_SS <= '0';
            end if;
            
            -- Debounce para RESET
            prev_reset <= RESET;
            if RESET = '0' and prev_reset = '1' then
                db_reset <= '1';
            else
                db_reset <= '0';
            end if;
        end if;
    end process;

    -- Controle principal
    process(CLK)
    begin
        if rising_edge(CLK) then
            if db_reset = '1' then
                reg_A <= "0000";
                reg_B <= "0000";
                op_mode <= "00";
            else
                -- Mudança de modo de operação
                if db_SS = '1' then
                    op_mode <= STD_LOGIC_VECTOR(unsigned(op_mode) + 1);
                end if;
                
                -- Incremento do registrador A (KEY1)
                if db_A = '1' then
                    reg_A <= reg_A + 1;
                end if;
                
                -- Incremento do registrador B (KEY2)
                if db_B = '1' then
                    reg_B <= reg_B + 1;
                end if;
            end if;
        end if;
    end process;

    -- Núcleo da ULA
    process(reg_A, reg_B, op_mode)
    begin
        -- Indicadores de modo
        S1 <= op_mode(1);
        S0 <= op_mode(0);
        
        case op_mode is
            when "00" =>  -- Soma
                arith_result <= ('0' & reg_A) + reg_B;
                F <= STD_LOGIC_VECTOR(arith_result(3 downto 0));
                c_out <= arith_result(4);
                over <= (reg_A(3) and reg_B(3) and not arith_result(3)) or 
                       (not reg_A(3) and not reg_B(3) and arith_result(3));
                
            when "01" =>  -- Subtração
                arith_result <= ('0' & reg_A) - reg_B;
                F <= STD_LOGIC_VECTOR(arith_result(3 downto 0));
                c_out <= arith_result(4);  -- Borrow
                over <= (reg_A(3) and not reg_B(3) and not arith_result(3)) or 
                       (not reg_A(3) and reg_B(3) and arith_result(3));
                
            when "10" =>  -- AND lógico
                logic_result <= reg_A and reg_B;
                F <= STD_LOGIC_VECTOR(logic_result);
                c_out <= '0';
                over <= '0';
                
            when "11" =>  -- OR lógico
                logic_result <= reg_A or reg_B;
                F <= STD_LOGIC_VECTOR(logic_result);
                c_out <= '0';
                over <= '0';
                
            when others =>
                F <= "0000";
                c_out <= '0';
                over <= '0';
        end case;
    end process;
end Behavioral;