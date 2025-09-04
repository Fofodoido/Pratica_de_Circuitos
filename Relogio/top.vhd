library ieee;
use ieee.std_logic_1164.all;

entity top is
    port (
        clk        : in std_logic;
        rst        : in std_logic;
        start_stop : in std_logic;
        seg        : out std_logic_vector(6 downto 0);
        an         : out std_logic_vector(2 downto 0)
    );
end entity;

architecture structural of top is
    signal clk_1hz : std_logic;
    signal min, sec_tens, sec_units : std_logic_vector(3 downto 0);
    
    component clock_divider
        port (clk : in std_logic; rst : in std_logic; clk_1hz : out std_logic);
    end component;
    
    component timer
        port (
            clk_1hz   : in std_logic;
            rst       : in std_logic;
            start_stop : in std_logic;
            min       : out std_logic_vector(3 downto 0);
            sec_tens  : out std_logic_vector(3 downto 0);
            sec_units : out std_logic_vector(3 downto 0)
        );
    end component;
    
    component display_mux
        port (
            clk      : in std_logic;
            min      : in std_logic_vector(3 downto 0);
            sec_tens : in std_logic_vector(3 downto 0);
            sec_units: in std_logic_vector(3 downto 0);
            seg      : out std_logic_vector(6 downto 0);
            an       : out std_logic_vector(2 downto 0)
        );
    end component;
begin
    u1: clock_divider port map(clk, rst, clk_1hz);
    u2: timer port map(clk_1hz, rst, start_stop, min, sec_tens, sec_units);
    u3: display_mux port map(clk, min, sec_tens, sec_units, seg, an);
end architecture;
