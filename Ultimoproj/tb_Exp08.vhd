library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_Exp08 is
end tb_Exp08;

architecture Behavioral of tb_Exp08 is
    component Exp08
 Port (
            CLK    : in  STD_LOGIC;
            RESET  : in  STD_LOGIC;
            A      : in  STD_LOGIC;
            B      : in  STD_LOGIC;
            SS     : in  STD_LOGIC;
            F      : out STD_LOGIC_VECTOR(3 downto 0);
            c_out  : out STD_LOGIC;
            over   : out STD_LOGIC;
            S1     : out STD_LOGIC;
            S0     : out STD_LOGIC
        );
    end component;

    signal CLK_tb    : STD_LOGIC := '0';
    signal RESET_tb  : STD_LOGIC := '1';
    signal A_tb      : STD_LOGIC := '1';
    signal B_tb      : STD_LOGIC := '1';
    signal SS_tb     : STD_LOGIC := '1';
    
    signal F_tb      : STD_LOGIC_VECTOR(3 downto 0);
    signal c_out_tb  : STD_LOGIC;
    signal over_tb   : STD_LOGIC;
    signal S1_tb     : STD_LOGIC;
    signal S0_tb     : STD_LOGIC;

    constant CLK_PERIOD : time := 10 ns;
    
    procedure pulse(signal s : out STD_LOGIC) is
    begin
        s <= '0'; wait for CLK_PERIOD*2;
        s <= '1'; wait for CLK_PERIOD*2;
    end procedure;

begin
    uut: Exp08 port map (
        CLK => CLK_tb,
        RESET => RESET_tb,
        A => A_tb,
        B => B_tb,
        SS => SS_tb,
        F => F_tb,
        c_out => c_out_tb,
        over => over_tb,
        S1 => S1_tb,
        S0 => S0_tb
    );

    CLK_process: process
    begin
        CLK_tb <= '0';
        wait for CLK_PERIOD/2;
        CLK_tb <= '1';
        wait for CLK_PERIOD/2;
    end process;

    stim_proc: process
    begin
        -- Inicialização
        wait for CLK_PERIOD*2;
        RESET_tb <= '0';  -- Libera o reset
        wait for CLK_PERIOD*2;
        
        -- Modo SOMA (00)
        -- Define A = 5 (0101)
        for i in 1 to 5 loop
            pulse(A_tb);
        end loop;
        
        -- Define B = 3 (0011)
        for i in 1 to 3 loop
            pulse(B_tb);
        end loop;
        
        wait for CLK_PERIOD*4;
        assert F_tb = "1000" report "5 + 3 deveria ser 8 (1000)" severity error;
        
        -- Teste overflow na soma
        for i in 1 to 8 loop  -- A = 13 (1101)
            pulse(A_tb);
        end loop;
        wait for CLK_PERIOD*2;
        assert over_tb = '1' report "Deveria ter overflow" severity error;
        
        -- Muda para SUBT (01)
        pulse(SS_tb);
        wait for CLK_PERIOD*4;
        assert S1_tb = '0' and S0_tb = '1' report "Deveria estar em modo SUBT" severity error;
        
        -- Teste subtração 8 - 3 = 5
        wait for CLK_PERIOD*4;
        assert F_tb = "0101" report "8 - 3 deveria ser 5 (0101)" severity error;
        
        -- Continuação dos testes...
        
        report "Simulação concluída com sucesso";
        wait;
    end process;
end Behavioral;