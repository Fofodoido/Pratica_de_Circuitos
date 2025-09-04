LIBRARY ieee;
 USE ieee.std_logic_1164.ALL;
 ENTITY tb_DetectordePrioridade IS
 END tb_DetectordePrioridade;
 ARCHITECTURE behavior OF tb_DetectordePrioridade IS-- Componentes a serem testados
 COMPONENT DetectordePrioridade
 PORT (
 key1 : IN STD_LOGIC;
 key2 : IN STD_LOGIC;
 key3 : IN STD_LOGIC;
 key4 : IN STD_LOGIC;
 led0 : OUT STD_LOGIC;
 led1 : OUT STD_LOGIC;
 led2 : OUT STD_LOGIC
 );
 END COMPONENT;-- Sinais de estímulo
 SIGNAL key1 : STD_LOGIC := '0';
 SIGNAL key2 : STD_LOGIC := '0';
 SIGNAL key3 : STD_LOGIC := '0';
 SIGNAL key4 : STD_LOGIC := '0';
 SIGNAL led0 : STD_LOGIC;
 SIGNAL led1 : STD_LOGIC;
 SIGNAL led2 : STD_LOGIC;
 BEGIN-- Instância do componente
 uut: DetectordePrioridade PORT MAP (
 key1 => key1,
 key2 => key2,
 key3 => key3,
 key4 => key4,
 led0 => led0,
 led1 => led1,
 led2 => led2
 );-- Processo de estímulo
stim_proc: PROCESS
BEGIN
    -- Teste para key1 (prioridade máxima)
    key1 <= '1'; key2 <= '0'; key3 <= '0'; key4 <= '0';
    WAIT FOR 10 ns;

    -- Teste para key2
    key1 <= '0'; key2 <= '1'; key3 <= '0'; key4 <= '0';
    WAIT FOR 10 ns;

    -- Teste para key3
    key1 <= '0'; key2 <= '0'; key3 <= '1'; key4 <= '0';
    WAIT FOR 10 ns;

    -- Teste para key4
    key1 <= '0'; key2 <= '0'; key3 <= '0'; key4 <= '1';
    WAIT FOR 10 ns;

    -- Nenhuma tecla pressionada
    key1 <= '0'; key2 <= '0'; key3 <= '0'; key4 <= '0';
    WAIT FOR 10 ns;

    WAIT;
 END PROCESS;
END behavior;