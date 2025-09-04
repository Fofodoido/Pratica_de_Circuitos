library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_project is
    Port (
        sel  : in  STD_LOGIC_VECTOR(1 downto 0);
        in0  : in  STD_LOGIC_VECTOR(3 downto 0);
        in1  : in  STD_LOGIC_VECTOR(3 downto 0);
        in2  : in  STD_LOGIC_VECTOR(3 downto 0);
        in3  : in  STD_LOGIC_VECTOR(3 downto 0);
        outy : out STD_LOGIC_VECTOR(3 downto 0)
    );
end mux_project;

architecture Behavioral of mux_project is
begin
    process(sel, in0, in1, in2, in3)
    begin
        case sel is
            when "00" => outy <= in0;
            when "01" => outy <= in1;
            when "10" => outy <= in2;
            when "11" => outy <= in3;
            when others => outy <= (others => '0');
        end case;
    end process;
end Behavioral;