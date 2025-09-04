library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clock_divider is
    port (
        clk     : in std_logic;
        rst     : in std_logic;
        clk_1hz : out std_logic
    );
end entity;

architecture behavioral of clock_divider is
    constant MAX_COUNT : integer := 25000000; -- Para 50MHz -> 1Hz
    signal count : integer range 0 to MAX_COUNT := 0;
    signal clk_out : std_logic := '0';
begin
    process(clk, rst)
    begin
        if rst = '1' then
            count <= 0;
            clk_out <= '0';
        elsif rising_edge(clk) then
            if count = MAX_COUNT-1 then
                count <= 0;
                clk_out <= not clk_out;
            else
                count <= count + 1;
            end if;
        end if;
    end process;
    
    clk_1hz <= clk_out;
end architecture;