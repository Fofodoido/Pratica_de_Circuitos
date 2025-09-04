library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ULA_Serial_TB is
end ULA_Serial_TB;

architecture Behavioral of ULA_Serial_TB is
    component ULA_Serial
        Port (
            CLK      : in  STD_LOGIC;
            KEY0     : in  STD_LOGIC;
            KEY1     : in  STD_LOGIC;
            KEY2     : in  STD_LOGIC;
            KEY3     : in  STD_LOGIC;
            LED0     : out STD_LOGIC;
            LED1     : out STD_LOGIC;
            LED2     : out STD_LOGIC;
            LED3     : out STD_LOGIC;
            HEX0     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    signal CLK      : STD_LOGIC := '0';
    signal KEY0     : STD_LOGIC := '1';
    signal KEY1     : STD_LOGIC := '1';
    signal KEY2     : STD_LOGIC := '1';
    signal KEY3     : STD_LOGIC := '1';
    signal LED0     : STD_LOGIC;
    signal LED1     : STD_LOGIC;
    signal LED2     : STD_LOGIC;
    signal LED3     : STD_LOGIC;
    signal HEX0     : STD_LOGIC_VECTOR(3 downto 0);

    constant CLK_period : time := 20 ns; -- 50 MHz

begin
    uut: ULA_Serial port map (
        CLK => CLK,
        KEY0 => KEY0,
        KEY1 => KEY1,
        KEY2 => KEY2,
        KEY3 => KEY3,
        LED0 => LED0,
        LED1 => LED1,
        LED2 => LED2,
        LED3 => LED3,
        HEX0 => HEX0
    );

    -- Clock process
    CLK_process : process
    begin
        CLK <= '0';
        wait for CLK_period/2;
        CLK <= '1';
        wait for CLK_period/2;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- Reset inicial
        KEY0 <= '0';
        wait for 100 ns;
        KEY0 <= '1';
        wait for 100 ns;

        -- Teste 1: Soma 5 + 3 (0101 + 0011)
        -- Entrada A = 0101
        KEY1 <= '0'; wait for 50 ns; -- bit 0 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '1'; wait for 50 ns; -- bit 1 (0)
        KEY1 <= '0'; wait for 50 ns;
        KEY1 <= '0'; wait for 50 ns; -- bit 2 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '1'; wait for 50 ns; -- bit 3 (0)
        KEY1 <= '0'; wait for 50 ns;

        -- Entrada B = 0011
        KEY2 <= '0'; wait for 50 ns; -- bit 0 (1)
        KEY2 <= '1'; wait for 50 ns;
        KEY2 <= '0'; wait for 50 ns; -- bit 1 (1)
        KEY2 <= '1'; wait for 50 ns;
        KEY2 <= '1'; wait for 50 ns; -- bit 2 (0)
        KEY2 <= '0'; wait for 50 ns;
        KEY2 <= '1'; wait for 50 ns; -- bit 3 (0)
        KEY2 <= '0'; wait for 50 ns;

        -- Seletor SS = 00 (Soma)
        KEY3 <= '1'; wait for 50 ns; -- bit 0 (0)
        KEY3 <= '0'; wait for 50 ns;
        KEY3 <= '1'; wait for 50 ns; -- bit 1 (0)
        KEY3 <= '0'; wait for 50 ns;

        wait for 200 ns;

        -- Teste 2: Subtração 7 - 2 (0111 - 0010)
        KEY0 <= '0'; wait for 100 ns; -- Reset
        KEY0 <= '1'; wait for 100 ns;

        -- Entrada A = 0111
        KEY1 <= '0'; wait for 50 ns; -- bit 0 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '0'; wait for 50 ns; -- bit 1 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '0'; wait for 50 ns; -- bit 2 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '1'; wait for 50 ns; -- bit 3 (0)
        KEY1 <= '0'; wait for 50 ns;

        -- Entrada B = 0010
        KEY2 <= '1'; wait for 50 ns; -- bit 0 (0)
        KEY2 <= '0'; wait for 50 ns;
        KEY2 <= '0'; wait for 50 ns; -- bit 1 (1)
        KEY2 <= '1'; wait for 50 ns;
        KEY2 <= '1'; wait for 50 ns; -- bit 2 (0)
        KEY2 <= '0'; wait for 50 ns;
        KEY2 <= '1'; wait for 50 ns; -- bit 3 (0)
        KEY2 <= '0'; wait for 50 ns;

        -- Seletor SS = 01 (Subtração)
        KEY3 <= '0'; wait for 50 ns; -- bit 0 (1)
        KEY3 <= '1'; wait for 50 ns;
        KEY3 <= '1'; wait for 50 ns; -- bit 1 (0)
        KEY3 <= '0'; wait for 50 ns;

        wait for 200 ns;

        -- Teste 3: AND 1100 & 1010
        KEY0 <= '0'; wait for 100 ns; -- Reset
        KEY0 <= '1'; wait for 100 ns;

        -- Entrada A = 1100
        KEY1 <= '1'; wait for 50 ns; -- bit 0 (0)
        KEY1 <= '0'; wait for 50 ns;
        KEY1 <= '1'; wait for 50 ns; -- bit 1 (0)
        KEY1 <= '0'; wait for 50 ns;
        KEY1 <= '0'; wait for 50 ns; -- bit 2 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '0'; wait for 50 ns; -- bit 3 (1)
        KEY1 <= '1'; wait for 50 ns;

        -- Entrada B = 1010
        KEY2 <= '1'; wait for 50 ns; -- bit 0 (0)
        KEY2 <= '0'; wait for 50 ns;
        KEY2 <= '0'; wait for 50 ns; -- bit 1 (1)
        KEY2 <= '1'; wait for 50 ns;
        KEY2 <= '1'; wait for 50 ns; -- bit 2 (0)
        KEY2 <= '0'; wait for 50 ns;
        KEY2 <= '0'; wait for 50 ns; -- bit 3 (1)
        KEY2 <= '1'; wait for 50 ns;

        -- Seletor SS = 10 (AND)
        KEY3 <= '1'; wait for 50 ns; -- bit 0 (0)
        KEY3 <= '0'; wait for 50 ns;
        KEY3 <= '1'; wait for 50 ns; -- bit 1 (1)
        KEY3 <= '0'; wait for 50 ns;

        wait for 200 ns;

        -- Teste 4: OR 0101 | 0011
        KEY0 <= '0'; wait for 100 ns; -- Reset
        KEY0 <= '1'; wait for 100 ns;

        -- Entrada A = 0101
        KEY1 <= '0'; wait for 50 ns; -- bit 0 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '1'; wait for 50 ns; -- bit 1 (0)
        KEY1 <= '0'; wait for 50 ns;
        KEY1 <= '0'; wait for 50 ns; -- bit 2 (1)
        KEY1 <= '1'; wait for 50 ns;
        KEY1 <= '1'; wait for 50 ns; -- bit 3 (0)
        KEY1 <= '0'; wait for 50 ns;

        -- Entrada B = 0011
        KEY2 <= '0'; wait for 50 ns; -- bit 0 (1)
        KEY2 <= '1'; wait for 50 ns;
        KEY2 <= '0'; wait for 50 ns; -- bit 1 (1)
        KEY2 <= '1'; wait for 50 ns;
        KEY2 <= '1'; wait for 50 ns; -- bit 2 (0)
        KEY2 <= '0'; wait for 50 ns;
        KEY2 <= '1'; wait for 50 ns; -- bit 3 (0)
        KEY2 <= '0'; wait for 50 ns;

        -- Seletor SS = 11 (OR)
        KEY3 <= '0'; wait for 50 ns; -- bit 0 (1)
        KEY3 <= '1'; wait for 50 ns;
        KEY3 <= '0'; wait for 50 ns; -- bit 1 (1)
        KEY3 <= '1'; wait for 50 ns;

        wait for 200 ns;
        wait;
    end process;
end Behavioral;