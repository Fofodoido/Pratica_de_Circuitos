library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux_project is
end tb_mux_project;

architecture behavior of tb_mux_project is

    -- Componente a ser testado
    component mux_project
        Port (
            sel  : in  STD_LOGIC_VECTOR(1 downto 0);
            in0  : in  STD_LOGIC_VECTOR(3 downto 0);
            in1  : in  STD_LOGIC_VECTOR(3 downto 0);
            in2  : in  STD_LOGIC_VECTOR(3 downto 0);
            in3  : in  STD_LOGIC_VECTOR(3 downto 0);
            outy : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    -- Sinais de teste
    signal sel  : STD_LOGIC_VECTOR(1 downto 0);
    signal in0, in1, in2, in3 : STD_LOGIC_VECTOR(3 downto 0);
    signal outy : STD_LOGIC_VECTOR(3 downto 0);

begin
    -- Instancia o DUT (Device Under Test)
    uut: mux_project PORT MAP (
        sel => sel,
        in0 => in0,
        in1 => in1,
        in2 => in2,
        in3 => in3,
        outy => outy
    );

    -- Processo de estímulo
    stim_proc: process
    begin
        in0 <= "0001";
        in1 <= "0010";
        in2 <= "0100";
        in3 <= "1000";

        sel <= "00"; wait for 10 ns;
        sel <= "01"; wait for 10 ns;
        sel <= "10"; wait for 10 ns;
        sel <= "11"; wait for 10 ns;

        wait;
    end process;

end behavior;