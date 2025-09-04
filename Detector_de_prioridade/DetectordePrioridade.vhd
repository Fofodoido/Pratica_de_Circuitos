LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY DetectordePrioridade IS
	PORT (
		key1 : IN STD_LOGIC; -- Entrada do botão KEY1
		key2 : IN STD_LOGIC; -- Entrada do botão KEY2
		key3 : IN STD_LOGIC; -- Entrada do botão KEY3
		key4 : IN STD_LOGIC; --Entrada do botao KEY4
		led0 : OUT STD_LOGIC; -- Saída do LED0 
		led1 : OUT STD_LOGIC; -- Saída do LED1
		led2 : OUT STD_LOGIC --Saida do LED2
	);
END DetectordePrioridade;

ARCHITECTURE behavior OF DetectordePrioridade IS
	SIGNAL paridade : STD_LOGIC; -- Sinal intermediário
BEGIN
	PROCESS (key1, key2, key3, key4)
	BEGIN
        IF (not key1 = '1') THEN           -- p0
            led0 <= '0';
            led1 <= '0';
            led2 <= '1';
        ELSIF (not key2 = '1') THEN        -- p1
            led0 <= '0';
            led1 <= '1';
            led2 <= '1';
        ELSIF (not key3 = '1') THEN        -- p2
            led0 <= '1';
            led1 <= '0';
            led2 <= '1';
        ELSIF (not key4 = '1') THEN        -- p3
            led1 <= '1';
            led0 <= '1';
            led2 <= '1';
        ELSE                           -- Nenhuma tecla pressionada
            led0 <= '1';  -- x1 = 1
            led1 <= '1';  -- x0 = 1
            led2 <= '0';  -- int = 0
        END IF;
	END PROCESS;
END behavior;