library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity display_mux is
    port (
        clk        : in std_logic;
        min        : in std_logic_vector(3 downto 0);
        sec_tens   : in std_logic_vector(3 downto 0);
        sec_units  : in std_logic_vector(3 downto 0);
        seg        : out std_logic_vector(6 downto 0);
        an         : out std_logic_vector(2 downto 0)
    );
end entity;

architecture behavioral of display_mux is
    signal mux_sel : unsigned(1 downto 0) := "00";
    signal digit : std_logic_vector(3 downto 0);
    
    component seven_seg_decoder
        port (
            bcd : in std_logic_vector(3 downto 0);
            seg : out std_logic_vector(6 downto 0)
        );
    end component;
begin
    -- Contador para multiplexação (200Hz)
    process(clk)
    begin
        if rising_edge(clk) then
            mux_sel <= mux_sel + 1;
        end if;
    end process;

    -- Lógica de seleção de display
    process(mux_sel, min, sec_tens, sec_units)
    begin
        case mux_sel is
            when "00" =>  -- Unidades de segundo
                digit <= sec_units;
                an <= "110"; -- Ativa display direito
            when "01" =>  -- Dezenas de segundo
                digit <= sec_tens;
                an <= "101"; -- Ativa display central
            when others => -- Minutos
                digit <= min;
                an <= "011"; -- Ativa display esquerdo
        end case;
    end process;

    decoder_inst: seven_seg_decoder port map (
        bcd => digit,
        seg => seg
    );
end architecture;