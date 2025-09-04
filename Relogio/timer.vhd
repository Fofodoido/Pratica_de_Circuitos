library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity timer is
    port (
        clk_1hz   : in std_logic;
        rst       : in std_logic;
        start_stop : in std_logic; -- Botão start/stop (toggle)
        min        : out std_logic_vector(3 downto 0);
        sec_tens   : out std_logic_vector(3 downto 0);
        sec_units  : out std_logic_vector(3 downto 0)
    );
end entity;

architecture behavioral of timer is
    signal r_min, r_sec_tens, r_sec_units : unsigned(3 downto 0) := (others => '0');
    signal running : std_logic := '0';
    signal last_button_state : std_logic := '0';
begin
    process(clk_1hz, rst)
    begin
        if rst = '1' then
            r_min <= (others => '0');
            r_sec_tens <= (others => '0');
            r_sec_units <= (others => '0');
            running <= '0';
            last_button_state <= '0';
        elsif rising_edge(clk_1hz) then
            -- Lógica de toggle para start/stop
            if start_stop = '1' and last_button_state = '0' then
                running <= not running;
            end if;
            last_button_state <= start_stop;
            
            -- Contagem do tempo
            if running = '1' then
                if r_sec_units < 9 then
                    r_sec_units <= r_sec_units + 1;
                else
                    r_sec_units <= (others => '0');
                    if r_sec_tens < 5 then
                        r_sec_tens <= r_sec_tens + 1;
                    else
                        r_sec_tens <= (others => '0');
                        if r_min < 9 then
                            r_min <= r_min + 1;
                        else
                            r_min <= (others => '0'); -- Reinicia após 9:59
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;

    min <= std_logic_vector(r_min);
    sec_tens <= std_logic_vector(r_sec_tens);
    sec_units <= std_logic_vector(r_sec_units);
end architecture;