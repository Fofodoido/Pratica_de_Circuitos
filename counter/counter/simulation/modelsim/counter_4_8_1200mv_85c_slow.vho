-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 32-bit"
-- VERSION "Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"

-- DATE "06/25/2025 09:38:55"

-- 
-- Device: Altera EP4CE6F17C8 Package FBGA256
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	counter_4_digt IS
    PORT (
	clock_i : IN std_logic;
	reset_i : IN std_logic;
	digit_o : OUT std_logic_vector(6 DOWNTO 0);
	anode_o : OUT std_logic_vector(3 DOWNTO 0)
	);
END counter_4_digt;

-- Design Ports Information
-- digit_o[0]	=>  Location: PIN_R14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- digit_o[1]	=>  Location: PIN_N16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- digit_o[2]	=>  Location: PIN_P16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- digit_o[3]	=>  Location: PIN_T15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- digit_o[4]	=>  Location: PIN_P15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- digit_o[5]	=>  Location: PIN_N12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- digit_o[6]	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode_o[0]	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode_o[1]	=>  Location: PIN_P9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode_o[2]	=>  Location: PIN_M10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode_o[3]	=>  Location: PIN_N11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clock_i	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset_i	=>  Location: PIN_N13,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF counter_4_digt IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clock_i : std_logic;
SIGNAL ww_reset_i : std_logic;
SIGNAL ww_digit_o : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_anode_o : std_logic_vector(3 DOWNTO 0);
SIGNAL \counter_1|clk_1s~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clock_i~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \four_digit_mux_1|period_display[4]~23_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[6]~27_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[8]~31_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[12]~39_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[14]~43_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[15]~45_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[5]~42_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[6]~44_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[17]~66_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[21]~74_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[22]~76_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[29]~90_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[5]~42_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[6]~44_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[21]~74_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[30]~93\ : std_logic;
SIGNAL \counter_1|unit_counter[31]~94_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[5]~43_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[6]~45_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[13]~59_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[19]~71_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[21]~75_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[22]~77_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[26]~85_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[29]~91_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[5]~43_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[6]~45_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[13]~59_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[21]~75_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[22]~77_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[29]~91_combout\ : std_logic;
SIGNAL \counter_1|Add0~0_combout\ : std_logic;
SIGNAL \counter_1|Add0~1\ : std_logic;
SIGNAL \counter_1|Add0~2_combout\ : std_logic;
SIGNAL \counter_1|Add0~3\ : std_logic;
SIGNAL \counter_1|Add0~4_combout\ : std_logic;
SIGNAL \counter_1|Add0~5\ : std_logic;
SIGNAL \counter_1|Add0~6_combout\ : std_logic;
SIGNAL \counter_1|Add0~7\ : std_logic;
SIGNAL \counter_1|Add0~8_combout\ : std_logic;
SIGNAL \counter_1|Add0~9\ : std_logic;
SIGNAL \counter_1|Add0~10_combout\ : std_logic;
SIGNAL \counter_1|Add0~11\ : std_logic;
SIGNAL \counter_1|Add0~12_combout\ : std_logic;
SIGNAL \counter_1|Add0~13\ : std_logic;
SIGNAL \counter_1|Add0~14_combout\ : std_logic;
SIGNAL \counter_1|Add0~15\ : std_logic;
SIGNAL \counter_1|Add0~16_combout\ : std_logic;
SIGNAL \counter_1|Add0~17\ : std_logic;
SIGNAL \counter_1|Add0~18_combout\ : std_logic;
SIGNAL \counter_1|Add0~19\ : std_logic;
SIGNAL \counter_1|Add0~20_combout\ : std_logic;
SIGNAL \counter_1|Add0~21\ : std_logic;
SIGNAL \counter_1|Add0~22_combout\ : std_logic;
SIGNAL \counter_1|Add0~23\ : std_logic;
SIGNAL \counter_1|Add0~24_combout\ : std_logic;
SIGNAL \counter_1|Add0~25\ : std_logic;
SIGNAL \counter_1|Add0~26_combout\ : std_logic;
SIGNAL \counter_1|Add0~27\ : std_logic;
SIGNAL \counter_1|Add0~28_combout\ : std_logic;
SIGNAL \counter_1|Add0~29\ : std_logic;
SIGNAL \counter_1|Add0~30_combout\ : std_logic;
SIGNAL \counter_1|Add0~31\ : std_logic;
SIGNAL \counter_1|Add0~32_combout\ : std_logic;
SIGNAL \counter_1|Add0~33\ : std_logic;
SIGNAL \counter_1|Add0~34_combout\ : std_logic;
SIGNAL \counter_1|Add0~35\ : std_logic;
SIGNAL \counter_1|Add0~36_combout\ : std_logic;
SIGNAL \counter_1|Add0~37\ : std_logic;
SIGNAL \counter_1|Add0~38_combout\ : std_logic;
SIGNAL \counter_1|Add0~39\ : std_logic;
SIGNAL \counter_1|Add0~40_combout\ : std_logic;
SIGNAL \counter_1|Add0~41\ : std_logic;
SIGNAL \counter_1|Add0~42_combout\ : std_logic;
SIGNAL \counter_1|Add0~43\ : std_logic;
SIGNAL \counter_1|Add0~44_combout\ : std_logic;
SIGNAL \counter_1|Add0~45\ : std_logic;
SIGNAL \counter_1|Add0~46_combout\ : std_logic;
SIGNAL \counter_1|Add0~47\ : std_logic;
SIGNAL \counter_1|Add0~48_combout\ : std_logic;
SIGNAL \counter_1|Add0~49\ : std_logic;
SIGNAL \counter_1|Add0~50_combout\ : std_logic;
SIGNAL \counter_1|Add0~51\ : std_logic;
SIGNAL \counter_1|Add0~52_combout\ : std_logic;
SIGNAL \counter_1|Add0~53\ : std_logic;
SIGNAL \counter_1|Add0~54_combout\ : std_logic;
SIGNAL \counter_1|Add0~55\ : std_logic;
SIGNAL \counter_1|Add0~56_combout\ : std_logic;
SIGNAL \counter_1|Add0~57\ : std_logic;
SIGNAL \counter_1|Add0~58_combout\ : std_logic;
SIGNAL \counter_1|Add0~59\ : std_logic;
SIGNAL \counter_1|Add0~60_combout\ : std_logic;
SIGNAL \counter_1|Add0~61\ : std_logic;
SIGNAL \counter_1|Add0~62_combout\ : std_logic;
SIGNAL \bcd_4|Mux5~0_combout\ : std_logic;
SIGNAL \bcd_4|Mux4~0_combout\ : std_logic;
SIGNAL \bcd_4|Mux1~0_combout\ : std_logic;
SIGNAL \bcd_4|Mux0~0_combout\ : std_logic;
SIGNAL \counter_1|clk_1s~q\ : std_logic;
SIGNAL \counter_1|LessThan1~1_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~5_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~6_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~7_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~1_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~1_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~5_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~6_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~7_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~1_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~6_combout\ : std_logic;
SIGNAL \counter_1|Equal0~0_combout\ : std_logic;
SIGNAL \counter_1|Equal0~1_combout\ : std_logic;
SIGNAL \counter_1|Equal0~2_combout\ : std_logic;
SIGNAL \counter_1|Equal0~3_combout\ : std_logic;
SIGNAL \counter_1|Equal0~4_combout\ : std_logic;
SIGNAL \counter_1|Equal0~5_combout\ : std_logic;
SIGNAL \counter_1|Equal0~6_combout\ : std_logic;
SIGNAL \counter_1|Equal0~7_combout\ : std_logic;
SIGNAL \counter_1|Equal0~8_combout\ : std_logic;
SIGNAL \counter_1|Equal0~9_combout\ : std_logic;
SIGNAL \counter_1|Equal0~10_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~0_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~1_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~2_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~3_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~4_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~5_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~6_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~7_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~8_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~9_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~10_combout\ : std_logic;
SIGNAL \counter_1|cnt_s~11_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[0]~51_combout\ : std_logic;
SIGNAL \clock_i~input_o\ : std_logic;
SIGNAL \counter_1|clk_1s~clkctrl_outclk\ : std_logic;
SIGNAL \clock_i~inputclkctrl_outclk\ : std_logic;
SIGNAL \counter_1|clk_1s~feeder_combout\ : std_logic;
SIGNAL \digit_o[0]~output_o\ : std_logic;
SIGNAL \digit_o[1]~output_o\ : std_logic;
SIGNAL \digit_o[2]~output_o\ : std_logic;
SIGNAL \digit_o[3]~output_o\ : std_logic;
SIGNAL \digit_o[4]~output_o\ : std_logic;
SIGNAL \digit_o[5]~output_o\ : std_logic;
SIGNAL \digit_o[6]~output_o\ : std_logic;
SIGNAL \anode_o[0]~output_o\ : std_logic;
SIGNAL \anode_o[1]~output_o\ : std_logic;
SIGNAL \anode_o[2]~output_o\ : std_logic;
SIGNAL \anode_o[3]~output_o\ : std_logic;
SIGNAL \counter_1|unit_counter[0]~32_combout\ : std_logic;
SIGNAL \reset_i~input_o\ : std_logic;
SIGNAL \counter_1|unit_counter[3]~39\ : std_logic;
SIGNAL \counter_1|unit_counter[4]~40_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[4]~41\ : std_logic;
SIGNAL \counter_1|unit_counter[5]~43\ : std_logic;
SIGNAL \counter_1|unit_counter[6]~45\ : std_logic;
SIGNAL \counter_1|unit_counter[7]~46_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[7]~47\ : std_logic;
SIGNAL \counter_1|unit_counter[8]~48_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[8]~49\ : std_logic;
SIGNAL \counter_1|unit_counter[9]~50_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[9]~51\ : std_logic;
SIGNAL \counter_1|unit_counter[10]~52_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[10]~53\ : std_logic;
SIGNAL \counter_1|unit_counter[11]~55\ : std_logic;
SIGNAL \counter_1|unit_counter[12]~56_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[12]~57\ : std_logic;
SIGNAL \counter_1|unit_counter[13]~59\ : std_logic;
SIGNAL \counter_1|unit_counter[14]~60_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[14]~61\ : std_logic;
SIGNAL \counter_1|unit_counter[15]~63\ : std_logic;
SIGNAL \counter_1|unit_counter[16]~64_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[16]~65\ : std_logic;
SIGNAL \counter_1|unit_counter[17]~66_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[17]~67\ : std_logic;
SIGNAL \counter_1|unit_counter[18]~68_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[18]~69\ : std_logic;
SIGNAL \counter_1|unit_counter[19]~71\ : std_logic;
SIGNAL \counter_1|unit_counter[20]~72_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[20]~73\ : std_logic;
SIGNAL \counter_1|unit_counter[21]~75\ : std_logic;
SIGNAL \counter_1|unit_counter[22]~77\ : std_logic;
SIGNAL \counter_1|unit_counter[23]~78_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[23]~79\ : std_logic;
SIGNAL \counter_1|unit_counter[24]~80_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[24]~81\ : std_logic;
SIGNAL \counter_1|unit_counter[25]~82_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[25]~83\ : std_logic;
SIGNAL \counter_1|unit_counter[26]~84_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[26]~85\ : std_logic;
SIGNAL \counter_1|unit_counter[27]~87\ : std_logic;
SIGNAL \counter_1|unit_counter[28]~88_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[28]~89\ : std_logic;
SIGNAL \counter_1|unit_counter[29]~91\ : std_logic;
SIGNAL \counter_1|unit_counter[30]~92_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[29]~90_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[27]~86_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~8_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~9_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[22]~76_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~6_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[19]~70_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~5_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~7_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[15]~62_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[13]~58_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~3_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~0_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[11]~54_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~2_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~4_combout\ : std_logic;
SIGNAL \counter_1|LessThan0~10_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[0]~33\ : std_logic;
SIGNAL \counter_1|unit_counter[1]~34_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[1]~35\ : std_logic;
SIGNAL \counter_1|unit_counter[2]~36_combout\ : std_logic;
SIGNAL \counter_1|unit_counter[2]~37\ : std_logic;
SIGNAL \counter_1|unit_counter[3]~38_combout\ : std_logic;
SIGNAL \bcd_1|Mux6~0_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[0]~32_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[1]~35\ : std_logic;
SIGNAL \counter_1|tens_counter[2]~36_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[2]~37\ : std_logic;
SIGNAL \counter_1|tens_counter[3]~38_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[3]~39\ : std_logic;
SIGNAL \counter_1|tens_counter[4]~40_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[4]~41\ : std_logic;
SIGNAL \counter_1|tens_counter[5]~43\ : std_logic;
SIGNAL \counter_1|tens_counter[6]~45\ : std_logic;
SIGNAL \counter_1|tens_counter[7]~46_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[7]~47\ : std_logic;
SIGNAL \counter_1|tens_counter[8]~48_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[8]~49\ : std_logic;
SIGNAL \counter_1|tens_counter[9]~50_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[9]~51\ : std_logic;
SIGNAL \counter_1|tens_counter[10]~52_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[10]~53\ : std_logic;
SIGNAL \counter_1|tens_counter[11]~55\ : std_logic;
SIGNAL \counter_1|tens_counter[12]~56_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[12]~57\ : std_logic;
SIGNAL \counter_1|tens_counter[13]~59\ : std_logic;
SIGNAL \counter_1|tens_counter[14]~60_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[14]~61\ : std_logic;
SIGNAL \counter_1|tens_counter[15]~63\ : std_logic;
SIGNAL \counter_1|tens_counter[16]~64_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[16]~65\ : std_logic;
SIGNAL \counter_1|tens_counter[17]~67\ : std_logic;
SIGNAL \counter_1|tens_counter[18]~68_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[18]~69\ : std_logic;
SIGNAL \counter_1|tens_counter[19]~70_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[19]~71\ : std_logic;
SIGNAL \counter_1|tens_counter[20]~72_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[20]~73\ : std_logic;
SIGNAL \counter_1|tens_counter[21]~75\ : std_logic;
SIGNAL \counter_1|tens_counter[22]~77\ : std_logic;
SIGNAL \counter_1|tens_counter[23]~78_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[23]~79\ : std_logic;
SIGNAL \counter_1|tens_counter[24]~80_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[24]~81\ : std_logic;
SIGNAL \counter_1|tens_counter[25]~82_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[25]~83\ : std_logic;
SIGNAL \counter_1|tens_counter[26]~84_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[26]~85\ : std_logic;
SIGNAL \counter_1|tens_counter[27]~87\ : std_logic;
SIGNAL \counter_1|tens_counter[28]~88_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[28]~89\ : std_logic;
SIGNAL \counter_1|tens_counter[29]~91\ : std_logic;
SIGNAL \counter_1|tens_counter[30]~92_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[30]~93\ : std_logic;
SIGNAL \counter_1|tens_counter[31]~94_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[13]~58_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[15]~62_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~3_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[11]~54_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~2_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~0_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~4_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[27]~86_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~8_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~9_combout\ : std_logic;
SIGNAL \counter_1|LessThan1~10_combout\ : std_logic;
SIGNAL \counter_1|tens_counter[0]~33\ : std_logic;
SIGNAL \counter_1|tens_counter[1]~34_combout\ : std_logic;
SIGNAL \bcd_2|Mux6~0_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[0]~32_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[3]~40\ : std_logic;
SIGNAL \counter_1|hundred_counter[4]~41_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[24]~34_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[4]~42\ : std_logic;
SIGNAL \counter_1|hundred_counter[5]~44\ : std_logic;
SIGNAL \counter_1|hundred_counter[6]~46\ : std_logic;
SIGNAL \counter_1|hundred_counter[7]~47_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[7]~48\ : std_logic;
SIGNAL \counter_1|hundred_counter[8]~49_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[8]~50\ : std_logic;
SIGNAL \counter_1|hundred_counter[9]~51_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[9]~52\ : std_logic;
SIGNAL \counter_1|hundred_counter[10]~53_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[10]~54\ : std_logic;
SIGNAL \counter_1|hundred_counter[11]~56\ : std_logic;
SIGNAL \counter_1|hundred_counter[12]~57_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[12]~58\ : std_logic;
SIGNAL \counter_1|hundred_counter[13]~60\ : std_logic;
SIGNAL \counter_1|hundred_counter[14]~61_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[14]~62\ : std_logic;
SIGNAL \counter_1|hundred_counter[15]~64\ : std_logic;
SIGNAL \counter_1|hundred_counter[16]~65_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[16]~66\ : std_logic;
SIGNAL \counter_1|hundred_counter[17]~67_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[17]~68\ : std_logic;
SIGNAL \counter_1|hundred_counter[18]~69_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[18]~70\ : std_logic;
SIGNAL \counter_1|hundred_counter[19]~72\ : std_logic;
SIGNAL \counter_1|hundred_counter[20]~73_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[20]~74\ : std_logic;
SIGNAL \counter_1|hundred_counter[21]~76\ : std_logic;
SIGNAL \counter_1|hundred_counter[22]~78\ : std_logic;
SIGNAL \counter_1|hundred_counter[23]~79_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[23]~80\ : std_logic;
SIGNAL \counter_1|hundred_counter[24]~81_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[24]~82\ : std_logic;
SIGNAL \counter_1|hundred_counter[25]~84\ : std_logic;
SIGNAL \counter_1|hundred_counter[26]~86\ : std_logic;
SIGNAL \counter_1|hundred_counter[27]~88\ : std_logic;
SIGNAL \counter_1|hundred_counter[28]~89_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[28]~90\ : std_logic;
SIGNAL \counter_1|hundred_counter[29]~92\ : std_logic;
SIGNAL \counter_1|hundred_counter[30]~93_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[30]~94\ : std_logic;
SIGNAL \counter_1|hundred_counter[31]~95_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~0_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[11]~55_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~2_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[15]~63_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~3_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~4_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[25]~83_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[27]~87_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~8_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~9_combout\ : std_logic;
SIGNAL \counter_1|LessThan2~10_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[0]~33\ : std_logic;
SIGNAL \counter_1|hundred_counter[1]~35_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[1]~36\ : std_logic;
SIGNAL \counter_1|hundred_counter[2]~37_combout\ : std_logic;
SIGNAL \counter_1|hundred_counter[2]~38\ : std_logic;
SIGNAL \counter_1|hundred_counter[3]~39_combout\ : std_logic;
SIGNAL \bcd_3|Mux6~0_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[0]~32_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[3]~40\ : std_logic;
SIGNAL \counter_1|thousand_counter[4]~41_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[3]~34_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[4]~42\ : std_logic;
SIGNAL \counter_1|thousand_counter[5]~44\ : std_logic;
SIGNAL \counter_1|thousand_counter[6]~46\ : std_logic;
SIGNAL \counter_1|thousand_counter[7]~47_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[7]~48\ : std_logic;
SIGNAL \counter_1|thousand_counter[8]~49_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[8]~50\ : std_logic;
SIGNAL \counter_1|thousand_counter[9]~51_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[9]~52\ : std_logic;
SIGNAL \counter_1|thousand_counter[10]~53_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[10]~54\ : std_logic;
SIGNAL \counter_1|thousand_counter[11]~56\ : std_logic;
SIGNAL \counter_1|thousand_counter[12]~57_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[12]~58\ : std_logic;
SIGNAL \counter_1|thousand_counter[13]~60\ : std_logic;
SIGNAL \counter_1|thousand_counter[14]~61_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[14]~62\ : std_logic;
SIGNAL \counter_1|thousand_counter[15]~64\ : std_logic;
SIGNAL \counter_1|thousand_counter[16]~65_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[16]~66\ : std_logic;
SIGNAL \counter_1|thousand_counter[17]~67_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[17]~68\ : std_logic;
SIGNAL \counter_1|thousand_counter[18]~69_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[18]~70\ : std_logic;
SIGNAL \counter_1|thousand_counter[19]~72\ : std_logic;
SIGNAL \counter_1|thousand_counter[20]~73_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[20]~74\ : std_logic;
SIGNAL \counter_1|thousand_counter[21]~76\ : std_logic;
SIGNAL \counter_1|thousand_counter[22]~78\ : std_logic;
SIGNAL \counter_1|thousand_counter[23]~79_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[23]~80\ : std_logic;
SIGNAL \counter_1|thousand_counter[24]~81_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[24]~82\ : std_logic;
SIGNAL \counter_1|thousand_counter[25]~83_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[25]~84\ : std_logic;
SIGNAL \counter_1|thousand_counter[26]~85_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[26]~86\ : std_logic;
SIGNAL \counter_1|thousand_counter[27]~88\ : std_logic;
SIGNAL \counter_1|thousand_counter[28]~89_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[28]~90\ : std_logic;
SIGNAL \counter_1|thousand_counter[29]~92\ : std_logic;
SIGNAL \counter_1|thousand_counter[30]~93_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[30]~94\ : std_logic;
SIGNAL \counter_1|thousand_counter[31]~95_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~0_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[15]~63_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~3_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[11]~55_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~2_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~4_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[27]~87_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~7_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~8_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[19]~71_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~5_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~9_combout\ : std_logic;
SIGNAL \counter_1|LessThan3~10_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[0]~33\ : std_logic;
SIGNAL \counter_1|thousand_counter[1]~35_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[1]~36\ : std_logic;
SIGNAL \counter_1|thousand_counter[2]~37_combout\ : std_logic;
SIGNAL \counter_1|thousand_counter[2]~38\ : std_logic;
SIGNAL \counter_1|thousand_counter[3]~39_combout\ : std_logic;
SIGNAL \bcd_4|Mux6~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[1]~17_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[1]~18\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[2]~19_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[2]~20\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[3]~21_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[3]~22\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[4]~24\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[5]~25_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[5]~26\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[6]~28\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[7]~29_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[7]~30\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[8]~32\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[9]~33_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[9]~34\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[10]~35_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[10]~36\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[11]~37_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[11]~38\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[12]~40\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[13]~41_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[13]~42\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[14]~44\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[15]~46\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[16]~47_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux10~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[16]~48\ : std_logic;
SIGNAL \four_digit_mux_1|period_display[17]~49_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux10~1_combout\ : std_logic;
SIGNAL \bcd_3|Mux5~0_combout\ : std_logic;
SIGNAL \bcd_2|Mux5~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux9~0_combout\ : std_logic;
SIGNAL \bcd_1|Mux5~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux9~1_combout\ : std_logic;
SIGNAL \bcd_3|Mux4~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux8~0_combout\ : std_logic;
SIGNAL \bcd_2|Mux4~0_combout\ : std_logic;
SIGNAL \bcd_1|Mux4~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux8~1_combout\ : std_logic;
SIGNAL \bcd_1|Mux3~0_combout\ : std_logic;
SIGNAL \bcd_3|Mux3~0_combout\ : std_logic;
SIGNAL \bcd_4|Mux3~0_combout\ : std_logic;
SIGNAL \bcd_2|Mux3~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux7~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux7~1_combout\ : std_logic;
SIGNAL \bcd_1|Mux2~0_combout\ : std_logic;
SIGNAL \bcd_2|Mux2~0_combout\ : std_logic;
SIGNAL \bcd_4|Mux2~0_combout\ : std_logic;
SIGNAL \bcd_3|Mux2~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux6~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux6~1_combout\ : std_logic;
SIGNAL \bcd_2|Mux1~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux5~0_combout\ : std_logic;
SIGNAL \bcd_3|Mux1~0_combout\ : std_logic;
SIGNAL \bcd_1|Mux1~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux5~1_combout\ : std_logic;
SIGNAL \bcd_1|Mux0~0_combout\ : std_logic;
SIGNAL \bcd_2|Mux0~0_combout\ : std_logic;
SIGNAL \bcd_3|Mux0~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux4~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux4~1_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux3~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux2~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux1~0_combout\ : std_logic;
SIGNAL \four_digit_mux_1|Mux0~0_combout\ : std_logic;
SIGNAL \bcd_2|seven_o\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \bcd_3|seven_o\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \bcd_4|seven_o\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \counter_1|unit_counter\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \counter_1|thousand_counter\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \counter_1|tens_counter\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \counter_1|hundred_counter\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \counter_1|cnt_s\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \bcd_1|seven_o\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \four_digit_mux_1|period_display\ : std_logic_vector(17 DOWNTO 0);

BEGIN

ww_clock_i <= clock_i;
ww_reset_i <= reset_i;
digit_o <= ww_digit_o;
anode_o <= ww_anode_o;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\counter_1|clk_1s~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \counter_1|clk_1s~q\);

\clock_i~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clock_i~input_o\);

-- Location: FF_X28_Y8_N13
\four_digit_mux_1|period_display[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[15]~45_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(15));

-- Location: FF_X28_Y8_N11
\four_digit_mux_1|period_display[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[14]~43_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(14));

-- Location: FF_X28_Y8_N7
\four_digit_mux_1|period_display[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[12]~39_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(12));

-- Location: FF_X28_Y9_N31
\four_digit_mux_1|period_display[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[8]~31_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(8));

-- Location: FF_X28_Y9_N27
\four_digit_mux_1|period_display[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[6]~27_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(6));

-- Location: FF_X28_Y9_N23
\four_digit_mux_1|period_display[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[4]~23_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(4));

-- Location: LCCOMB_X28_Y9_N22
\four_digit_mux_1|period_display[4]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[4]~23_combout\ = (\four_digit_mux_1|period_display\(4) & (!\four_digit_mux_1|period_display[3]~22\)) # (!\four_digit_mux_1|period_display\(4) & ((\four_digit_mux_1|period_display[3]~22\) # (GND)))
-- \four_digit_mux_1|period_display[4]~24\ = CARRY((!\four_digit_mux_1|period_display[3]~22\) # (!\four_digit_mux_1|period_display\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(4),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[3]~22\,
	combout => \four_digit_mux_1|period_display[4]~23_combout\,
	cout => \four_digit_mux_1|period_display[4]~24\);

-- Location: LCCOMB_X28_Y9_N26
\four_digit_mux_1|period_display[6]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[6]~27_combout\ = (\four_digit_mux_1|period_display\(6) & (!\four_digit_mux_1|period_display[5]~26\)) # (!\four_digit_mux_1|period_display\(6) & ((\four_digit_mux_1|period_display[5]~26\) # (GND)))
-- \four_digit_mux_1|period_display[6]~28\ = CARRY((!\four_digit_mux_1|period_display[5]~26\) # (!\four_digit_mux_1|period_display\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(6),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[5]~26\,
	combout => \four_digit_mux_1|period_display[6]~27_combout\,
	cout => \four_digit_mux_1|period_display[6]~28\);

-- Location: LCCOMB_X28_Y9_N30
\four_digit_mux_1|period_display[8]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[8]~31_combout\ = (\four_digit_mux_1|period_display\(8) & (!\four_digit_mux_1|period_display[7]~30\)) # (!\four_digit_mux_1|period_display\(8) & ((\four_digit_mux_1|period_display[7]~30\) # (GND)))
-- \four_digit_mux_1|period_display[8]~32\ = CARRY((!\four_digit_mux_1|period_display[7]~30\) # (!\four_digit_mux_1|period_display\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(8),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[7]~30\,
	combout => \four_digit_mux_1|period_display[8]~31_combout\,
	cout => \four_digit_mux_1|period_display[8]~32\);

-- Location: LCCOMB_X28_Y8_N6
\four_digit_mux_1|period_display[12]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[12]~39_combout\ = (\four_digit_mux_1|period_display\(12) & (!\four_digit_mux_1|period_display[11]~38\)) # (!\four_digit_mux_1|period_display\(12) & ((\four_digit_mux_1|period_display[11]~38\) # (GND)))
-- \four_digit_mux_1|period_display[12]~40\ = CARRY((!\four_digit_mux_1|period_display[11]~38\) # (!\four_digit_mux_1|period_display\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(12),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[11]~38\,
	combout => \four_digit_mux_1|period_display[12]~39_combout\,
	cout => \four_digit_mux_1|period_display[12]~40\);

-- Location: LCCOMB_X28_Y8_N10
\four_digit_mux_1|period_display[14]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[14]~43_combout\ = (\four_digit_mux_1|period_display\(14) & (!\four_digit_mux_1|period_display[13]~42\)) # (!\four_digit_mux_1|period_display\(14) & ((\four_digit_mux_1|period_display[13]~42\) # (GND)))
-- \four_digit_mux_1|period_display[14]~44\ = CARRY((!\four_digit_mux_1|period_display[13]~42\) # (!\four_digit_mux_1|period_display\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(14),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[13]~42\,
	combout => \four_digit_mux_1|period_display[14]~43_combout\,
	cout => \four_digit_mux_1|period_display[14]~44\);

-- Location: LCCOMB_X28_Y8_N12
\four_digit_mux_1|period_display[15]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[15]~45_combout\ = (\four_digit_mux_1|period_display\(15) & (\four_digit_mux_1|period_display[14]~44\ $ (GND))) # (!\four_digit_mux_1|period_display\(15) & (!\four_digit_mux_1|period_display[14]~44\ & VCC))
-- \four_digit_mux_1|period_display[15]~46\ = CARRY((\four_digit_mux_1|period_display\(15) & !\four_digit_mux_1|period_display[14]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(15),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[14]~44\,
	combout => \four_digit_mux_1|period_display[15]~45_combout\,
	cout => \four_digit_mux_1|period_display[15]~46\);

-- Location: FF_X24_Y9_N11
\counter_1|tens_counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[5]~42_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(5));

-- Location: FF_X24_Y9_N13
\counter_1|tens_counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[6]~44_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(6));

-- Location: FF_X23_Y8_N27
\counter_1|tens_counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|tens_counter[17]~66_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	sload => VCC,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(17));

-- Location: FF_X24_Y8_N11
\counter_1|tens_counter[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[21]~74_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(21));

-- Location: FF_X24_Y8_N13
\counter_1|tens_counter[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[22]~76_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(22));

-- Location: FF_X24_Y8_N27
\counter_1|tens_counter[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[29]~90_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(29));

-- Location: FF_X22_Y9_N31
\counter_1|unit_counter[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[31]~94_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(31));

-- Location: FF_X22_Y10_N11
\counter_1|unit_counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[5]~42_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(5));

-- Location: FF_X22_Y10_N13
\counter_1|unit_counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[6]~44_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(6));

-- Location: FF_X22_Y9_N11
\counter_1|unit_counter[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[21]~74_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(21));

-- Location: FF_X23_Y13_N11
\counter_1|hundred_counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[5]~43_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(5));

-- Location: FF_X23_Y13_N13
\counter_1|hundred_counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[6]~45_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(6));

-- Location: FF_X23_Y13_N27
\counter_1|hundred_counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[13]~59_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(13));

-- Location: FF_X23_Y12_N7
\counter_1|hundred_counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[19]~71_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(19));

-- Location: FF_X23_Y12_N11
\counter_1|hundred_counter[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[21]~75_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(21));

-- Location: FF_X22_Y11_N9
\counter_1|hundred_counter[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|hundred_counter[22]~77_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	sload => VCC,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(22));

-- Location: FF_X24_Y12_N31
\counter_1|hundred_counter[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|hundred_counter[26]~85_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	sload => VCC,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(26));

-- Location: FF_X23_Y12_N27
\counter_1|hundred_counter[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[29]~91_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(29));

-- Location: FF_X25_Y11_N11
\counter_1|thousand_counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[5]~43_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(5));

-- Location: FF_X25_Y11_N13
\counter_1|thousand_counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[6]~45_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(6));

-- Location: FF_X25_Y11_N27
\counter_1|thousand_counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[13]~59_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(13));

-- Location: FF_X25_Y10_N11
\counter_1|thousand_counter[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[21]~75_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(21));

-- Location: FF_X25_Y10_N13
\counter_1|thousand_counter[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[22]~77_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(22));

-- Location: FF_X25_Y10_N27
\counter_1|thousand_counter[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[29]~91_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(29));

-- Location: LCCOMB_X24_Y9_N10
\counter_1|tens_counter[5]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[5]~42_combout\ = (\counter_1|tens_counter\(5) & (!\counter_1|tens_counter[4]~41\)) # (!\counter_1|tens_counter\(5) & ((\counter_1|tens_counter[4]~41\) # (GND)))
-- \counter_1|tens_counter[5]~43\ = CARRY((!\counter_1|tens_counter[4]~41\) # (!\counter_1|tens_counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(5),
	datad => VCC,
	cin => \counter_1|tens_counter[4]~41\,
	combout => \counter_1|tens_counter[5]~42_combout\,
	cout => \counter_1|tens_counter[5]~43\);

-- Location: LCCOMB_X24_Y9_N12
\counter_1|tens_counter[6]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[6]~44_combout\ = (\counter_1|tens_counter\(6) & (\counter_1|tens_counter[5]~43\ $ (GND))) # (!\counter_1|tens_counter\(6) & (!\counter_1|tens_counter[5]~43\ & VCC))
-- \counter_1|tens_counter[6]~45\ = CARRY((\counter_1|tens_counter\(6) & !\counter_1|tens_counter[5]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(6),
	datad => VCC,
	cin => \counter_1|tens_counter[5]~43\,
	combout => \counter_1|tens_counter[6]~44_combout\,
	cout => \counter_1|tens_counter[6]~45\);

-- Location: LCCOMB_X24_Y8_N2
\counter_1|tens_counter[17]~66\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[17]~66_combout\ = (\counter_1|tens_counter\(17) & (!\counter_1|tens_counter[16]~65\)) # (!\counter_1|tens_counter\(17) & ((\counter_1|tens_counter[16]~65\) # (GND)))
-- \counter_1|tens_counter[17]~67\ = CARRY((!\counter_1|tens_counter[16]~65\) # (!\counter_1|tens_counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(17),
	datad => VCC,
	cin => \counter_1|tens_counter[16]~65\,
	combout => \counter_1|tens_counter[17]~66_combout\,
	cout => \counter_1|tens_counter[17]~67\);

-- Location: LCCOMB_X24_Y8_N10
\counter_1|tens_counter[21]~74\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[21]~74_combout\ = (\counter_1|tens_counter\(21) & (!\counter_1|tens_counter[20]~73\)) # (!\counter_1|tens_counter\(21) & ((\counter_1|tens_counter[20]~73\) # (GND)))
-- \counter_1|tens_counter[21]~75\ = CARRY((!\counter_1|tens_counter[20]~73\) # (!\counter_1|tens_counter\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(21),
	datad => VCC,
	cin => \counter_1|tens_counter[20]~73\,
	combout => \counter_1|tens_counter[21]~74_combout\,
	cout => \counter_1|tens_counter[21]~75\);

-- Location: LCCOMB_X24_Y8_N12
\counter_1|tens_counter[22]~76\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[22]~76_combout\ = (\counter_1|tens_counter\(22) & (\counter_1|tens_counter[21]~75\ $ (GND))) # (!\counter_1|tens_counter\(22) & (!\counter_1|tens_counter[21]~75\ & VCC))
-- \counter_1|tens_counter[22]~77\ = CARRY((\counter_1|tens_counter\(22) & !\counter_1|tens_counter[21]~75\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(22),
	datad => VCC,
	cin => \counter_1|tens_counter[21]~75\,
	combout => \counter_1|tens_counter[22]~76_combout\,
	cout => \counter_1|tens_counter[22]~77\);

-- Location: LCCOMB_X24_Y8_N26
\counter_1|tens_counter[29]~90\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[29]~90_combout\ = (\counter_1|tens_counter\(29) & (!\counter_1|tens_counter[28]~89\)) # (!\counter_1|tens_counter\(29) & ((\counter_1|tens_counter[28]~89\) # (GND)))
-- \counter_1|tens_counter[29]~91\ = CARRY((!\counter_1|tens_counter[28]~89\) # (!\counter_1|tens_counter\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(29),
	datad => VCC,
	cin => \counter_1|tens_counter[28]~89\,
	combout => \counter_1|tens_counter[29]~90_combout\,
	cout => \counter_1|tens_counter[29]~91\);

-- Location: LCCOMB_X22_Y10_N10
\counter_1|unit_counter[5]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[5]~42_combout\ = (\counter_1|unit_counter\(5) & (!\counter_1|unit_counter[4]~41\)) # (!\counter_1|unit_counter\(5) & ((\counter_1|unit_counter[4]~41\) # (GND)))
-- \counter_1|unit_counter[5]~43\ = CARRY((!\counter_1|unit_counter[4]~41\) # (!\counter_1|unit_counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(5),
	datad => VCC,
	cin => \counter_1|unit_counter[4]~41\,
	combout => \counter_1|unit_counter[5]~42_combout\,
	cout => \counter_1|unit_counter[5]~43\);

-- Location: LCCOMB_X22_Y10_N12
\counter_1|unit_counter[6]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[6]~44_combout\ = (\counter_1|unit_counter\(6) & (\counter_1|unit_counter[5]~43\ $ (GND))) # (!\counter_1|unit_counter\(6) & (!\counter_1|unit_counter[5]~43\ & VCC))
-- \counter_1|unit_counter[6]~45\ = CARRY((\counter_1|unit_counter\(6) & !\counter_1|unit_counter[5]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(6),
	datad => VCC,
	cin => \counter_1|unit_counter[5]~43\,
	combout => \counter_1|unit_counter[6]~44_combout\,
	cout => \counter_1|unit_counter[6]~45\);

-- Location: LCCOMB_X22_Y9_N10
\counter_1|unit_counter[21]~74\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[21]~74_combout\ = (\counter_1|unit_counter\(21) & (!\counter_1|unit_counter[20]~73\)) # (!\counter_1|unit_counter\(21) & ((\counter_1|unit_counter[20]~73\) # (GND)))
-- \counter_1|unit_counter[21]~75\ = CARRY((!\counter_1|unit_counter[20]~73\) # (!\counter_1|unit_counter\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(21),
	datad => VCC,
	cin => \counter_1|unit_counter[20]~73\,
	combout => \counter_1|unit_counter[21]~74_combout\,
	cout => \counter_1|unit_counter[21]~75\);

-- Location: LCCOMB_X22_Y9_N28
\counter_1|unit_counter[30]~92\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[30]~92_combout\ = (\counter_1|unit_counter\(30) & (\counter_1|unit_counter[29]~91\ $ (GND))) # (!\counter_1|unit_counter\(30) & (!\counter_1|unit_counter[29]~91\ & VCC))
-- \counter_1|unit_counter[30]~93\ = CARRY((\counter_1|unit_counter\(30) & !\counter_1|unit_counter[29]~91\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(30),
	datad => VCC,
	cin => \counter_1|unit_counter[29]~91\,
	combout => \counter_1|unit_counter[30]~92_combout\,
	cout => \counter_1|unit_counter[30]~93\);

-- Location: LCCOMB_X22_Y9_N30
\counter_1|unit_counter[31]~94\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[31]~94_combout\ = \counter_1|unit_counter\(31) $ (\counter_1|unit_counter[30]~93\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(31),
	cin => \counter_1|unit_counter[30]~93\,
	combout => \counter_1|unit_counter[31]~94_combout\);

-- Location: LCCOMB_X23_Y13_N10
\counter_1|hundred_counter[5]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[5]~43_combout\ = (\counter_1|hundred_counter\(5) & (!\counter_1|hundred_counter[4]~42\)) # (!\counter_1|hundred_counter\(5) & ((\counter_1|hundred_counter[4]~42\) # (GND)))
-- \counter_1|hundred_counter[5]~44\ = CARRY((!\counter_1|hundred_counter[4]~42\) # (!\counter_1|hundred_counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(5),
	datad => VCC,
	cin => \counter_1|hundred_counter[4]~42\,
	combout => \counter_1|hundred_counter[5]~43_combout\,
	cout => \counter_1|hundred_counter[5]~44\);

-- Location: LCCOMB_X23_Y13_N12
\counter_1|hundred_counter[6]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[6]~45_combout\ = (\counter_1|hundred_counter\(6) & (\counter_1|hundred_counter[5]~44\ $ (GND))) # (!\counter_1|hundred_counter\(6) & (!\counter_1|hundred_counter[5]~44\ & VCC))
-- \counter_1|hundred_counter[6]~46\ = CARRY((\counter_1|hundred_counter\(6) & !\counter_1|hundred_counter[5]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(6),
	datad => VCC,
	cin => \counter_1|hundred_counter[5]~44\,
	combout => \counter_1|hundred_counter[6]~45_combout\,
	cout => \counter_1|hundred_counter[6]~46\);

-- Location: LCCOMB_X23_Y13_N26
\counter_1|hundred_counter[13]~59\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[13]~59_combout\ = (\counter_1|hundred_counter\(13) & (!\counter_1|hundred_counter[12]~58\)) # (!\counter_1|hundred_counter\(13) & ((\counter_1|hundred_counter[12]~58\) # (GND)))
-- \counter_1|hundred_counter[13]~60\ = CARRY((!\counter_1|hundred_counter[12]~58\) # (!\counter_1|hundred_counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(13),
	datad => VCC,
	cin => \counter_1|hundred_counter[12]~58\,
	combout => \counter_1|hundred_counter[13]~59_combout\,
	cout => \counter_1|hundred_counter[13]~60\);

-- Location: LCCOMB_X23_Y12_N6
\counter_1|hundred_counter[19]~71\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[19]~71_combout\ = (\counter_1|hundred_counter\(19) & (!\counter_1|hundred_counter[18]~70\)) # (!\counter_1|hundred_counter\(19) & ((\counter_1|hundred_counter[18]~70\) # (GND)))
-- \counter_1|hundred_counter[19]~72\ = CARRY((!\counter_1|hundred_counter[18]~70\) # (!\counter_1|hundred_counter\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(19),
	datad => VCC,
	cin => \counter_1|hundred_counter[18]~70\,
	combout => \counter_1|hundred_counter[19]~71_combout\,
	cout => \counter_1|hundred_counter[19]~72\);

-- Location: LCCOMB_X23_Y12_N10
\counter_1|hundred_counter[21]~75\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[21]~75_combout\ = (\counter_1|hundred_counter\(21) & (!\counter_1|hundred_counter[20]~74\)) # (!\counter_1|hundred_counter\(21) & ((\counter_1|hundred_counter[20]~74\) # (GND)))
-- \counter_1|hundred_counter[21]~76\ = CARRY((!\counter_1|hundred_counter[20]~74\) # (!\counter_1|hundred_counter\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(21),
	datad => VCC,
	cin => \counter_1|hundred_counter[20]~74\,
	combout => \counter_1|hundred_counter[21]~75_combout\,
	cout => \counter_1|hundred_counter[21]~76\);

-- Location: LCCOMB_X23_Y12_N12
\counter_1|hundred_counter[22]~77\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[22]~77_combout\ = (\counter_1|hundred_counter\(22) & (\counter_1|hundred_counter[21]~76\ $ (GND))) # (!\counter_1|hundred_counter\(22) & (!\counter_1|hundred_counter[21]~76\ & VCC))
-- \counter_1|hundred_counter[22]~78\ = CARRY((\counter_1|hundred_counter\(22) & !\counter_1|hundred_counter[21]~76\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(22),
	datad => VCC,
	cin => \counter_1|hundred_counter[21]~76\,
	combout => \counter_1|hundred_counter[22]~77_combout\,
	cout => \counter_1|hundred_counter[22]~78\);

-- Location: LCCOMB_X23_Y12_N20
\counter_1|hundred_counter[26]~85\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[26]~85_combout\ = (\counter_1|hundred_counter\(26) & (\counter_1|hundred_counter[25]~84\ $ (GND))) # (!\counter_1|hundred_counter\(26) & (!\counter_1|hundred_counter[25]~84\ & VCC))
-- \counter_1|hundred_counter[26]~86\ = CARRY((\counter_1|hundred_counter\(26) & !\counter_1|hundred_counter[25]~84\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(26),
	datad => VCC,
	cin => \counter_1|hundred_counter[25]~84\,
	combout => \counter_1|hundred_counter[26]~85_combout\,
	cout => \counter_1|hundred_counter[26]~86\);

-- Location: LCCOMB_X23_Y12_N26
\counter_1|hundred_counter[29]~91\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[29]~91_combout\ = (\counter_1|hundred_counter\(29) & (!\counter_1|hundred_counter[28]~90\)) # (!\counter_1|hundred_counter\(29) & ((\counter_1|hundred_counter[28]~90\) # (GND)))
-- \counter_1|hundred_counter[29]~92\ = CARRY((!\counter_1|hundred_counter[28]~90\) # (!\counter_1|hundred_counter\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(29),
	datad => VCC,
	cin => \counter_1|hundred_counter[28]~90\,
	combout => \counter_1|hundred_counter[29]~91_combout\,
	cout => \counter_1|hundred_counter[29]~92\);

-- Location: LCCOMB_X25_Y11_N10
\counter_1|thousand_counter[5]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[5]~43_combout\ = (\counter_1|thousand_counter\(5) & (!\counter_1|thousand_counter[4]~42\)) # (!\counter_1|thousand_counter\(5) & ((\counter_1|thousand_counter[4]~42\) # (GND)))
-- \counter_1|thousand_counter[5]~44\ = CARRY((!\counter_1|thousand_counter[4]~42\) # (!\counter_1|thousand_counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(5),
	datad => VCC,
	cin => \counter_1|thousand_counter[4]~42\,
	combout => \counter_1|thousand_counter[5]~43_combout\,
	cout => \counter_1|thousand_counter[5]~44\);

-- Location: LCCOMB_X25_Y11_N12
\counter_1|thousand_counter[6]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[6]~45_combout\ = (\counter_1|thousand_counter\(6) & (\counter_1|thousand_counter[5]~44\ $ (GND))) # (!\counter_1|thousand_counter\(6) & (!\counter_1|thousand_counter[5]~44\ & VCC))
-- \counter_1|thousand_counter[6]~46\ = CARRY((\counter_1|thousand_counter\(6) & !\counter_1|thousand_counter[5]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(6),
	datad => VCC,
	cin => \counter_1|thousand_counter[5]~44\,
	combout => \counter_1|thousand_counter[6]~45_combout\,
	cout => \counter_1|thousand_counter[6]~46\);

-- Location: LCCOMB_X25_Y11_N26
\counter_1|thousand_counter[13]~59\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[13]~59_combout\ = (\counter_1|thousand_counter\(13) & (!\counter_1|thousand_counter[12]~58\)) # (!\counter_1|thousand_counter\(13) & ((\counter_1|thousand_counter[12]~58\) # (GND)))
-- \counter_1|thousand_counter[13]~60\ = CARRY((!\counter_1|thousand_counter[12]~58\) # (!\counter_1|thousand_counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(13),
	datad => VCC,
	cin => \counter_1|thousand_counter[12]~58\,
	combout => \counter_1|thousand_counter[13]~59_combout\,
	cout => \counter_1|thousand_counter[13]~60\);

-- Location: LCCOMB_X25_Y10_N10
\counter_1|thousand_counter[21]~75\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[21]~75_combout\ = (\counter_1|thousand_counter\(21) & (!\counter_1|thousand_counter[20]~74\)) # (!\counter_1|thousand_counter\(21) & ((\counter_1|thousand_counter[20]~74\) # (GND)))
-- \counter_1|thousand_counter[21]~76\ = CARRY((!\counter_1|thousand_counter[20]~74\) # (!\counter_1|thousand_counter\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(21),
	datad => VCC,
	cin => \counter_1|thousand_counter[20]~74\,
	combout => \counter_1|thousand_counter[21]~75_combout\,
	cout => \counter_1|thousand_counter[21]~76\);

-- Location: LCCOMB_X25_Y10_N12
\counter_1|thousand_counter[22]~77\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[22]~77_combout\ = (\counter_1|thousand_counter\(22) & (\counter_1|thousand_counter[21]~76\ $ (GND))) # (!\counter_1|thousand_counter\(22) & (!\counter_1|thousand_counter[21]~76\ & VCC))
-- \counter_1|thousand_counter[22]~78\ = CARRY((\counter_1|thousand_counter\(22) & !\counter_1|thousand_counter[21]~76\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(22),
	datad => VCC,
	cin => \counter_1|thousand_counter[21]~76\,
	combout => \counter_1|thousand_counter[22]~77_combout\,
	cout => \counter_1|thousand_counter[22]~78\);

-- Location: LCCOMB_X25_Y10_N26
\counter_1|thousand_counter[29]~91\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[29]~91_combout\ = (\counter_1|thousand_counter\(29) & (!\counter_1|thousand_counter[28]~90\)) # (!\counter_1|thousand_counter\(29) & ((\counter_1|thousand_counter[28]~90\) # (GND)))
-- \counter_1|thousand_counter[29]~92\ = CARRY((!\counter_1|thousand_counter[28]~90\) # (!\counter_1|thousand_counter\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(29),
	datad => VCC,
	cin => \counter_1|thousand_counter[28]~90\,
	combout => \counter_1|thousand_counter[29]~91_combout\,
	cout => \counter_1|thousand_counter[29]~92\);

-- Location: LCCOMB_X21_Y15_N0
\counter_1|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~0_combout\ = \counter_1|cnt_s\(0) $ (VCC)
-- \counter_1|Add0~1\ = CARRY(\counter_1|cnt_s\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(0),
	datad => VCC,
	combout => \counter_1|Add0~0_combout\,
	cout => \counter_1|Add0~1\);

-- Location: LCCOMB_X21_Y15_N2
\counter_1|Add0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~2_combout\ = (\counter_1|cnt_s\(1) & (!\counter_1|Add0~1\)) # (!\counter_1|cnt_s\(1) & ((\counter_1|Add0~1\) # (GND)))
-- \counter_1|Add0~3\ = CARRY((!\counter_1|Add0~1\) # (!\counter_1|cnt_s\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(1),
	datad => VCC,
	cin => \counter_1|Add0~1\,
	combout => \counter_1|Add0~2_combout\,
	cout => \counter_1|Add0~3\);

-- Location: LCCOMB_X21_Y15_N4
\counter_1|Add0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~4_combout\ = (\counter_1|cnt_s\(2) & (\counter_1|Add0~3\ $ (GND))) # (!\counter_1|cnt_s\(2) & (!\counter_1|Add0~3\ & VCC))
-- \counter_1|Add0~5\ = CARRY((\counter_1|cnt_s\(2) & !\counter_1|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(2),
	datad => VCC,
	cin => \counter_1|Add0~3\,
	combout => \counter_1|Add0~4_combout\,
	cout => \counter_1|Add0~5\);

-- Location: LCCOMB_X21_Y15_N6
\counter_1|Add0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~6_combout\ = (\counter_1|cnt_s\(3) & (!\counter_1|Add0~5\)) # (!\counter_1|cnt_s\(3) & ((\counter_1|Add0~5\) # (GND)))
-- \counter_1|Add0~7\ = CARRY((!\counter_1|Add0~5\) # (!\counter_1|cnt_s\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(3),
	datad => VCC,
	cin => \counter_1|Add0~5\,
	combout => \counter_1|Add0~6_combout\,
	cout => \counter_1|Add0~7\);

-- Location: LCCOMB_X21_Y15_N8
\counter_1|Add0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~8_combout\ = (\counter_1|cnt_s\(4) & (\counter_1|Add0~7\ $ (GND))) # (!\counter_1|cnt_s\(4) & (!\counter_1|Add0~7\ & VCC))
-- \counter_1|Add0~9\ = CARRY((\counter_1|cnt_s\(4) & !\counter_1|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(4),
	datad => VCC,
	cin => \counter_1|Add0~7\,
	combout => \counter_1|Add0~8_combout\,
	cout => \counter_1|Add0~9\);

-- Location: LCCOMB_X21_Y15_N10
\counter_1|Add0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~10_combout\ = (\counter_1|cnt_s\(5) & (!\counter_1|Add0~9\)) # (!\counter_1|cnt_s\(5) & ((\counter_1|Add0~9\) # (GND)))
-- \counter_1|Add0~11\ = CARRY((!\counter_1|Add0~9\) # (!\counter_1|cnt_s\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(5),
	datad => VCC,
	cin => \counter_1|Add0~9\,
	combout => \counter_1|Add0~10_combout\,
	cout => \counter_1|Add0~11\);

-- Location: LCCOMB_X21_Y15_N12
\counter_1|Add0~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~12_combout\ = (\counter_1|cnt_s\(6) & (\counter_1|Add0~11\ $ (GND))) # (!\counter_1|cnt_s\(6) & (!\counter_1|Add0~11\ & VCC))
-- \counter_1|Add0~13\ = CARRY((\counter_1|cnt_s\(6) & !\counter_1|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(6),
	datad => VCC,
	cin => \counter_1|Add0~11\,
	combout => \counter_1|Add0~12_combout\,
	cout => \counter_1|Add0~13\);

-- Location: LCCOMB_X21_Y15_N14
\counter_1|Add0~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~14_combout\ = (\counter_1|cnt_s\(7) & (!\counter_1|Add0~13\)) # (!\counter_1|cnt_s\(7) & ((\counter_1|Add0~13\) # (GND)))
-- \counter_1|Add0~15\ = CARRY((!\counter_1|Add0~13\) # (!\counter_1|cnt_s\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(7),
	datad => VCC,
	cin => \counter_1|Add0~13\,
	combout => \counter_1|Add0~14_combout\,
	cout => \counter_1|Add0~15\);

-- Location: LCCOMB_X21_Y15_N16
\counter_1|Add0~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~16_combout\ = (\counter_1|cnt_s\(8) & (\counter_1|Add0~15\ $ (GND))) # (!\counter_1|cnt_s\(8) & (!\counter_1|Add0~15\ & VCC))
-- \counter_1|Add0~17\ = CARRY((\counter_1|cnt_s\(8) & !\counter_1|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(8),
	datad => VCC,
	cin => \counter_1|Add0~15\,
	combout => \counter_1|Add0~16_combout\,
	cout => \counter_1|Add0~17\);

-- Location: LCCOMB_X21_Y15_N18
\counter_1|Add0~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~18_combout\ = (\counter_1|cnt_s\(9) & (!\counter_1|Add0~17\)) # (!\counter_1|cnt_s\(9) & ((\counter_1|Add0~17\) # (GND)))
-- \counter_1|Add0~19\ = CARRY((!\counter_1|Add0~17\) # (!\counter_1|cnt_s\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(9),
	datad => VCC,
	cin => \counter_1|Add0~17\,
	combout => \counter_1|Add0~18_combout\,
	cout => \counter_1|Add0~19\);

-- Location: LCCOMB_X21_Y15_N20
\counter_1|Add0~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~20_combout\ = (\counter_1|cnt_s\(10) & (\counter_1|Add0~19\ $ (GND))) # (!\counter_1|cnt_s\(10) & (!\counter_1|Add0~19\ & VCC))
-- \counter_1|Add0~21\ = CARRY((\counter_1|cnt_s\(10) & !\counter_1|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(10),
	datad => VCC,
	cin => \counter_1|Add0~19\,
	combout => \counter_1|Add0~20_combout\,
	cout => \counter_1|Add0~21\);

-- Location: LCCOMB_X21_Y15_N22
\counter_1|Add0~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~22_combout\ = (\counter_1|cnt_s\(11) & (!\counter_1|Add0~21\)) # (!\counter_1|cnt_s\(11) & ((\counter_1|Add0~21\) # (GND)))
-- \counter_1|Add0~23\ = CARRY((!\counter_1|Add0~21\) # (!\counter_1|cnt_s\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(11),
	datad => VCC,
	cin => \counter_1|Add0~21\,
	combout => \counter_1|Add0~22_combout\,
	cout => \counter_1|Add0~23\);

-- Location: LCCOMB_X21_Y15_N24
\counter_1|Add0~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~24_combout\ = (\counter_1|cnt_s\(12) & (\counter_1|Add0~23\ $ (GND))) # (!\counter_1|cnt_s\(12) & (!\counter_1|Add0~23\ & VCC))
-- \counter_1|Add0~25\ = CARRY((\counter_1|cnt_s\(12) & !\counter_1|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(12),
	datad => VCC,
	cin => \counter_1|Add0~23\,
	combout => \counter_1|Add0~24_combout\,
	cout => \counter_1|Add0~25\);

-- Location: LCCOMB_X21_Y15_N26
\counter_1|Add0~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~26_combout\ = (\counter_1|cnt_s\(13) & (!\counter_1|Add0~25\)) # (!\counter_1|cnt_s\(13) & ((\counter_1|Add0~25\) # (GND)))
-- \counter_1|Add0~27\ = CARRY((!\counter_1|Add0~25\) # (!\counter_1|cnt_s\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(13),
	datad => VCC,
	cin => \counter_1|Add0~25\,
	combout => \counter_1|Add0~26_combout\,
	cout => \counter_1|Add0~27\);

-- Location: LCCOMB_X21_Y15_N28
\counter_1|Add0~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~28_combout\ = (\counter_1|cnt_s\(14) & (\counter_1|Add0~27\ $ (GND))) # (!\counter_1|cnt_s\(14) & (!\counter_1|Add0~27\ & VCC))
-- \counter_1|Add0~29\ = CARRY((\counter_1|cnt_s\(14) & !\counter_1|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(14),
	datad => VCC,
	cin => \counter_1|Add0~27\,
	combout => \counter_1|Add0~28_combout\,
	cout => \counter_1|Add0~29\);

-- Location: LCCOMB_X21_Y15_N30
\counter_1|Add0~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~30_combout\ = (\counter_1|cnt_s\(15) & (!\counter_1|Add0~29\)) # (!\counter_1|cnt_s\(15) & ((\counter_1|Add0~29\) # (GND)))
-- \counter_1|Add0~31\ = CARRY((!\counter_1|Add0~29\) # (!\counter_1|cnt_s\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(15),
	datad => VCC,
	cin => \counter_1|Add0~29\,
	combout => \counter_1|Add0~30_combout\,
	cout => \counter_1|Add0~31\);

-- Location: LCCOMB_X21_Y14_N0
\counter_1|Add0~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~32_combout\ = (\counter_1|cnt_s\(16) & (\counter_1|Add0~31\ $ (GND))) # (!\counter_1|cnt_s\(16) & (!\counter_1|Add0~31\ & VCC))
-- \counter_1|Add0~33\ = CARRY((\counter_1|cnt_s\(16) & !\counter_1|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(16),
	datad => VCC,
	cin => \counter_1|Add0~31\,
	combout => \counter_1|Add0~32_combout\,
	cout => \counter_1|Add0~33\);

-- Location: LCCOMB_X21_Y14_N2
\counter_1|Add0~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~34_combout\ = (\counter_1|cnt_s\(17) & (!\counter_1|Add0~33\)) # (!\counter_1|cnt_s\(17) & ((\counter_1|Add0~33\) # (GND)))
-- \counter_1|Add0~35\ = CARRY((!\counter_1|Add0~33\) # (!\counter_1|cnt_s\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(17),
	datad => VCC,
	cin => \counter_1|Add0~33\,
	combout => \counter_1|Add0~34_combout\,
	cout => \counter_1|Add0~35\);

-- Location: LCCOMB_X21_Y14_N4
\counter_1|Add0~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~36_combout\ = (\counter_1|cnt_s\(18) & (\counter_1|Add0~35\ $ (GND))) # (!\counter_1|cnt_s\(18) & (!\counter_1|Add0~35\ & VCC))
-- \counter_1|Add0~37\ = CARRY((\counter_1|cnt_s\(18) & !\counter_1|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(18),
	datad => VCC,
	cin => \counter_1|Add0~35\,
	combout => \counter_1|Add0~36_combout\,
	cout => \counter_1|Add0~37\);

-- Location: LCCOMB_X21_Y14_N6
\counter_1|Add0~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~38_combout\ = (\counter_1|cnt_s\(19) & (!\counter_1|Add0~37\)) # (!\counter_1|cnt_s\(19) & ((\counter_1|Add0~37\) # (GND)))
-- \counter_1|Add0~39\ = CARRY((!\counter_1|Add0~37\) # (!\counter_1|cnt_s\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(19),
	datad => VCC,
	cin => \counter_1|Add0~37\,
	combout => \counter_1|Add0~38_combout\,
	cout => \counter_1|Add0~39\);

-- Location: LCCOMB_X21_Y14_N8
\counter_1|Add0~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~40_combout\ = (\counter_1|cnt_s\(20) & (\counter_1|Add0~39\ $ (GND))) # (!\counter_1|cnt_s\(20) & (!\counter_1|Add0~39\ & VCC))
-- \counter_1|Add0~41\ = CARRY((\counter_1|cnt_s\(20) & !\counter_1|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(20),
	datad => VCC,
	cin => \counter_1|Add0~39\,
	combout => \counter_1|Add0~40_combout\,
	cout => \counter_1|Add0~41\);

-- Location: LCCOMB_X21_Y14_N10
\counter_1|Add0~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~42_combout\ = (\counter_1|cnt_s\(21) & (!\counter_1|Add0~41\)) # (!\counter_1|cnt_s\(21) & ((\counter_1|Add0~41\) # (GND)))
-- \counter_1|Add0~43\ = CARRY((!\counter_1|Add0~41\) # (!\counter_1|cnt_s\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(21),
	datad => VCC,
	cin => \counter_1|Add0~41\,
	combout => \counter_1|Add0~42_combout\,
	cout => \counter_1|Add0~43\);

-- Location: LCCOMB_X21_Y14_N12
\counter_1|Add0~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~44_combout\ = (\counter_1|cnt_s\(22) & (\counter_1|Add0~43\ $ (GND))) # (!\counter_1|cnt_s\(22) & (!\counter_1|Add0~43\ & VCC))
-- \counter_1|Add0~45\ = CARRY((\counter_1|cnt_s\(22) & !\counter_1|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(22),
	datad => VCC,
	cin => \counter_1|Add0~43\,
	combout => \counter_1|Add0~44_combout\,
	cout => \counter_1|Add0~45\);

-- Location: LCCOMB_X21_Y14_N14
\counter_1|Add0~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~46_combout\ = (\counter_1|cnt_s\(23) & (!\counter_1|Add0~45\)) # (!\counter_1|cnt_s\(23) & ((\counter_1|Add0~45\) # (GND)))
-- \counter_1|Add0~47\ = CARRY((!\counter_1|Add0~45\) # (!\counter_1|cnt_s\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(23),
	datad => VCC,
	cin => \counter_1|Add0~45\,
	combout => \counter_1|Add0~46_combout\,
	cout => \counter_1|Add0~47\);

-- Location: LCCOMB_X21_Y14_N16
\counter_1|Add0~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~48_combout\ = (\counter_1|cnt_s\(24) & (\counter_1|Add0~47\ $ (GND))) # (!\counter_1|cnt_s\(24) & (!\counter_1|Add0~47\ & VCC))
-- \counter_1|Add0~49\ = CARRY((\counter_1|cnt_s\(24) & !\counter_1|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(24),
	datad => VCC,
	cin => \counter_1|Add0~47\,
	combout => \counter_1|Add0~48_combout\,
	cout => \counter_1|Add0~49\);

-- Location: LCCOMB_X21_Y14_N18
\counter_1|Add0~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~50_combout\ = (\counter_1|cnt_s\(25) & (!\counter_1|Add0~49\)) # (!\counter_1|cnt_s\(25) & ((\counter_1|Add0~49\) # (GND)))
-- \counter_1|Add0~51\ = CARRY((!\counter_1|Add0~49\) # (!\counter_1|cnt_s\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(25),
	datad => VCC,
	cin => \counter_1|Add0~49\,
	combout => \counter_1|Add0~50_combout\,
	cout => \counter_1|Add0~51\);

-- Location: LCCOMB_X21_Y14_N20
\counter_1|Add0~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~52_combout\ = (\counter_1|cnt_s\(26) & (\counter_1|Add0~51\ $ (GND))) # (!\counter_1|cnt_s\(26) & (!\counter_1|Add0~51\ & VCC))
-- \counter_1|Add0~53\ = CARRY((\counter_1|cnt_s\(26) & !\counter_1|Add0~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(26),
	datad => VCC,
	cin => \counter_1|Add0~51\,
	combout => \counter_1|Add0~52_combout\,
	cout => \counter_1|Add0~53\);

-- Location: LCCOMB_X21_Y14_N22
\counter_1|Add0~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~54_combout\ = (\counter_1|cnt_s\(27) & (!\counter_1|Add0~53\)) # (!\counter_1|cnt_s\(27) & ((\counter_1|Add0~53\) # (GND)))
-- \counter_1|Add0~55\ = CARRY((!\counter_1|Add0~53\) # (!\counter_1|cnt_s\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(27),
	datad => VCC,
	cin => \counter_1|Add0~53\,
	combout => \counter_1|Add0~54_combout\,
	cout => \counter_1|Add0~55\);

-- Location: LCCOMB_X21_Y14_N24
\counter_1|Add0~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~56_combout\ = (\counter_1|cnt_s\(28) & (\counter_1|Add0~55\ $ (GND))) # (!\counter_1|cnt_s\(28) & (!\counter_1|Add0~55\ & VCC))
-- \counter_1|Add0~57\ = CARRY((\counter_1|cnt_s\(28) & !\counter_1|Add0~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(28),
	datad => VCC,
	cin => \counter_1|Add0~55\,
	combout => \counter_1|Add0~56_combout\,
	cout => \counter_1|Add0~57\);

-- Location: LCCOMB_X21_Y14_N26
\counter_1|Add0~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~58_combout\ = (\counter_1|cnt_s\(29) & (!\counter_1|Add0~57\)) # (!\counter_1|cnt_s\(29) & ((\counter_1|Add0~57\) # (GND)))
-- \counter_1|Add0~59\ = CARRY((!\counter_1|Add0~57\) # (!\counter_1|cnt_s\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(29),
	datad => VCC,
	cin => \counter_1|Add0~57\,
	combout => \counter_1|Add0~58_combout\,
	cout => \counter_1|Add0~59\);

-- Location: LCCOMB_X21_Y14_N28
\counter_1|Add0~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~60_combout\ = (\counter_1|cnt_s\(30) & (\counter_1|Add0~59\ $ (GND))) # (!\counter_1|cnt_s\(30) & (!\counter_1|Add0~59\ & VCC))
-- \counter_1|Add0~61\ = CARRY((\counter_1|cnt_s\(30) & !\counter_1|Add0~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|cnt_s\(30),
	datad => VCC,
	cin => \counter_1|Add0~59\,
	combout => \counter_1|Add0~60_combout\,
	cout => \counter_1|Add0~61\);

-- Location: LCCOMB_X21_Y14_N30
\counter_1|Add0~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Add0~62_combout\ = \counter_1|cnt_s\(31) $ (\counter_1|Add0~61\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(31),
	cin => \counter_1|Add0~61\,
	combout => \counter_1|Add0~62_combout\);

-- Location: FF_X26_Y11_N3
\bcd_4|seven_o[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_4|Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_4|seven_o\(1));

-- Location: FF_X26_Y11_N1
\bcd_4|seven_o[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_4|Mux4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_4|seven_o\(2));

-- Location: FF_X26_Y11_N11
\bcd_4|seven_o[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_4|Mux1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_4|seven_o\(5));

-- Location: FF_X26_Y11_N29
\bcd_4|seven_o[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_4|Mux0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_4|seven_o\(6));

-- Location: FF_X28_Y9_N13
\four_digit_mux_1|period_display[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[0]~51_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(0));

-- Location: LCCOMB_X26_Y11_N2
\bcd_4|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_4|Mux5~0_combout\ = (\counter_1|thousand_counter\(0) & (\counter_1|thousand_counter\(3) $ (((\counter_1|thousand_counter\(1)) # (!\counter_1|thousand_counter\(2)))))) # (!\counter_1|thousand_counter\(0) & (((!\counter_1|thousand_counter\(2) & 
-- \counter_1|thousand_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(0),
	datab => \counter_1|thousand_counter\(3),
	datac => \counter_1|thousand_counter\(2),
	datad => \counter_1|thousand_counter\(1),
	combout => \bcd_4|Mux5~0_combout\);

-- Location: LCCOMB_X26_Y11_N0
\bcd_4|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_4|Mux4~0_combout\ = (\counter_1|thousand_counter\(1) & (\counter_1|thousand_counter\(0) & (!\counter_1|thousand_counter\(3)))) # (!\counter_1|thousand_counter\(1) & ((\counter_1|thousand_counter\(2) & ((!\counter_1|thousand_counter\(3)))) # 
-- (!\counter_1|thousand_counter\(2) & (\counter_1|thousand_counter\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(0),
	datab => \counter_1|thousand_counter\(3),
	datac => \counter_1|thousand_counter\(2),
	datad => \counter_1|thousand_counter\(1),
	combout => \bcd_4|Mux4~0_combout\);

-- Location: LCCOMB_X26_Y11_N10
\bcd_4|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_4|Mux1~0_combout\ = (\counter_1|thousand_counter\(2) & (\counter_1|thousand_counter\(0) $ (((\counter_1|thousand_counter\(1)) # (\counter_1|thousand_counter\(3)))))) # (!\counter_1|thousand_counter\(2) & (\counter_1|thousand_counter\(1) & 
-- (\counter_1|thousand_counter\(0) & \counter_1|thousand_counter\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(1),
	datab => \counter_1|thousand_counter\(2),
	datac => \counter_1|thousand_counter\(0),
	datad => \counter_1|thousand_counter\(3),
	combout => \bcd_4|Mux1~0_combout\);

-- Location: LCCOMB_X26_Y11_N28
\bcd_4|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_4|Mux0~0_combout\ = (\counter_1|thousand_counter\(3) & (\counter_1|thousand_counter\(0) & (\counter_1|thousand_counter\(2) $ (\counter_1|thousand_counter\(1))))) # (!\counter_1|thousand_counter\(3) & (!\counter_1|thousand_counter\(1) & 
-- (\counter_1|thousand_counter\(0) $ (\counter_1|thousand_counter\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(0),
	datab => \counter_1|thousand_counter\(3),
	datac => \counter_1|thousand_counter\(2),
	datad => \counter_1|thousand_counter\(1),
	combout => \bcd_4|Mux0~0_combout\);

-- Location: FF_X30_Y14_N7
\counter_1|clk_1s\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|clk_1s~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|clk_1s~q\);

-- Location: LCCOMB_X25_Y9_N0
\counter_1|LessThan1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~1_combout\ = (!\counter_1|tens_counter\(7) & (!\counter_1|tens_counter\(5) & (!\counter_1|tens_counter\(6) & !\counter_1|tens_counter\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(7),
	datab => \counter_1|tens_counter\(5),
	datac => \counter_1|tens_counter\(6),
	datad => \counter_1|tens_counter\(4),
	combout => \counter_1|LessThan1~1_combout\);

-- Location: LCCOMB_X23_Y8_N0
\counter_1|LessThan1~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~5_combout\ = (!\counter_1|tens_counter\(17) & (!\counter_1|tens_counter\(16) & (!\counter_1|tens_counter\(19) & !\counter_1|tens_counter\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(17),
	datab => \counter_1|tens_counter\(16),
	datac => \counter_1|tens_counter\(19),
	datad => \counter_1|tens_counter\(18),
	combout => \counter_1|LessThan1~5_combout\);

-- Location: LCCOMB_X24_Y11_N16
\counter_1|LessThan1~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~6_combout\ = (!\counter_1|tens_counter\(21) & !\counter_1|tens_counter\(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|tens_counter\(21),
	datad => \counter_1|tens_counter\(20),
	combout => \counter_1|LessThan1~6_combout\);

-- Location: LCCOMB_X24_Y11_N22
\counter_1|LessThan1~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~7_combout\ = (!\counter_1|tens_counter\(22) & (!\counter_1|tens_counter\(23) & (\counter_1|LessThan1~5_combout\ & \counter_1|LessThan1~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(22),
	datab => \counter_1|tens_counter\(23),
	datac => \counter_1|LessThan1~5_combout\,
	datad => \counter_1|LessThan1~6_combout\,
	combout => \counter_1|LessThan1~7_combout\);

-- Location: LCCOMB_X23_Y10_N10
\counter_1|LessThan0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~1_combout\ = (!\counter_1|unit_counter\(4) & (!\counter_1|unit_counter\(6) & (!\counter_1|unit_counter\(7) & !\counter_1|unit_counter\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(4),
	datab => \counter_1|unit_counter\(6),
	datac => \counter_1|unit_counter\(7),
	datad => \counter_1|unit_counter\(5),
	combout => \counter_1|LessThan0~1_combout\);

-- Location: LCCOMB_X24_Y11_N30
\counter_1|LessThan2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~1_combout\ = (!\counter_1|hundred_counter\(4) & (!\counter_1|hundred_counter\(5) & (!\counter_1|hundred_counter\(6) & !\counter_1|hundred_counter\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(4),
	datab => \counter_1|hundred_counter\(5),
	datac => \counter_1|hundred_counter\(6),
	datad => \counter_1|hundred_counter\(7),
	combout => \counter_1|LessThan2~1_combout\);

-- Location: LCCOMB_X23_Y11_N4
\counter_1|LessThan2~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~5_combout\ = (!\counter_1|hundred_counter\(18) & (!\counter_1|hundred_counter\(19) & (!\counter_1|hundred_counter\(16) & !\counter_1|hundred_counter\(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(18),
	datab => \counter_1|hundred_counter\(19),
	datac => \counter_1|hundred_counter\(16),
	datad => \counter_1|hundred_counter\(17),
	combout => \counter_1|LessThan2~5_combout\);

-- Location: LCCOMB_X23_Y11_N2
\counter_1|LessThan2~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~6_combout\ = (!\counter_1|hundred_counter\(22) & (!\counter_1|hundred_counter\(23) & (!\counter_1|hundred_counter\(20) & !\counter_1|hundred_counter\(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(22),
	datab => \counter_1|hundred_counter\(23),
	datac => \counter_1|hundred_counter\(20),
	datad => \counter_1|hundred_counter\(21),
	combout => \counter_1|LessThan2~6_combout\);

-- Location: LCCOMB_X23_Y11_N16
\counter_1|LessThan2~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~7_combout\ = (\counter_1|LessThan2~5_combout\ & \counter_1|LessThan2~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|LessThan2~5_combout\,
	datad => \counter_1|LessThan2~6_combout\,
	combout => \counter_1|LessThan2~7_combout\);

-- Location: LCCOMB_X26_Y11_N12
\counter_1|LessThan3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~1_combout\ = (!\counter_1|thousand_counter\(4) & (!\counter_1|thousand_counter\(6) & (!\counter_1|thousand_counter\(5) & !\counter_1|thousand_counter\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(4),
	datab => \counter_1|thousand_counter\(6),
	datac => \counter_1|thousand_counter\(5),
	datad => \counter_1|thousand_counter\(7),
	combout => \counter_1|LessThan3~1_combout\);

-- Location: LCCOMB_X26_Y10_N14
\counter_1|LessThan3~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~6_combout\ = (!\counter_1|thousand_counter\(22) & (!\counter_1|thousand_counter\(21) & (!\counter_1|thousand_counter\(20) & !\counter_1|thousand_counter\(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(22),
	datab => \counter_1|thousand_counter\(21),
	datac => \counter_1|thousand_counter\(20),
	datad => \counter_1|thousand_counter\(23),
	combout => \counter_1|LessThan3~6_combout\);

-- Location: FF_X21_Y15_N1
\counter_1|cnt_s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(0));

-- Location: FF_X21_Y15_N3
\counter_1|cnt_s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(1));

-- Location: FF_X21_Y15_N5
\counter_1|cnt_s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(2));

-- Location: FF_X21_Y15_N7
\counter_1|cnt_s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(3));

-- Location: LCCOMB_X22_Y15_N12
\counter_1|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~0_combout\ = (\counter_1|cnt_s\(0) & (\counter_1|cnt_s\(1) & (\counter_1|cnt_s\(2) & \counter_1|cnt_s\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(0),
	datab => \counter_1|cnt_s\(1),
	datac => \counter_1|cnt_s\(2),
	datad => \counter_1|cnt_s\(3),
	combout => \counter_1|Equal0~0_combout\);

-- Location: FF_X21_Y15_N9
\counter_1|cnt_s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(4));

-- Location: FF_X21_Y15_N11
\counter_1|cnt_s[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(5));

-- Location: FF_X21_Y15_N13
\counter_1|cnt_s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(6));

-- Location: FF_X22_Y15_N15
\counter_1|cnt_s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(7));

-- Location: LCCOMB_X22_Y15_N8
\counter_1|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~1_combout\ = (\counter_1|cnt_s\(5) & (!\counter_1|cnt_s\(7) & (\counter_1|cnt_s\(4) & \counter_1|cnt_s\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(5),
	datab => \counter_1|cnt_s\(7),
	datac => \counter_1|cnt_s\(4),
	datad => \counter_1|cnt_s\(6),
	combout => \counter_1|Equal0~1_combout\);

-- Location: FF_X21_Y15_N17
\counter_1|cnt_s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(8));

-- Location: FF_X21_Y15_N19
\counter_1|cnt_s[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(9));

-- Location: FF_X21_Y15_N21
\counter_1|cnt_s[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(10));

-- Location: FF_X21_Y15_N23
\counter_1|cnt_s[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(11));

-- Location: LCCOMB_X22_Y15_N22
\counter_1|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~2_combout\ = (!\counter_1|cnt_s\(8) & (!\counter_1|cnt_s\(10) & (!\counter_1|cnt_s\(9) & !\counter_1|cnt_s\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(8),
	datab => \counter_1|cnt_s\(10),
	datac => \counter_1|cnt_s\(9),
	datad => \counter_1|cnt_s\(11),
	combout => \counter_1|Equal0~2_combout\);

-- Location: FF_X23_Y15_N29
\counter_1|cnt_s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(12));

-- Location: FF_X23_Y15_N23
\counter_1|cnt_s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(13));

-- Location: FF_X23_Y15_N13
\counter_1|cnt_s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(14));

-- Location: FF_X23_Y15_N27
\counter_1|cnt_s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(15));

-- Location: LCCOMB_X23_Y15_N8
\counter_1|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~3_combout\ = (\counter_1|cnt_s\(13) & (\counter_1|cnt_s\(12) & (\counter_1|cnt_s\(15) & \counter_1|cnt_s\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(13),
	datab => \counter_1|cnt_s\(12),
	datac => \counter_1|cnt_s\(15),
	datad => \counter_1|cnt_s\(14),
	combout => \counter_1|Equal0~3_combout\);

-- Location: LCCOMB_X22_Y15_N16
\counter_1|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~4_combout\ = (\counter_1|Equal0~2_combout\ & (\counter_1|Equal0~1_combout\ & (\counter_1|Equal0~3_combout\ & \counter_1|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|Equal0~2_combout\,
	datab => \counter_1|Equal0~1_combout\,
	datac => \counter_1|Equal0~3_combout\,
	datad => \counter_1|Equal0~0_combout\,
	combout => \counter_1|Equal0~4_combout\);

-- Location: FF_X22_Y14_N29
\counter_1|cnt_s[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(17));

-- Location: FF_X22_Y14_N19
\counter_1|cnt_s[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(19));

-- Location: FF_X21_Y14_N1
\counter_1|cnt_s[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(16));

-- Location: FF_X21_Y14_N5
\counter_1|cnt_s[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(18));

-- Location: LCCOMB_X22_Y14_N24
\counter_1|Equal0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~5_combout\ = (!\counter_1|cnt_s\(16) & (\counter_1|cnt_s\(19) & (!\counter_1|cnt_s\(18) & \counter_1|cnt_s\(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(16),
	datab => \counter_1|cnt_s\(19),
	datac => \counter_1|cnt_s\(18),
	datad => \counter_1|cnt_s\(17),
	combout => \counter_1|Equal0~5_combout\);

-- Location: FF_X22_Y14_N23
\counter_1|cnt_s[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(20));

-- Location: FF_X22_Y14_N21
\counter_1|cnt_s[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(21));

-- Location: LCCOMB_X22_Y14_N10
\counter_1|Equal0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~6_combout\ = (\counter_1|cnt_s\(20) & \counter_1|cnt_s\(21))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(20),
	datac => \counter_1|cnt_s\(21),
	combout => \counter_1|Equal0~6_combout\);

-- Location: FF_X22_Y14_N9
\counter_1|cnt_s[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(22));

-- Location: FF_X22_Y14_N15
\counter_1|cnt_s[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(23));

-- Location: LCCOMB_X22_Y14_N4
\counter_1|Equal0~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~7_combout\ = (\counter_1|Equal0~6_combout\ & (\counter_1|cnt_s\(22) & (\counter_1|cnt_s\(23) & \counter_1|Equal0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|Equal0~6_combout\,
	datab => \counter_1|cnt_s\(22),
	datac => \counter_1|cnt_s\(23),
	datad => \counter_1|Equal0~5_combout\,
	combout => \counter_1|Equal0~7_combout\);

-- Location: FF_X22_Y14_N27
\counter_1|cnt_s[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|cnt_s~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(25));

-- Location: FF_X21_Y14_N17
\counter_1|cnt_s[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(24));

-- Location: FF_X21_Y14_N21
\counter_1|cnt_s[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(26));

-- Location: FF_X21_Y14_N23
\counter_1|cnt_s[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(27));

-- Location: LCCOMB_X22_Y14_N16
\counter_1|Equal0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~8_combout\ = (\counter_1|cnt_s\(25) & (!\counter_1|cnt_s\(27) & (!\counter_1|cnt_s\(24) & !\counter_1|cnt_s\(26))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(25),
	datab => \counter_1|cnt_s\(27),
	datac => \counter_1|cnt_s\(24),
	datad => \counter_1|cnt_s\(26),
	combout => \counter_1|Equal0~8_combout\);

-- Location: FF_X21_Y14_N25
\counter_1|cnt_s[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~56_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(28));

-- Location: FF_X21_Y14_N27
\counter_1|cnt_s[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~58_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(29));

-- Location: FF_X21_Y14_N29
\counter_1|cnt_s[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~60_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(30));

-- Location: FF_X21_Y14_N31
\counter_1|cnt_s[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \counter_1|Add0~62_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|cnt_s\(31));

-- Location: LCCOMB_X22_Y14_N30
\counter_1|Equal0~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~9_combout\ = (!\counter_1|cnt_s\(29) & (!\counter_1|cnt_s\(30) & (!\counter_1|cnt_s\(31) & !\counter_1|cnt_s\(28))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|cnt_s\(29),
	datab => \counter_1|cnt_s\(30),
	datac => \counter_1|cnt_s\(31),
	datad => \counter_1|cnt_s\(28),
	combout => \counter_1|Equal0~9_combout\);

-- Location: LCCOMB_X22_Y14_N0
\counter_1|Equal0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|Equal0~10_combout\ = (\counter_1|Equal0~9_combout\ & (\counter_1|Equal0~8_combout\ & (\counter_1|Equal0~7_combout\ & \counter_1|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|Equal0~9_combout\,
	datab => \counter_1|Equal0~8_combout\,
	datac => \counter_1|Equal0~7_combout\,
	datad => \counter_1|Equal0~4_combout\,
	combout => \counter_1|Equal0~10_combout\);

-- Location: LCCOMB_X22_Y15_N14
\counter_1|cnt_s~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~0_combout\ = (\counter_1|Add0~14_combout\ & !\counter_1|Equal0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|Add0~14_combout\,
	datad => \counter_1|Equal0~10_combout\,
	combout => \counter_1|cnt_s~0_combout\);

-- Location: LCCOMB_X23_Y15_N28
\counter_1|cnt_s~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~1_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~24_combout\,
	combout => \counter_1|cnt_s~1_combout\);

-- Location: LCCOMB_X23_Y15_N22
\counter_1|cnt_s~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~2_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~26_combout\,
	combout => \counter_1|cnt_s~2_combout\);

-- Location: LCCOMB_X23_Y15_N12
\counter_1|cnt_s~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~3_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~28_combout\,
	combout => \counter_1|cnt_s~3_combout\);

-- Location: LCCOMB_X23_Y15_N26
\counter_1|cnt_s~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~4_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~30_combout\,
	combout => \counter_1|cnt_s~4_combout\);

-- Location: LCCOMB_X22_Y14_N28
\counter_1|cnt_s~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~5_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~34_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~34_combout\,
	combout => \counter_1|cnt_s~5_combout\);

-- Location: LCCOMB_X22_Y14_N18
\counter_1|cnt_s~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~6_combout\ = (\counter_1|Add0~38_combout\ & !\counter_1|Equal0~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|Add0~38_combout\,
	datad => \counter_1|Equal0~10_combout\,
	combout => \counter_1|cnt_s~6_combout\);

-- Location: LCCOMB_X22_Y14_N22
\counter_1|cnt_s~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~7_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~40_combout\,
	combout => \counter_1|cnt_s~7_combout\);

-- Location: LCCOMB_X22_Y14_N20
\counter_1|cnt_s~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~8_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~42_combout\,
	combout => \counter_1|cnt_s~8_combout\);

-- Location: LCCOMB_X22_Y14_N8
\counter_1|cnt_s~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~9_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~44_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~44_combout\,
	combout => \counter_1|cnt_s~9_combout\);

-- Location: LCCOMB_X22_Y14_N14
\counter_1|cnt_s~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~10_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~46_combout\,
	combout => \counter_1|cnt_s~10_combout\);

-- Location: LCCOMB_X22_Y14_N26
\counter_1|cnt_s~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|cnt_s~11_combout\ = (!\counter_1|Equal0~10_combout\ & \counter_1|Add0~50_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|Equal0~10_combout\,
	datad => \counter_1|Add0~50_combout\,
	combout => \counter_1|cnt_s~11_combout\);

-- Location: LCCOMB_X28_Y9_N12
\four_digit_mux_1|period_display[0]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[0]~51_combout\ = !\four_digit_mux_1|period_display\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \four_digit_mux_1|period_display\(0),
	combout => \four_digit_mux_1|period_display[0]~51_combout\);

-- Location: IOIBUF_X0_Y11_N8
\clock_i~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clock_i,
	o => \clock_i~input_o\);

-- Location: CLKCTRL_G8
\counter_1|clk_1s~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \counter_1|clk_1s~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \counter_1|clk_1s~clkctrl_outclk\);

-- Location: CLKCTRL_G2
\clock_i~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clock_i~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clock_i~inputclkctrl_outclk\);

-- Location: LCCOMB_X30_Y14_N6
\counter_1|clk_1s~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|clk_1s~feeder_combout\ = \counter_1|Equal0~10_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \counter_1|Equal0~10_combout\,
	combout => \counter_1|clk_1s~feeder_combout\);

-- Location: IOOBUF_X30_Y0_N2
\digit_o[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux10~1_combout\,
	devoe => ww_devoe,
	o => \digit_o[0]~output_o\);

-- Location: IOOBUF_X34_Y7_N23
\digit_o[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux9~1_combout\,
	devoe => ww_devoe,
	o => \digit_o[1]~output_o\);

-- Location: IOOBUF_X34_Y5_N23
\digit_o[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux8~1_combout\,
	devoe => ww_devoe,
	o => \digit_o[2]~output_o\);

-- Location: IOOBUF_X30_Y0_N9
\digit_o[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux7~1_combout\,
	devoe => ww_devoe,
	o => \digit_o[3]~output_o\);

-- Location: IOOBUF_X34_Y4_N16
\digit_o[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux6~1_combout\,
	devoe => ww_devoe,
	o => \digit_o[4]~output_o\);

-- Location: IOOBUF_X32_Y0_N2
\digit_o[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux5~1_combout\,
	devoe => ww_devoe,
	o => \digit_o[5]~output_o\);

-- Location: IOOBUF_X34_Y7_N16
\digit_o[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux4~1_combout\,
	devoe => ww_devoe,
	o => \digit_o[6]~output_o\);

-- Location: IOOBUF_X21_Y0_N16
\anode_o[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \anode_o[0]~output_o\);

-- Location: IOOBUF_X25_Y0_N2
\anode_o[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \anode_o[1]~output_o\);

-- Location: IOOBUF_X28_Y0_N2
\anode_o[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \anode_o[2]~output_o\);

-- Location: IOOBUF_X30_Y0_N23
\anode_o[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \four_digit_mux_1|Mux0~0_combout\,
	devoe => ww_devoe,
	o => \anode_o[3]~output_o\);

-- Location: LCCOMB_X22_Y10_N0
\counter_1|unit_counter[0]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[0]~32_combout\ = \counter_1|unit_counter\(0) $ (VCC)
-- \counter_1|unit_counter[0]~33\ = CARRY(\counter_1|unit_counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(0),
	datad => VCC,
	combout => \counter_1|unit_counter[0]~32_combout\,
	cout => \counter_1|unit_counter[0]~33\);

-- Location: IOIBUF_X34_Y2_N22
\reset_i~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset_i,
	o => \reset_i~input_o\);

-- Location: LCCOMB_X22_Y10_N6
\counter_1|unit_counter[3]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[3]~38_combout\ = (\counter_1|unit_counter\(3) & (!\counter_1|unit_counter[2]~37\)) # (!\counter_1|unit_counter\(3) & ((\counter_1|unit_counter[2]~37\) # (GND)))
-- \counter_1|unit_counter[3]~39\ = CARRY((!\counter_1|unit_counter[2]~37\) # (!\counter_1|unit_counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(3),
	datad => VCC,
	cin => \counter_1|unit_counter[2]~37\,
	combout => \counter_1|unit_counter[3]~38_combout\,
	cout => \counter_1|unit_counter[3]~39\);

-- Location: LCCOMB_X22_Y10_N8
\counter_1|unit_counter[4]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[4]~40_combout\ = (\counter_1|unit_counter\(4) & (\counter_1|unit_counter[3]~39\ $ (GND))) # (!\counter_1|unit_counter\(4) & (!\counter_1|unit_counter[3]~39\ & VCC))
-- \counter_1|unit_counter[4]~41\ = CARRY((\counter_1|unit_counter\(4) & !\counter_1|unit_counter[3]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(4),
	datad => VCC,
	cin => \counter_1|unit_counter[3]~39\,
	combout => \counter_1|unit_counter[4]~40_combout\,
	cout => \counter_1|unit_counter[4]~41\);

-- Location: FF_X22_Y10_N9
\counter_1|unit_counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[4]~40_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(4));

-- Location: LCCOMB_X22_Y10_N14
\counter_1|unit_counter[7]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[7]~46_combout\ = (\counter_1|unit_counter\(7) & (!\counter_1|unit_counter[6]~45\)) # (!\counter_1|unit_counter\(7) & ((\counter_1|unit_counter[6]~45\) # (GND)))
-- \counter_1|unit_counter[7]~47\ = CARRY((!\counter_1|unit_counter[6]~45\) # (!\counter_1|unit_counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(7),
	datad => VCC,
	cin => \counter_1|unit_counter[6]~45\,
	combout => \counter_1|unit_counter[7]~46_combout\,
	cout => \counter_1|unit_counter[7]~47\);

-- Location: FF_X22_Y10_N15
\counter_1|unit_counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[7]~46_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(7));

-- Location: LCCOMB_X22_Y10_N16
\counter_1|unit_counter[8]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[8]~48_combout\ = (\counter_1|unit_counter\(8) & (\counter_1|unit_counter[7]~47\ $ (GND))) # (!\counter_1|unit_counter\(8) & (!\counter_1|unit_counter[7]~47\ & VCC))
-- \counter_1|unit_counter[8]~49\ = CARRY((\counter_1|unit_counter\(8) & !\counter_1|unit_counter[7]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(8),
	datad => VCC,
	cin => \counter_1|unit_counter[7]~47\,
	combout => \counter_1|unit_counter[8]~48_combout\,
	cout => \counter_1|unit_counter[8]~49\);

-- Location: FF_X22_Y10_N17
\counter_1|unit_counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[8]~48_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(8));

-- Location: LCCOMB_X22_Y10_N18
\counter_1|unit_counter[9]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[9]~50_combout\ = (\counter_1|unit_counter\(9) & (!\counter_1|unit_counter[8]~49\)) # (!\counter_1|unit_counter\(9) & ((\counter_1|unit_counter[8]~49\) # (GND)))
-- \counter_1|unit_counter[9]~51\ = CARRY((!\counter_1|unit_counter[8]~49\) # (!\counter_1|unit_counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(9),
	datad => VCC,
	cin => \counter_1|unit_counter[8]~49\,
	combout => \counter_1|unit_counter[9]~50_combout\,
	cout => \counter_1|unit_counter[9]~51\);

-- Location: FF_X22_Y10_N19
\counter_1|unit_counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[9]~50_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(9));

-- Location: LCCOMB_X22_Y10_N20
\counter_1|unit_counter[10]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[10]~52_combout\ = (\counter_1|unit_counter\(10) & (\counter_1|unit_counter[9]~51\ $ (GND))) # (!\counter_1|unit_counter\(10) & (!\counter_1|unit_counter[9]~51\ & VCC))
-- \counter_1|unit_counter[10]~53\ = CARRY((\counter_1|unit_counter\(10) & !\counter_1|unit_counter[9]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(10),
	datad => VCC,
	cin => \counter_1|unit_counter[9]~51\,
	combout => \counter_1|unit_counter[10]~52_combout\,
	cout => \counter_1|unit_counter[10]~53\);

-- Location: FF_X22_Y10_N21
\counter_1|unit_counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[10]~52_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(10));

-- Location: LCCOMB_X22_Y10_N22
\counter_1|unit_counter[11]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[11]~54_combout\ = (\counter_1|unit_counter\(11) & (!\counter_1|unit_counter[10]~53\)) # (!\counter_1|unit_counter\(11) & ((\counter_1|unit_counter[10]~53\) # (GND)))
-- \counter_1|unit_counter[11]~55\ = CARRY((!\counter_1|unit_counter[10]~53\) # (!\counter_1|unit_counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(11),
	datad => VCC,
	cin => \counter_1|unit_counter[10]~53\,
	combout => \counter_1|unit_counter[11]~54_combout\,
	cout => \counter_1|unit_counter[11]~55\);

-- Location: LCCOMB_X22_Y10_N24
\counter_1|unit_counter[12]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[12]~56_combout\ = (\counter_1|unit_counter\(12) & (\counter_1|unit_counter[11]~55\ $ (GND))) # (!\counter_1|unit_counter\(12) & (!\counter_1|unit_counter[11]~55\ & VCC))
-- \counter_1|unit_counter[12]~57\ = CARRY((\counter_1|unit_counter\(12) & !\counter_1|unit_counter[11]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(12),
	datad => VCC,
	cin => \counter_1|unit_counter[11]~55\,
	combout => \counter_1|unit_counter[12]~56_combout\,
	cout => \counter_1|unit_counter[12]~57\);

-- Location: FF_X24_Y10_N13
\counter_1|unit_counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|unit_counter[12]~56_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(12));

-- Location: LCCOMB_X22_Y10_N26
\counter_1|unit_counter[13]~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[13]~58_combout\ = (\counter_1|unit_counter\(13) & (!\counter_1|unit_counter[12]~57\)) # (!\counter_1|unit_counter\(13) & ((\counter_1|unit_counter[12]~57\) # (GND)))
-- \counter_1|unit_counter[13]~59\ = CARRY((!\counter_1|unit_counter[12]~57\) # (!\counter_1|unit_counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(13),
	datad => VCC,
	cin => \counter_1|unit_counter[12]~57\,
	combout => \counter_1|unit_counter[13]~58_combout\,
	cout => \counter_1|unit_counter[13]~59\);

-- Location: LCCOMB_X22_Y10_N28
\counter_1|unit_counter[14]~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[14]~60_combout\ = (\counter_1|unit_counter\(14) & (\counter_1|unit_counter[13]~59\ $ (GND))) # (!\counter_1|unit_counter\(14) & (!\counter_1|unit_counter[13]~59\ & VCC))
-- \counter_1|unit_counter[14]~61\ = CARRY((\counter_1|unit_counter\(14) & !\counter_1|unit_counter[13]~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(14),
	datad => VCC,
	cin => \counter_1|unit_counter[13]~59\,
	combout => \counter_1|unit_counter[14]~60_combout\,
	cout => \counter_1|unit_counter[14]~61\);

-- Location: FF_X24_Y10_N29
\counter_1|unit_counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|unit_counter[14]~60_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(14));

-- Location: LCCOMB_X22_Y10_N30
\counter_1|unit_counter[15]~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[15]~62_combout\ = (\counter_1|unit_counter\(15) & (!\counter_1|unit_counter[14]~61\)) # (!\counter_1|unit_counter\(15) & ((\counter_1|unit_counter[14]~61\) # (GND)))
-- \counter_1|unit_counter[15]~63\ = CARRY((!\counter_1|unit_counter[14]~61\) # (!\counter_1|unit_counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(15),
	datad => VCC,
	cin => \counter_1|unit_counter[14]~61\,
	combout => \counter_1|unit_counter[15]~62_combout\,
	cout => \counter_1|unit_counter[15]~63\);

-- Location: LCCOMB_X22_Y9_N0
\counter_1|unit_counter[16]~64\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[16]~64_combout\ = (\counter_1|unit_counter\(16) & (\counter_1|unit_counter[15]~63\ $ (GND))) # (!\counter_1|unit_counter\(16) & (!\counter_1|unit_counter[15]~63\ & VCC))
-- \counter_1|unit_counter[16]~65\ = CARRY((\counter_1|unit_counter\(16) & !\counter_1|unit_counter[15]~63\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(16),
	datad => VCC,
	cin => \counter_1|unit_counter[15]~63\,
	combout => \counter_1|unit_counter[16]~64_combout\,
	cout => \counter_1|unit_counter[16]~65\);

-- Location: FF_X22_Y9_N1
\counter_1|unit_counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[16]~64_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(16));

-- Location: LCCOMB_X22_Y9_N2
\counter_1|unit_counter[17]~66\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[17]~66_combout\ = (\counter_1|unit_counter\(17) & (!\counter_1|unit_counter[16]~65\)) # (!\counter_1|unit_counter\(17) & ((\counter_1|unit_counter[16]~65\) # (GND)))
-- \counter_1|unit_counter[17]~67\ = CARRY((!\counter_1|unit_counter[16]~65\) # (!\counter_1|unit_counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(17),
	datad => VCC,
	cin => \counter_1|unit_counter[16]~65\,
	combout => \counter_1|unit_counter[17]~66_combout\,
	cout => \counter_1|unit_counter[17]~67\);

-- Location: FF_X23_Y9_N13
\counter_1|unit_counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|unit_counter[17]~66_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(17));

-- Location: LCCOMB_X22_Y9_N4
\counter_1|unit_counter[18]~68\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[18]~68_combout\ = (\counter_1|unit_counter\(18) & (\counter_1|unit_counter[17]~67\ $ (GND))) # (!\counter_1|unit_counter\(18) & (!\counter_1|unit_counter[17]~67\ & VCC))
-- \counter_1|unit_counter[18]~69\ = CARRY((\counter_1|unit_counter\(18) & !\counter_1|unit_counter[17]~67\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(18),
	datad => VCC,
	cin => \counter_1|unit_counter[17]~67\,
	combout => \counter_1|unit_counter[18]~68_combout\,
	cout => \counter_1|unit_counter[18]~69\);

-- Location: FF_X22_Y9_N5
\counter_1|unit_counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[18]~68_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(18));

-- Location: LCCOMB_X22_Y9_N6
\counter_1|unit_counter[19]~70\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[19]~70_combout\ = (\counter_1|unit_counter\(19) & (!\counter_1|unit_counter[18]~69\)) # (!\counter_1|unit_counter\(19) & ((\counter_1|unit_counter[18]~69\) # (GND)))
-- \counter_1|unit_counter[19]~71\ = CARRY((!\counter_1|unit_counter[18]~69\) # (!\counter_1|unit_counter\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(19),
	datad => VCC,
	cin => \counter_1|unit_counter[18]~69\,
	combout => \counter_1|unit_counter[19]~70_combout\,
	cout => \counter_1|unit_counter[19]~71\);

-- Location: LCCOMB_X22_Y9_N8
\counter_1|unit_counter[20]~72\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[20]~72_combout\ = (\counter_1|unit_counter\(20) & (\counter_1|unit_counter[19]~71\ $ (GND))) # (!\counter_1|unit_counter\(20) & (!\counter_1|unit_counter[19]~71\ & VCC))
-- \counter_1|unit_counter[20]~73\ = CARRY((\counter_1|unit_counter\(20) & !\counter_1|unit_counter[19]~71\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(20),
	datad => VCC,
	cin => \counter_1|unit_counter[19]~71\,
	combout => \counter_1|unit_counter[20]~72_combout\,
	cout => \counter_1|unit_counter[20]~73\);

-- Location: FF_X22_Y9_N9
\counter_1|unit_counter[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[20]~72_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(20));

-- Location: LCCOMB_X22_Y9_N12
\counter_1|unit_counter[22]~76\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[22]~76_combout\ = (\counter_1|unit_counter\(22) & (\counter_1|unit_counter[21]~75\ $ (GND))) # (!\counter_1|unit_counter\(22) & (!\counter_1|unit_counter[21]~75\ & VCC))
-- \counter_1|unit_counter[22]~77\ = CARRY((\counter_1|unit_counter\(22) & !\counter_1|unit_counter[21]~75\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(22),
	datad => VCC,
	cin => \counter_1|unit_counter[21]~75\,
	combout => \counter_1|unit_counter[22]~76_combout\,
	cout => \counter_1|unit_counter[22]~77\);

-- Location: LCCOMB_X22_Y9_N14
\counter_1|unit_counter[23]~78\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[23]~78_combout\ = (\counter_1|unit_counter\(23) & (!\counter_1|unit_counter[22]~77\)) # (!\counter_1|unit_counter\(23) & ((\counter_1|unit_counter[22]~77\) # (GND)))
-- \counter_1|unit_counter[23]~79\ = CARRY((!\counter_1|unit_counter[22]~77\) # (!\counter_1|unit_counter\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(23),
	datad => VCC,
	cin => \counter_1|unit_counter[22]~77\,
	combout => \counter_1|unit_counter[23]~78_combout\,
	cout => \counter_1|unit_counter[23]~79\);

-- Location: FF_X22_Y9_N15
\counter_1|unit_counter[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[23]~78_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(23));

-- Location: LCCOMB_X22_Y9_N16
\counter_1|unit_counter[24]~80\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[24]~80_combout\ = (\counter_1|unit_counter\(24) & (\counter_1|unit_counter[23]~79\ $ (GND))) # (!\counter_1|unit_counter\(24) & (!\counter_1|unit_counter[23]~79\ & VCC))
-- \counter_1|unit_counter[24]~81\ = CARRY((\counter_1|unit_counter\(24) & !\counter_1|unit_counter[23]~79\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(24),
	datad => VCC,
	cin => \counter_1|unit_counter[23]~79\,
	combout => \counter_1|unit_counter[24]~80_combout\,
	cout => \counter_1|unit_counter[24]~81\);

-- Location: FF_X22_Y9_N17
\counter_1|unit_counter[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[24]~80_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(24));

-- Location: LCCOMB_X22_Y9_N18
\counter_1|unit_counter[25]~82\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[25]~82_combout\ = (\counter_1|unit_counter\(25) & (!\counter_1|unit_counter[24]~81\)) # (!\counter_1|unit_counter\(25) & ((\counter_1|unit_counter[24]~81\) # (GND)))
-- \counter_1|unit_counter[25]~83\ = CARRY((!\counter_1|unit_counter[24]~81\) # (!\counter_1|unit_counter\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(25),
	datad => VCC,
	cin => \counter_1|unit_counter[24]~81\,
	combout => \counter_1|unit_counter[25]~82_combout\,
	cout => \counter_1|unit_counter[25]~83\);

-- Location: FF_X22_Y9_N19
\counter_1|unit_counter[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[25]~82_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(25));

-- Location: LCCOMB_X22_Y9_N20
\counter_1|unit_counter[26]~84\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[26]~84_combout\ = (\counter_1|unit_counter\(26) & (\counter_1|unit_counter[25]~83\ $ (GND))) # (!\counter_1|unit_counter\(26) & (!\counter_1|unit_counter[25]~83\ & VCC))
-- \counter_1|unit_counter[26]~85\ = CARRY((\counter_1|unit_counter\(26) & !\counter_1|unit_counter[25]~83\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(26),
	datad => VCC,
	cin => \counter_1|unit_counter[25]~83\,
	combout => \counter_1|unit_counter[26]~84_combout\,
	cout => \counter_1|unit_counter[26]~85\);

-- Location: FF_X22_Y9_N21
\counter_1|unit_counter[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[26]~84_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(26));

-- Location: LCCOMB_X22_Y9_N22
\counter_1|unit_counter[27]~86\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[27]~86_combout\ = (\counter_1|unit_counter\(27) & (!\counter_1|unit_counter[26]~85\)) # (!\counter_1|unit_counter\(27) & ((\counter_1|unit_counter[26]~85\) # (GND)))
-- \counter_1|unit_counter[27]~87\ = CARRY((!\counter_1|unit_counter[26]~85\) # (!\counter_1|unit_counter\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(27),
	datad => VCC,
	cin => \counter_1|unit_counter[26]~85\,
	combout => \counter_1|unit_counter[27]~86_combout\,
	cout => \counter_1|unit_counter[27]~87\);

-- Location: LCCOMB_X22_Y9_N24
\counter_1|unit_counter[28]~88\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[28]~88_combout\ = (\counter_1|unit_counter\(28) & (\counter_1|unit_counter[27]~87\ $ (GND))) # (!\counter_1|unit_counter\(28) & (!\counter_1|unit_counter[27]~87\ & VCC))
-- \counter_1|unit_counter[28]~89\ = CARRY((\counter_1|unit_counter\(28) & !\counter_1|unit_counter[27]~87\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(28),
	datad => VCC,
	cin => \counter_1|unit_counter[27]~87\,
	combout => \counter_1|unit_counter[28]~88_combout\,
	cout => \counter_1|unit_counter[28]~89\);

-- Location: FF_X22_Y9_N25
\counter_1|unit_counter[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[28]~88_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(28));

-- Location: LCCOMB_X22_Y9_N26
\counter_1|unit_counter[29]~90\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[29]~90_combout\ = (\counter_1|unit_counter\(29) & (!\counter_1|unit_counter[28]~89\)) # (!\counter_1|unit_counter\(29) & ((\counter_1|unit_counter[28]~89\) # (GND)))
-- \counter_1|unit_counter[29]~91\ = CARRY((!\counter_1|unit_counter[28]~89\) # (!\counter_1|unit_counter\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(29),
	datad => VCC,
	cin => \counter_1|unit_counter[28]~89\,
	combout => \counter_1|unit_counter[29]~90_combout\,
	cout => \counter_1|unit_counter[29]~91\);

-- Location: FF_X22_Y9_N29
\counter_1|unit_counter[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[30]~92_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(30));

-- Location: FF_X22_Y9_N27
\counter_1|unit_counter[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[29]~90_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(29));

-- Location: FF_X22_Y9_N23
\counter_1|unit_counter[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[27]~86_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(27));

-- Location: LCCOMB_X23_Y11_N12
\counter_1|LessThan0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~8_combout\ = (!\counter_1|unit_counter\(24) & (!\counter_1|unit_counter\(27) & (!\counter_1|unit_counter\(25) & !\counter_1|unit_counter\(26))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(24),
	datab => \counter_1|unit_counter\(27),
	datac => \counter_1|unit_counter\(25),
	datad => \counter_1|unit_counter\(26),
	combout => \counter_1|LessThan0~8_combout\);

-- Location: LCCOMB_X23_Y11_N6
\counter_1|LessThan0~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~9_combout\ = (!\counter_1|unit_counter\(28) & (!\counter_1|unit_counter\(30) & (!\counter_1|unit_counter\(29) & \counter_1|LessThan0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(28),
	datab => \counter_1|unit_counter\(30),
	datac => \counter_1|unit_counter\(29),
	datad => \counter_1|LessThan0~8_combout\,
	combout => \counter_1|LessThan0~9_combout\);

-- Location: FF_X22_Y9_N13
\counter_1|unit_counter[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[22]~76_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(22));

-- Location: LCCOMB_X23_Y9_N4
\counter_1|LessThan0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~6_combout\ = (!\counter_1|unit_counter\(21) & !\counter_1|unit_counter\(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(21),
	datad => \counter_1|unit_counter\(20),
	combout => \counter_1|LessThan0~6_combout\);

-- Location: FF_X22_Y9_N7
\counter_1|unit_counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[19]~70_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(19));

-- Location: LCCOMB_X23_Y9_N10
\counter_1|LessThan0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~5_combout\ = (!\counter_1|unit_counter\(17) & (!\counter_1|unit_counter\(19) & (!\counter_1|unit_counter\(16) & !\counter_1|unit_counter\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(17),
	datab => \counter_1|unit_counter\(19),
	datac => \counter_1|unit_counter\(16),
	datad => \counter_1|unit_counter\(18),
	combout => \counter_1|LessThan0~5_combout\);

-- Location: LCCOMB_X23_Y9_N6
\counter_1|LessThan0~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~7_combout\ = (!\counter_1|unit_counter\(23) & (!\counter_1|unit_counter\(22) & (\counter_1|LessThan0~6_combout\ & \counter_1|LessThan0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(23),
	datab => \counter_1|unit_counter\(22),
	datac => \counter_1|LessThan0~6_combout\,
	datad => \counter_1|LessThan0~5_combout\,
	combout => \counter_1|LessThan0~7_combout\);

-- Location: FF_X24_Y10_N23
\counter_1|unit_counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|unit_counter[15]~62_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(15));

-- Location: FF_X24_Y10_N7
\counter_1|unit_counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|unit_counter[13]~58_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(13));

-- Location: LCCOMB_X24_Y10_N0
\counter_1|LessThan0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~3_combout\ = (!\counter_1|unit_counter\(12) & (!\counter_1|unit_counter\(14) & (!\counter_1|unit_counter\(15) & !\counter_1|unit_counter\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(12),
	datab => \counter_1|unit_counter\(14),
	datac => \counter_1|unit_counter\(15),
	datad => \counter_1|unit_counter\(13),
	combout => \counter_1|LessThan0~3_combout\);

-- Location: LCCOMB_X23_Y10_N24
\counter_1|LessThan0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~0_combout\ = ((!\counter_1|unit_counter\(0) & (!\counter_1|unit_counter\(2) & !\counter_1|unit_counter\(1)))) # (!\counter_1|unit_counter\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(0),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(2),
	datad => \counter_1|unit_counter\(1),
	combout => \counter_1|LessThan0~0_combout\);

-- Location: FF_X22_Y10_N23
\counter_1|unit_counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[11]~54_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(11));

-- Location: LCCOMB_X23_Y10_N16
\counter_1|LessThan0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~2_combout\ = (!\counter_1|unit_counter\(8) & (!\counter_1|unit_counter\(9) & (!\counter_1|unit_counter\(11) & !\counter_1|unit_counter\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(8),
	datab => \counter_1|unit_counter\(9),
	datac => \counter_1|unit_counter\(11),
	datad => \counter_1|unit_counter\(10),
	combout => \counter_1|LessThan0~2_combout\);

-- Location: LCCOMB_X24_Y11_N18
\counter_1|LessThan0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~4_combout\ = (\counter_1|LessThan0~1_combout\ & (\counter_1|LessThan0~3_combout\ & (\counter_1|LessThan0~0_combout\ & \counter_1|LessThan0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|LessThan0~1_combout\,
	datab => \counter_1|LessThan0~3_combout\,
	datac => \counter_1|LessThan0~0_combout\,
	datad => \counter_1|LessThan0~2_combout\,
	combout => \counter_1|LessThan0~4_combout\);

-- Location: LCCOMB_X24_Y11_N8
\counter_1|LessThan0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan0~10_combout\ = (!\counter_1|unit_counter\(31) & (((!\counter_1|LessThan0~4_combout\) # (!\counter_1|LessThan0~7_combout\)) # (!\counter_1|LessThan0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(31),
	datab => \counter_1|LessThan0~9_combout\,
	datac => \counter_1|LessThan0~7_combout\,
	datad => \counter_1|LessThan0~4_combout\,
	combout => \counter_1|LessThan0~10_combout\);

-- Location: FF_X22_Y10_N1
\counter_1|unit_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[0]~32_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(0));

-- Location: LCCOMB_X22_Y10_N2
\counter_1|unit_counter[1]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[1]~34_combout\ = (\counter_1|unit_counter\(1) & (!\counter_1|unit_counter[0]~33\)) # (!\counter_1|unit_counter\(1) & ((\counter_1|unit_counter[0]~33\) # (GND)))
-- \counter_1|unit_counter[1]~35\ = CARRY((!\counter_1|unit_counter[0]~33\) # (!\counter_1|unit_counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(1),
	datad => VCC,
	cin => \counter_1|unit_counter[0]~33\,
	combout => \counter_1|unit_counter[1]~34_combout\,
	cout => \counter_1|unit_counter[1]~35\);

-- Location: FF_X22_Y10_N3
\counter_1|unit_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[1]~34_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(1));

-- Location: LCCOMB_X22_Y10_N4
\counter_1|unit_counter[2]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|unit_counter[2]~36_combout\ = (\counter_1|unit_counter\(2) & (\counter_1|unit_counter[1]~35\ $ (GND))) # (!\counter_1|unit_counter\(2) & (!\counter_1|unit_counter[1]~35\ & VCC))
-- \counter_1|unit_counter[2]~37\ = CARRY((\counter_1|unit_counter\(2) & !\counter_1|unit_counter[1]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|unit_counter\(2),
	datad => VCC,
	cin => \counter_1|unit_counter[1]~35\,
	combout => \counter_1|unit_counter[2]~36_combout\,
	cout => \counter_1|unit_counter[2]~37\);

-- Location: FF_X22_Y10_N5
\counter_1|unit_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[2]~36_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(2));

-- Location: FF_X22_Y10_N7
\counter_1|unit_counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|unit_counter[3]~38_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|unit_counter\(3));

-- Location: LCCOMB_X23_Y10_N0
\bcd_1|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_1|Mux6~0_combout\ = (\counter_1|unit_counter\(2) & ((\counter_1|unit_counter\(0) & ((\counter_1|unit_counter\(1)))) # (!\counter_1|unit_counter\(0) & (\counter_1|unit_counter\(3) & !\counter_1|unit_counter\(1))))) # (!\counter_1|unit_counter\(2) & 
-- (((!\counter_1|unit_counter\(3) & !\counter_1|unit_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000001000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(0),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(2),
	datad => \counter_1|unit_counter\(1),
	combout => \bcd_1|Mux6~0_combout\);

-- Location: FF_X23_Y10_N1
\bcd_1|seven_o[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_1|Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_1|seven_o\(0));

-- Location: LCCOMB_X24_Y9_N0
\counter_1|tens_counter[0]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[0]~32_combout\ = \counter_1|tens_counter\(0) $ (VCC)
-- \counter_1|tens_counter[0]~33\ = CARRY(\counter_1|tens_counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(0),
	datad => VCC,
	combout => \counter_1|tens_counter[0]~32_combout\,
	cout => \counter_1|tens_counter[0]~33\);

-- Location: LCCOMB_X24_Y9_N2
\counter_1|tens_counter[1]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[1]~34_combout\ = (\counter_1|tens_counter\(1) & (!\counter_1|tens_counter[0]~33\)) # (!\counter_1|tens_counter\(1) & ((\counter_1|tens_counter[0]~33\) # (GND)))
-- \counter_1|tens_counter[1]~35\ = CARRY((!\counter_1|tens_counter[0]~33\) # (!\counter_1|tens_counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(1),
	datad => VCC,
	cin => \counter_1|tens_counter[0]~33\,
	combout => \counter_1|tens_counter[1]~34_combout\,
	cout => \counter_1|tens_counter[1]~35\);

-- Location: LCCOMB_X24_Y9_N4
\counter_1|tens_counter[2]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[2]~36_combout\ = (\counter_1|tens_counter\(2) & (\counter_1|tens_counter[1]~35\ $ (GND))) # (!\counter_1|tens_counter\(2) & (!\counter_1|tens_counter[1]~35\ & VCC))
-- \counter_1|tens_counter[2]~37\ = CARRY((\counter_1|tens_counter\(2) & !\counter_1|tens_counter[1]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(2),
	datad => VCC,
	cin => \counter_1|tens_counter[1]~35\,
	combout => \counter_1|tens_counter[2]~36_combout\,
	cout => \counter_1|tens_counter[2]~37\);

-- Location: FF_X24_Y9_N5
\counter_1|tens_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[2]~36_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(2));

-- Location: LCCOMB_X24_Y9_N6
\counter_1|tens_counter[3]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[3]~38_combout\ = (\counter_1|tens_counter\(3) & (!\counter_1|tens_counter[2]~37\)) # (!\counter_1|tens_counter\(3) & ((\counter_1|tens_counter[2]~37\) # (GND)))
-- \counter_1|tens_counter[3]~39\ = CARRY((!\counter_1|tens_counter[2]~37\) # (!\counter_1|tens_counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(3),
	datad => VCC,
	cin => \counter_1|tens_counter[2]~37\,
	combout => \counter_1|tens_counter[3]~38_combout\,
	cout => \counter_1|tens_counter[3]~39\);

-- Location: FF_X25_Y9_N3
\counter_1|tens_counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|tens_counter[3]~38_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	sload => VCC,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(3));

-- Location: LCCOMB_X24_Y9_N8
\counter_1|tens_counter[4]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[4]~40_combout\ = (\counter_1|tens_counter\(4) & (\counter_1|tens_counter[3]~39\ $ (GND))) # (!\counter_1|tens_counter\(4) & (!\counter_1|tens_counter[3]~39\ & VCC))
-- \counter_1|tens_counter[4]~41\ = CARRY((\counter_1|tens_counter\(4) & !\counter_1|tens_counter[3]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(4),
	datad => VCC,
	cin => \counter_1|tens_counter[3]~39\,
	combout => \counter_1|tens_counter[4]~40_combout\,
	cout => \counter_1|tens_counter[4]~41\);

-- Location: FF_X24_Y9_N9
\counter_1|tens_counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[4]~40_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(4));

-- Location: LCCOMB_X24_Y9_N14
\counter_1|tens_counter[7]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[7]~46_combout\ = (\counter_1|tens_counter\(7) & (!\counter_1|tens_counter[6]~45\)) # (!\counter_1|tens_counter\(7) & ((\counter_1|tens_counter[6]~45\) # (GND)))
-- \counter_1|tens_counter[7]~47\ = CARRY((!\counter_1|tens_counter[6]~45\) # (!\counter_1|tens_counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(7),
	datad => VCC,
	cin => \counter_1|tens_counter[6]~45\,
	combout => \counter_1|tens_counter[7]~46_combout\,
	cout => \counter_1|tens_counter[7]~47\);

-- Location: FF_X24_Y9_N15
\counter_1|tens_counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[7]~46_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(7));

-- Location: LCCOMB_X24_Y9_N16
\counter_1|tens_counter[8]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[8]~48_combout\ = (\counter_1|tens_counter\(8) & (\counter_1|tens_counter[7]~47\ $ (GND))) # (!\counter_1|tens_counter\(8) & (!\counter_1|tens_counter[7]~47\ & VCC))
-- \counter_1|tens_counter[8]~49\ = CARRY((\counter_1|tens_counter\(8) & !\counter_1|tens_counter[7]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(8),
	datad => VCC,
	cin => \counter_1|tens_counter[7]~47\,
	combout => \counter_1|tens_counter[8]~48_combout\,
	cout => \counter_1|tens_counter[8]~49\);

-- Location: FF_X24_Y9_N17
\counter_1|tens_counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[8]~48_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(8));

-- Location: LCCOMB_X24_Y9_N18
\counter_1|tens_counter[9]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[9]~50_combout\ = (\counter_1|tens_counter\(9) & (!\counter_1|tens_counter[8]~49\)) # (!\counter_1|tens_counter\(9) & ((\counter_1|tens_counter[8]~49\) # (GND)))
-- \counter_1|tens_counter[9]~51\ = CARRY((!\counter_1|tens_counter[8]~49\) # (!\counter_1|tens_counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(9),
	datad => VCC,
	cin => \counter_1|tens_counter[8]~49\,
	combout => \counter_1|tens_counter[9]~50_combout\,
	cout => \counter_1|tens_counter[9]~51\);

-- Location: FF_X24_Y9_N19
\counter_1|tens_counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[9]~50_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(9));

-- Location: LCCOMB_X24_Y9_N20
\counter_1|tens_counter[10]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[10]~52_combout\ = (\counter_1|tens_counter\(10) & (\counter_1|tens_counter[9]~51\ $ (GND))) # (!\counter_1|tens_counter\(10) & (!\counter_1|tens_counter[9]~51\ & VCC))
-- \counter_1|tens_counter[10]~53\ = CARRY((\counter_1|tens_counter\(10) & !\counter_1|tens_counter[9]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(10),
	datad => VCC,
	cin => \counter_1|tens_counter[9]~51\,
	combout => \counter_1|tens_counter[10]~52_combout\,
	cout => \counter_1|tens_counter[10]~53\);

-- Location: FF_X24_Y9_N21
\counter_1|tens_counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[10]~52_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(10));

-- Location: LCCOMB_X24_Y9_N22
\counter_1|tens_counter[11]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[11]~54_combout\ = (\counter_1|tens_counter\(11) & (!\counter_1|tens_counter[10]~53\)) # (!\counter_1|tens_counter\(11) & ((\counter_1|tens_counter[10]~53\) # (GND)))
-- \counter_1|tens_counter[11]~55\ = CARRY((!\counter_1|tens_counter[10]~53\) # (!\counter_1|tens_counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(11),
	datad => VCC,
	cin => \counter_1|tens_counter[10]~53\,
	combout => \counter_1|tens_counter[11]~54_combout\,
	cout => \counter_1|tens_counter[11]~55\);

-- Location: LCCOMB_X24_Y9_N24
\counter_1|tens_counter[12]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[12]~56_combout\ = (\counter_1|tens_counter\(12) & (\counter_1|tens_counter[11]~55\ $ (GND))) # (!\counter_1|tens_counter\(12) & (!\counter_1|tens_counter[11]~55\ & VCC))
-- \counter_1|tens_counter[12]~57\ = CARRY((\counter_1|tens_counter\(12) & !\counter_1|tens_counter[11]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(12),
	datad => VCC,
	cin => \counter_1|tens_counter[11]~55\,
	combout => \counter_1|tens_counter[12]~56_combout\,
	cout => \counter_1|tens_counter[12]~57\);

-- Location: FF_X24_Y9_N25
\counter_1|tens_counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[12]~56_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(12));

-- Location: LCCOMB_X24_Y9_N26
\counter_1|tens_counter[13]~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[13]~58_combout\ = (\counter_1|tens_counter\(13) & (!\counter_1|tens_counter[12]~57\)) # (!\counter_1|tens_counter\(13) & ((\counter_1|tens_counter[12]~57\) # (GND)))
-- \counter_1|tens_counter[13]~59\ = CARRY((!\counter_1|tens_counter[12]~57\) # (!\counter_1|tens_counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(13),
	datad => VCC,
	cin => \counter_1|tens_counter[12]~57\,
	combout => \counter_1|tens_counter[13]~58_combout\,
	cout => \counter_1|tens_counter[13]~59\);

-- Location: LCCOMB_X24_Y9_N28
\counter_1|tens_counter[14]~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[14]~60_combout\ = (\counter_1|tens_counter\(14) & (\counter_1|tens_counter[13]~59\ $ (GND))) # (!\counter_1|tens_counter\(14) & (!\counter_1|tens_counter[13]~59\ & VCC))
-- \counter_1|tens_counter[14]~61\ = CARRY((\counter_1|tens_counter\(14) & !\counter_1|tens_counter[13]~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(14),
	datad => VCC,
	cin => \counter_1|tens_counter[13]~59\,
	combout => \counter_1|tens_counter[14]~60_combout\,
	cout => \counter_1|tens_counter[14]~61\);

-- Location: FF_X24_Y9_N29
\counter_1|tens_counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[14]~60_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(14));

-- Location: LCCOMB_X24_Y9_N30
\counter_1|tens_counter[15]~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[15]~62_combout\ = (\counter_1|tens_counter\(15) & (!\counter_1|tens_counter[14]~61\)) # (!\counter_1|tens_counter\(15) & ((\counter_1|tens_counter[14]~61\) # (GND)))
-- \counter_1|tens_counter[15]~63\ = CARRY((!\counter_1|tens_counter[14]~61\) # (!\counter_1|tens_counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(15),
	datad => VCC,
	cin => \counter_1|tens_counter[14]~61\,
	combout => \counter_1|tens_counter[15]~62_combout\,
	cout => \counter_1|tens_counter[15]~63\);

-- Location: LCCOMB_X24_Y8_N0
\counter_1|tens_counter[16]~64\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[16]~64_combout\ = (\counter_1|tens_counter\(16) & (\counter_1|tens_counter[15]~63\ $ (GND))) # (!\counter_1|tens_counter\(16) & (!\counter_1|tens_counter[15]~63\ & VCC))
-- \counter_1|tens_counter[16]~65\ = CARRY((\counter_1|tens_counter\(16) & !\counter_1|tens_counter[15]~63\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(16),
	datad => VCC,
	cin => \counter_1|tens_counter[15]~63\,
	combout => \counter_1|tens_counter[16]~64_combout\,
	cout => \counter_1|tens_counter[16]~65\);

-- Location: FF_X23_Y8_N5
\counter_1|tens_counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|tens_counter[16]~64_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	sload => VCC,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(16));

-- Location: LCCOMB_X24_Y8_N4
\counter_1|tens_counter[18]~68\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[18]~68_combout\ = (\counter_1|tens_counter\(18) & (\counter_1|tens_counter[17]~67\ $ (GND))) # (!\counter_1|tens_counter\(18) & (!\counter_1|tens_counter[17]~67\ & VCC))
-- \counter_1|tens_counter[18]~69\ = CARRY((\counter_1|tens_counter\(18) & !\counter_1|tens_counter[17]~67\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(18),
	datad => VCC,
	cin => \counter_1|tens_counter[17]~67\,
	combout => \counter_1|tens_counter[18]~68_combout\,
	cout => \counter_1|tens_counter[18]~69\);

-- Location: FF_X23_Y8_N25
\counter_1|tens_counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|tens_counter[18]~68_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	sload => VCC,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(18));

-- Location: LCCOMB_X24_Y8_N6
\counter_1|tens_counter[19]~70\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[19]~70_combout\ = (\counter_1|tens_counter\(19) & (!\counter_1|tens_counter[18]~69\)) # (!\counter_1|tens_counter\(19) & ((\counter_1|tens_counter[18]~69\) # (GND)))
-- \counter_1|tens_counter[19]~71\ = CARRY((!\counter_1|tens_counter[18]~69\) # (!\counter_1|tens_counter\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(19),
	datad => VCC,
	cin => \counter_1|tens_counter[18]~69\,
	combout => \counter_1|tens_counter[19]~70_combout\,
	cout => \counter_1|tens_counter[19]~71\);

-- Location: FF_X23_Y8_N23
\counter_1|tens_counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|tens_counter[19]~70_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	sload => VCC,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(19));

-- Location: LCCOMB_X24_Y8_N8
\counter_1|tens_counter[20]~72\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[20]~72_combout\ = (\counter_1|tens_counter\(20) & (\counter_1|tens_counter[19]~71\ $ (GND))) # (!\counter_1|tens_counter\(20) & (!\counter_1|tens_counter[19]~71\ & VCC))
-- \counter_1|tens_counter[20]~73\ = CARRY((\counter_1|tens_counter\(20) & !\counter_1|tens_counter[19]~71\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(20),
	datad => VCC,
	cin => \counter_1|tens_counter[19]~71\,
	combout => \counter_1|tens_counter[20]~72_combout\,
	cout => \counter_1|tens_counter[20]~73\);

-- Location: FF_X24_Y8_N9
\counter_1|tens_counter[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[20]~72_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(20));

-- Location: LCCOMB_X24_Y8_N14
\counter_1|tens_counter[23]~78\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[23]~78_combout\ = (\counter_1|tens_counter\(23) & (!\counter_1|tens_counter[22]~77\)) # (!\counter_1|tens_counter\(23) & ((\counter_1|tens_counter[22]~77\) # (GND)))
-- \counter_1|tens_counter[23]~79\ = CARRY((!\counter_1|tens_counter[22]~77\) # (!\counter_1|tens_counter\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(23),
	datad => VCC,
	cin => \counter_1|tens_counter[22]~77\,
	combout => \counter_1|tens_counter[23]~78_combout\,
	cout => \counter_1|tens_counter[23]~79\);

-- Location: FF_X24_Y8_N15
\counter_1|tens_counter[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[23]~78_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(23));

-- Location: LCCOMB_X24_Y8_N16
\counter_1|tens_counter[24]~80\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[24]~80_combout\ = (\counter_1|tens_counter\(24) & (\counter_1|tens_counter[23]~79\ $ (GND))) # (!\counter_1|tens_counter\(24) & (!\counter_1|tens_counter[23]~79\ & VCC))
-- \counter_1|tens_counter[24]~81\ = CARRY((\counter_1|tens_counter\(24) & !\counter_1|tens_counter[23]~79\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(24),
	datad => VCC,
	cin => \counter_1|tens_counter[23]~79\,
	combout => \counter_1|tens_counter[24]~80_combout\,
	cout => \counter_1|tens_counter[24]~81\);

-- Location: FF_X24_Y8_N17
\counter_1|tens_counter[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[24]~80_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(24));

-- Location: LCCOMB_X24_Y8_N18
\counter_1|tens_counter[25]~82\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[25]~82_combout\ = (\counter_1|tens_counter\(25) & (!\counter_1|tens_counter[24]~81\)) # (!\counter_1|tens_counter\(25) & ((\counter_1|tens_counter[24]~81\) # (GND)))
-- \counter_1|tens_counter[25]~83\ = CARRY((!\counter_1|tens_counter[24]~81\) # (!\counter_1|tens_counter\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(25),
	datad => VCC,
	cin => \counter_1|tens_counter[24]~81\,
	combout => \counter_1|tens_counter[25]~82_combout\,
	cout => \counter_1|tens_counter[25]~83\);

-- Location: FF_X24_Y8_N19
\counter_1|tens_counter[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[25]~82_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(25));

-- Location: LCCOMB_X24_Y8_N20
\counter_1|tens_counter[26]~84\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[26]~84_combout\ = (\counter_1|tens_counter\(26) & (\counter_1|tens_counter[25]~83\ $ (GND))) # (!\counter_1|tens_counter\(26) & (!\counter_1|tens_counter[25]~83\ & VCC))
-- \counter_1|tens_counter[26]~85\ = CARRY((\counter_1|tens_counter\(26) & !\counter_1|tens_counter[25]~83\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(26),
	datad => VCC,
	cin => \counter_1|tens_counter[25]~83\,
	combout => \counter_1|tens_counter[26]~84_combout\,
	cout => \counter_1|tens_counter[26]~85\);

-- Location: FF_X24_Y8_N21
\counter_1|tens_counter[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[26]~84_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(26));

-- Location: LCCOMB_X24_Y8_N22
\counter_1|tens_counter[27]~86\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[27]~86_combout\ = (\counter_1|tens_counter\(27) & (!\counter_1|tens_counter[26]~85\)) # (!\counter_1|tens_counter\(27) & ((\counter_1|tens_counter[26]~85\) # (GND)))
-- \counter_1|tens_counter[27]~87\ = CARRY((!\counter_1|tens_counter[26]~85\) # (!\counter_1|tens_counter\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(27),
	datad => VCC,
	cin => \counter_1|tens_counter[26]~85\,
	combout => \counter_1|tens_counter[27]~86_combout\,
	cout => \counter_1|tens_counter[27]~87\);

-- Location: LCCOMB_X24_Y8_N24
\counter_1|tens_counter[28]~88\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[28]~88_combout\ = (\counter_1|tens_counter\(28) & (\counter_1|tens_counter[27]~87\ $ (GND))) # (!\counter_1|tens_counter\(28) & (!\counter_1|tens_counter[27]~87\ & VCC))
-- \counter_1|tens_counter[28]~89\ = CARRY((\counter_1|tens_counter\(28) & !\counter_1|tens_counter[27]~87\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(28),
	datad => VCC,
	cin => \counter_1|tens_counter[27]~87\,
	combout => \counter_1|tens_counter[28]~88_combout\,
	cout => \counter_1|tens_counter[28]~89\);

-- Location: FF_X24_Y8_N25
\counter_1|tens_counter[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[28]~88_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(28));

-- Location: LCCOMB_X24_Y8_N28
\counter_1|tens_counter[30]~92\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[30]~92_combout\ = (\counter_1|tens_counter\(30) & (\counter_1|tens_counter[29]~91\ $ (GND))) # (!\counter_1|tens_counter\(30) & (!\counter_1|tens_counter[29]~91\ & VCC))
-- \counter_1|tens_counter[30]~93\ = CARRY((\counter_1|tens_counter\(30) & !\counter_1|tens_counter[29]~91\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|tens_counter\(30),
	datad => VCC,
	cin => \counter_1|tens_counter[29]~91\,
	combout => \counter_1|tens_counter[30]~92_combout\,
	cout => \counter_1|tens_counter[30]~93\);

-- Location: FF_X24_Y8_N29
\counter_1|tens_counter[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[30]~92_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(30));

-- Location: LCCOMB_X24_Y8_N30
\counter_1|tens_counter[31]~94\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|tens_counter[31]~94_combout\ = \counter_1|tens_counter\(31) $ (\counter_1|tens_counter[30]~93\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(31),
	cin => \counter_1|tens_counter[30]~93\,
	combout => \counter_1|tens_counter[31]~94_combout\);

-- Location: FF_X24_Y8_N31
\counter_1|tens_counter[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[31]~94_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(31));

-- Location: FF_X24_Y9_N27
\counter_1|tens_counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[13]~58_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(13));

-- Location: FF_X24_Y9_N31
\counter_1|tens_counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[15]~62_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(15));

-- Location: LCCOMB_X24_Y11_N20
\counter_1|LessThan1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~3_combout\ = (!\counter_1|tens_counter\(12) & (!\counter_1|tens_counter\(13) & (!\counter_1|tens_counter\(15) & !\counter_1|tens_counter\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(12),
	datab => \counter_1|tens_counter\(13),
	datac => \counter_1|tens_counter\(15),
	datad => \counter_1|tens_counter\(14),
	combout => \counter_1|LessThan1~3_combout\);

-- Location: FF_X24_Y9_N23
\counter_1|tens_counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[11]~54_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(11));

-- Location: LCCOMB_X25_Y9_N6
\counter_1|LessThan1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~2_combout\ = (!\counter_1|tens_counter\(8) & (!\counter_1|tens_counter\(11) & (!\counter_1|tens_counter\(10) & !\counter_1|tens_counter\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(8),
	datab => \counter_1|tens_counter\(11),
	datac => \counter_1|tens_counter\(10),
	datad => \counter_1|tens_counter\(9),
	combout => \counter_1|LessThan1~2_combout\);

-- Location: LCCOMB_X25_Y9_N2
\counter_1|LessThan1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~0_combout\ = ((!\counter_1|tens_counter\(0) & (!\counter_1|tens_counter\(2) & !\counter_1|tens_counter\(1)))) # (!\counter_1|tens_counter\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(0),
	datab => \counter_1|tens_counter\(2),
	datac => \counter_1|tens_counter\(3),
	datad => \counter_1|tens_counter\(1),
	combout => \counter_1|LessThan1~0_combout\);

-- Location: LCCOMB_X24_Y11_N14
\counter_1|LessThan1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~4_combout\ = (\counter_1|LessThan1~1_combout\ & (\counter_1|LessThan1~3_combout\ & (\counter_1|LessThan1~2_combout\ & \counter_1|LessThan1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|LessThan1~1_combout\,
	datab => \counter_1|LessThan1~3_combout\,
	datac => \counter_1|LessThan1~2_combout\,
	datad => \counter_1|LessThan1~0_combout\,
	combout => \counter_1|LessThan1~4_combout\);

-- Location: FF_X24_Y8_N23
\counter_1|tens_counter[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[27]~86_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(27));

-- Location: LCCOMB_X25_Y8_N0
\counter_1|LessThan1~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~8_combout\ = (!\counter_1|tens_counter\(24) & (!\counter_1|tens_counter\(26) & (!\counter_1|tens_counter\(27) & !\counter_1|tens_counter\(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(24),
	datab => \counter_1|tens_counter\(26),
	datac => \counter_1|tens_counter\(27),
	datad => \counter_1|tens_counter\(25),
	combout => \counter_1|LessThan1~8_combout\);

-- Location: LCCOMB_X25_Y8_N6
\counter_1|LessThan1~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~9_combout\ = (!\counter_1|tens_counter\(29) & (!\counter_1|tens_counter\(30) & (!\counter_1|tens_counter\(28) & \counter_1|LessThan1~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(29),
	datab => \counter_1|tens_counter\(30),
	datac => \counter_1|tens_counter\(28),
	datad => \counter_1|LessThan1~8_combout\,
	combout => \counter_1|LessThan1~9_combout\);

-- Location: LCCOMB_X24_Y11_N28
\counter_1|LessThan1~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan1~10_combout\ = (!\counter_1|tens_counter\(31) & (((!\counter_1|LessThan1~9_combout\) # (!\counter_1|LessThan1~4_combout\)) # (!\counter_1|LessThan1~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|LessThan1~7_combout\,
	datab => \counter_1|tens_counter\(31),
	datac => \counter_1|LessThan1~4_combout\,
	datad => \counter_1|LessThan1~9_combout\,
	combout => \counter_1|LessThan1~10_combout\);

-- Location: FF_X24_Y9_N1
\counter_1|tens_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|tens_counter[0]~32_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(0));

-- Location: FF_X25_Y9_N21
\counter_1|tens_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|tens_counter[1]~34_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan1~10_combout\,
	sload => VCC,
	ena => \counter_1|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|tens_counter\(1));

-- Location: LCCOMB_X25_Y9_N16
\bcd_2|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_2|Mux6~0_combout\ = (\counter_1|tens_counter\(1) & (\counter_1|tens_counter\(0) & (\counter_1|tens_counter\(2)))) # (!\counter_1|tens_counter\(1) & ((\counter_1|tens_counter\(2) & (!\counter_1|tens_counter\(0) & \counter_1|tens_counter\(3))) # 
-- (!\counter_1|tens_counter\(2) & ((!\counter_1|tens_counter\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(0),
	datab => \counter_1|tens_counter\(1),
	datac => \counter_1|tens_counter\(2),
	datad => \counter_1|tens_counter\(3),
	combout => \bcd_2|Mux6~0_combout\);

-- Location: FF_X25_Y9_N17
\bcd_2|seven_o[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_2|Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_2|seven_o\(0));

-- Location: LCCOMB_X23_Y13_N0
\counter_1|hundred_counter[0]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[0]~32_combout\ = \counter_1|hundred_counter\(0) $ (VCC)
-- \counter_1|hundred_counter[0]~33\ = CARRY(\counter_1|hundred_counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(0),
	datad => VCC,
	combout => \counter_1|hundred_counter[0]~32_combout\,
	cout => \counter_1|hundred_counter[0]~33\);

-- Location: LCCOMB_X23_Y13_N6
\counter_1|hundred_counter[3]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[3]~39_combout\ = (\counter_1|hundred_counter\(3) & (!\counter_1|hundred_counter[2]~38\)) # (!\counter_1|hundred_counter\(3) & ((\counter_1|hundred_counter[2]~38\) # (GND)))
-- \counter_1|hundred_counter[3]~40\ = CARRY((!\counter_1|hundred_counter[2]~38\) # (!\counter_1|hundred_counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(3),
	datad => VCC,
	cin => \counter_1|hundred_counter[2]~38\,
	combout => \counter_1|hundred_counter[3]~39_combout\,
	cout => \counter_1|hundred_counter[3]~40\);

-- Location: LCCOMB_X23_Y13_N8
\counter_1|hundred_counter[4]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[4]~41_combout\ = (\counter_1|hundred_counter\(4) & (\counter_1|hundred_counter[3]~40\ $ (GND))) # (!\counter_1|hundred_counter\(4) & (!\counter_1|hundred_counter[3]~40\ & VCC))
-- \counter_1|hundred_counter[4]~42\ = CARRY((\counter_1|hundred_counter\(4) & !\counter_1|hundred_counter[3]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(4),
	datad => VCC,
	cin => \counter_1|hundred_counter[3]~40\,
	combout => \counter_1|hundred_counter[4]~41_combout\,
	cout => \counter_1|hundred_counter[4]~42\);

-- Location: LCCOMB_X24_Y11_N12
\counter_1|hundred_counter[24]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[24]~34_combout\ = (\counter_1|LessThan0~10_combout\ & \counter_1|LessThan1~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|LessThan0~10_combout\,
	datad => \counter_1|LessThan1~10_combout\,
	combout => \counter_1|hundred_counter[24]~34_combout\);

-- Location: FF_X23_Y13_N9
\counter_1|hundred_counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[4]~41_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(4));

-- Location: LCCOMB_X23_Y13_N14
\counter_1|hundred_counter[7]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[7]~47_combout\ = (\counter_1|hundred_counter\(7) & (!\counter_1|hundred_counter[6]~46\)) # (!\counter_1|hundred_counter\(7) & ((\counter_1|hundred_counter[6]~46\) # (GND)))
-- \counter_1|hundred_counter[7]~48\ = CARRY((!\counter_1|hundred_counter[6]~46\) # (!\counter_1|hundred_counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(7),
	datad => VCC,
	cin => \counter_1|hundred_counter[6]~46\,
	combout => \counter_1|hundred_counter[7]~47_combout\,
	cout => \counter_1|hundred_counter[7]~48\);

-- Location: FF_X23_Y13_N15
\counter_1|hundred_counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[7]~47_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(7));

-- Location: LCCOMB_X23_Y13_N16
\counter_1|hundred_counter[8]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[8]~49_combout\ = (\counter_1|hundred_counter\(8) & (\counter_1|hundred_counter[7]~48\ $ (GND))) # (!\counter_1|hundred_counter\(8) & (!\counter_1|hundred_counter[7]~48\ & VCC))
-- \counter_1|hundred_counter[8]~50\ = CARRY((\counter_1|hundred_counter\(8) & !\counter_1|hundred_counter[7]~48\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(8),
	datad => VCC,
	cin => \counter_1|hundred_counter[7]~48\,
	combout => \counter_1|hundred_counter[8]~49_combout\,
	cout => \counter_1|hundred_counter[8]~50\);

-- Location: FF_X23_Y13_N17
\counter_1|hundred_counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[8]~49_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(8));

-- Location: LCCOMB_X23_Y13_N18
\counter_1|hundred_counter[9]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[9]~51_combout\ = (\counter_1|hundred_counter\(9) & (!\counter_1|hundred_counter[8]~50\)) # (!\counter_1|hundred_counter\(9) & ((\counter_1|hundred_counter[8]~50\) # (GND)))
-- \counter_1|hundred_counter[9]~52\ = CARRY((!\counter_1|hundred_counter[8]~50\) # (!\counter_1|hundred_counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(9),
	datad => VCC,
	cin => \counter_1|hundred_counter[8]~50\,
	combout => \counter_1|hundred_counter[9]~51_combout\,
	cout => \counter_1|hundred_counter[9]~52\);

-- Location: FF_X23_Y13_N19
\counter_1|hundred_counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[9]~51_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(9));

-- Location: LCCOMB_X23_Y13_N20
\counter_1|hundred_counter[10]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[10]~53_combout\ = (\counter_1|hundred_counter\(10) & (\counter_1|hundred_counter[9]~52\ $ (GND))) # (!\counter_1|hundred_counter\(10) & (!\counter_1|hundred_counter[9]~52\ & VCC))
-- \counter_1|hundred_counter[10]~54\ = CARRY((\counter_1|hundred_counter\(10) & !\counter_1|hundred_counter[9]~52\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(10),
	datad => VCC,
	cin => \counter_1|hundred_counter[9]~52\,
	combout => \counter_1|hundred_counter[10]~53_combout\,
	cout => \counter_1|hundred_counter[10]~54\);

-- Location: FF_X23_Y13_N21
\counter_1|hundred_counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[10]~53_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(10));

-- Location: LCCOMB_X23_Y13_N22
\counter_1|hundred_counter[11]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[11]~55_combout\ = (\counter_1|hundred_counter\(11) & (!\counter_1|hundred_counter[10]~54\)) # (!\counter_1|hundred_counter\(11) & ((\counter_1|hundred_counter[10]~54\) # (GND)))
-- \counter_1|hundred_counter[11]~56\ = CARRY((!\counter_1|hundred_counter[10]~54\) # (!\counter_1|hundred_counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(11),
	datad => VCC,
	cin => \counter_1|hundred_counter[10]~54\,
	combout => \counter_1|hundred_counter[11]~55_combout\,
	cout => \counter_1|hundred_counter[11]~56\);

-- Location: LCCOMB_X23_Y13_N24
\counter_1|hundred_counter[12]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[12]~57_combout\ = (\counter_1|hundred_counter\(12) & (\counter_1|hundred_counter[11]~56\ $ (GND))) # (!\counter_1|hundred_counter\(12) & (!\counter_1|hundred_counter[11]~56\ & VCC))
-- \counter_1|hundred_counter[12]~58\ = CARRY((\counter_1|hundred_counter\(12) & !\counter_1|hundred_counter[11]~56\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(12),
	datad => VCC,
	cin => \counter_1|hundred_counter[11]~56\,
	combout => \counter_1|hundred_counter[12]~57_combout\,
	cout => \counter_1|hundred_counter[12]~58\);

-- Location: FF_X23_Y13_N25
\counter_1|hundred_counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[12]~57_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(12));

-- Location: LCCOMB_X23_Y13_N28
\counter_1|hundred_counter[14]~61\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[14]~61_combout\ = (\counter_1|hundred_counter\(14) & (\counter_1|hundred_counter[13]~60\ $ (GND))) # (!\counter_1|hundred_counter\(14) & (!\counter_1|hundred_counter[13]~60\ & VCC))
-- \counter_1|hundred_counter[14]~62\ = CARRY((\counter_1|hundred_counter\(14) & !\counter_1|hundred_counter[13]~60\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(14),
	datad => VCC,
	cin => \counter_1|hundred_counter[13]~60\,
	combout => \counter_1|hundred_counter[14]~61_combout\,
	cout => \counter_1|hundred_counter[14]~62\);

-- Location: FF_X23_Y13_N29
\counter_1|hundred_counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[14]~61_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(14));

-- Location: LCCOMB_X23_Y13_N30
\counter_1|hundred_counter[15]~63\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[15]~63_combout\ = (\counter_1|hundred_counter\(15) & (!\counter_1|hundred_counter[14]~62\)) # (!\counter_1|hundred_counter\(15) & ((\counter_1|hundred_counter[14]~62\) # (GND)))
-- \counter_1|hundred_counter[15]~64\ = CARRY((!\counter_1|hundred_counter[14]~62\) # (!\counter_1|hundred_counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(15),
	datad => VCC,
	cin => \counter_1|hundred_counter[14]~62\,
	combout => \counter_1|hundred_counter[15]~63_combout\,
	cout => \counter_1|hundred_counter[15]~64\);

-- Location: LCCOMB_X23_Y12_N0
\counter_1|hundred_counter[16]~65\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[16]~65_combout\ = (\counter_1|hundred_counter\(16) & (\counter_1|hundred_counter[15]~64\ $ (GND))) # (!\counter_1|hundred_counter\(16) & (!\counter_1|hundred_counter[15]~64\ & VCC))
-- \counter_1|hundred_counter[16]~66\ = CARRY((\counter_1|hundred_counter\(16) & !\counter_1|hundred_counter[15]~64\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(16),
	datad => VCC,
	cin => \counter_1|hundred_counter[15]~64\,
	combout => \counter_1|hundred_counter[16]~65_combout\,
	cout => \counter_1|hundred_counter[16]~66\);

-- Location: FF_X23_Y12_N1
\counter_1|hundred_counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[16]~65_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(16));

-- Location: LCCOMB_X23_Y12_N2
\counter_1|hundred_counter[17]~67\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[17]~67_combout\ = (\counter_1|hundred_counter\(17) & (!\counter_1|hundred_counter[16]~66\)) # (!\counter_1|hundred_counter\(17) & ((\counter_1|hundred_counter[16]~66\) # (GND)))
-- \counter_1|hundred_counter[17]~68\ = CARRY((!\counter_1|hundred_counter[16]~66\) # (!\counter_1|hundred_counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(17),
	datad => VCC,
	cin => \counter_1|hundred_counter[16]~66\,
	combout => \counter_1|hundred_counter[17]~67_combout\,
	cout => \counter_1|hundred_counter[17]~68\);

-- Location: FF_X23_Y12_N3
\counter_1|hundred_counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[17]~67_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(17));

-- Location: LCCOMB_X23_Y12_N4
\counter_1|hundred_counter[18]~69\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[18]~69_combout\ = (\counter_1|hundred_counter\(18) & (\counter_1|hundred_counter[17]~68\ $ (GND))) # (!\counter_1|hundred_counter\(18) & (!\counter_1|hundred_counter[17]~68\ & VCC))
-- \counter_1|hundred_counter[18]~70\ = CARRY((\counter_1|hundred_counter\(18) & !\counter_1|hundred_counter[17]~68\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(18),
	datad => VCC,
	cin => \counter_1|hundred_counter[17]~68\,
	combout => \counter_1|hundred_counter[18]~69_combout\,
	cout => \counter_1|hundred_counter[18]~70\);

-- Location: FF_X23_Y12_N5
\counter_1|hundred_counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[18]~69_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(18));

-- Location: LCCOMB_X23_Y12_N8
\counter_1|hundred_counter[20]~73\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[20]~73_combout\ = (\counter_1|hundred_counter\(20) & (\counter_1|hundred_counter[19]~72\ $ (GND))) # (!\counter_1|hundred_counter\(20) & (!\counter_1|hundred_counter[19]~72\ & VCC))
-- \counter_1|hundred_counter[20]~74\ = CARRY((\counter_1|hundred_counter\(20) & !\counter_1|hundred_counter[19]~72\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(20),
	datad => VCC,
	cin => \counter_1|hundred_counter[19]~72\,
	combout => \counter_1|hundred_counter[20]~73_combout\,
	cout => \counter_1|hundred_counter[20]~74\);

-- Location: FF_X23_Y12_N9
\counter_1|hundred_counter[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[20]~73_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(20));

-- Location: LCCOMB_X23_Y12_N14
\counter_1|hundred_counter[23]~79\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[23]~79_combout\ = (\counter_1|hundred_counter\(23) & (!\counter_1|hundred_counter[22]~78\)) # (!\counter_1|hundred_counter\(23) & ((\counter_1|hundred_counter[22]~78\) # (GND)))
-- \counter_1|hundred_counter[23]~80\ = CARRY((!\counter_1|hundred_counter[22]~78\) # (!\counter_1|hundred_counter\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(23),
	datad => VCC,
	cin => \counter_1|hundred_counter[22]~78\,
	combout => \counter_1|hundred_counter[23]~79_combout\,
	cout => \counter_1|hundred_counter[23]~80\);

-- Location: FF_X23_Y12_N15
\counter_1|hundred_counter[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[23]~79_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(23));

-- Location: LCCOMB_X23_Y12_N16
\counter_1|hundred_counter[24]~81\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[24]~81_combout\ = (\counter_1|hundred_counter\(24) & (\counter_1|hundred_counter[23]~80\ $ (GND))) # (!\counter_1|hundred_counter\(24) & (!\counter_1|hundred_counter[23]~80\ & VCC))
-- \counter_1|hundred_counter[24]~82\ = CARRY((\counter_1|hundred_counter\(24) & !\counter_1|hundred_counter[23]~80\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(24),
	datad => VCC,
	cin => \counter_1|hundred_counter[23]~80\,
	combout => \counter_1|hundred_counter[24]~81_combout\,
	cout => \counter_1|hundred_counter[24]~82\);

-- Location: FF_X23_Y12_N17
\counter_1|hundred_counter[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[24]~81_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(24));

-- Location: LCCOMB_X23_Y12_N18
\counter_1|hundred_counter[25]~83\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[25]~83_combout\ = (\counter_1|hundred_counter\(25) & (!\counter_1|hundred_counter[24]~82\)) # (!\counter_1|hundred_counter\(25) & ((\counter_1|hundred_counter[24]~82\) # (GND)))
-- \counter_1|hundred_counter[25]~84\ = CARRY((!\counter_1|hundred_counter[24]~82\) # (!\counter_1|hundred_counter\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(25),
	datad => VCC,
	cin => \counter_1|hundred_counter[24]~82\,
	combout => \counter_1|hundred_counter[25]~83_combout\,
	cout => \counter_1|hundred_counter[25]~84\);

-- Location: LCCOMB_X23_Y12_N22
\counter_1|hundred_counter[27]~87\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[27]~87_combout\ = (\counter_1|hundred_counter\(27) & (!\counter_1|hundred_counter[26]~86\)) # (!\counter_1|hundred_counter\(27) & ((\counter_1|hundred_counter[26]~86\) # (GND)))
-- \counter_1|hundred_counter[27]~88\ = CARRY((!\counter_1|hundred_counter[26]~86\) # (!\counter_1|hundred_counter\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(27),
	datad => VCC,
	cin => \counter_1|hundred_counter[26]~86\,
	combout => \counter_1|hundred_counter[27]~87_combout\,
	cout => \counter_1|hundred_counter[27]~88\);

-- Location: LCCOMB_X23_Y12_N24
\counter_1|hundred_counter[28]~89\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[28]~89_combout\ = (\counter_1|hundred_counter\(28) & (\counter_1|hundred_counter[27]~88\ $ (GND))) # (!\counter_1|hundred_counter\(28) & (!\counter_1|hundred_counter[27]~88\ & VCC))
-- \counter_1|hundred_counter[28]~90\ = CARRY((\counter_1|hundred_counter\(28) & !\counter_1|hundred_counter[27]~88\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(28),
	datad => VCC,
	cin => \counter_1|hundred_counter[27]~88\,
	combout => \counter_1|hundred_counter[28]~89_combout\,
	cout => \counter_1|hundred_counter[28]~90\);

-- Location: FF_X23_Y12_N25
\counter_1|hundred_counter[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[28]~89_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(28));

-- Location: LCCOMB_X23_Y12_N28
\counter_1|hundred_counter[30]~93\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[30]~93_combout\ = (\counter_1|hundred_counter\(30) & (\counter_1|hundred_counter[29]~92\ $ (GND))) # (!\counter_1|hundred_counter\(30) & (!\counter_1|hundred_counter[29]~92\ & VCC))
-- \counter_1|hundred_counter[30]~94\ = CARRY((\counter_1|hundred_counter\(30) & !\counter_1|hundred_counter[29]~92\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(30),
	datad => VCC,
	cin => \counter_1|hundred_counter[29]~92\,
	combout => \counter_1|hundred_counter[30]~93_combout\,
	cout => \counter_1|hundred_counter[30]~94\);

-- Location: FF_X23_Y12_N29
\counter_1|hundred_counter[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[30]~93_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(30));

-- Location: LCCOMB_X23_Y12_N30
\counter_1|hundred_counter[31]~95\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[31]~95_combout\ = \counter_1|hundred_counter\(31) $ (\counter_1|hundred_counter[30]~94\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(31),
	cin => \counter_1|hundred_counter[30]~94\,
	combout => \counter_1|hundred_counter[31]~95_combout\);

-- Location: FF_X23_Y12_N31
\counter_1|hundred_counter[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[31]~95_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(31));

-- Location: LCCOMB_X24_Y13_N20
\counter_1|LessThan2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~0_combout\ = ((!\counter_1|hundred_counter\(0) & (!\counter_1|hundred_counter\(2) & !\counter_1|hundred_counter\(1)))) # (!\counter_1|hundred_counter\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(0),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(2),
	datad => \counter_1|hundred_counter\(1),
	combout => \counter_1|LessThan2~0_combout\);

-- Location: FF_X23_Y13_N23
\counter_1|hundred_counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[11]~55_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(11));

-- Location: LCCOMB_X24_Y13_N2
\counter_1|LessThan2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~2_combout\ = (!\counter_1|hundred_counter\(8) & (!\counter_1|hundred_counter\(11) & (!\counter_1|hundred_counter\(10) & !\counter_1|hundred_counter\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(8),
	datab => \counter_1|hundred_counter\(11),
	datac => \counter_1|hundred_counter\(10),
	datad => \counter_1|hundred_counter\(9),
	combout => \counter_1|LessThan2~2_combout\);

-- Location: FF_X23_Y13_N31
\counter_1|hundred_counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[15]~63_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(15));

-- Location: LCCOMB_X24_Y13_N12
\counter_1|LessThan2~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~3_combout\ = (!\counter_1|hundred_counter\(13) & (!\counter_1|hundred_counter\(15) & (!\counter_1|hundred_counter\(14) & !\counter_1|hundred_counter\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(13),
	datab => \counter_1|hundred_counter\(15),
	datac => \counter_1|hundred_counter\(14),
	datad => \counter_1|hundred_counter\(12),
	combout => \counter_1|LessThan2~3_combout\);

-- Location: LCCOMB_X24_Y11_N4
\counter_1|LessThan2~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~4_combout\ = (\counter_1|LessThan2~1_combout\ & (\counter_1|LessThan2~0_combout\ & (\counter_1|LessThan2~2_combout\ & \counter_1|LessThan2~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|LessThan2~1_combout\,
	datab => \counter_1|LessThan2~0_combout\,
	datac => \counter_1|LessThan2~2_combout\,
	datad => \counter_1|LessThan2~3_combout\,
	combout => \counter_1|LessThan2~4_combout\);

-- Location: FF_X24_Y12_N5
\counter_1|hundred_counter[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	asdata => \counter_1|hundred_counter[25]~83_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	sload => VCC,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(25));

-- Location: FF_X23_Y12_N23
\counter_1|hundred_counter[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[27]~87_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(27));

-- Location: LCCOMB_X24_Y12_N12
\counter_1|LessThan2~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~8_combout\ = (!\counter_1|hundred_counter\(26) & (!\counter_1|hundred_counter\(25) & (!\counter_1|hundred_counter\(24) & !\counter_1|hundred_counter\(27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(26),
	datab => \counter_1|hundred_counter\(25),
	datac => \counter_1|hundred_counter\(24),
	datad => \counter_1|hundred_counter\(27),
	combout => \counter_1|LessThan2~8_combout\);

-- Location: LCCOMB_X24_Y12_N18
\counter_1|LessThan2~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~9_combout\ = (!\counter_1|hundred_counter\(29) & (!\counter_1|hundred_counter\(30) & (!\counter_1|hundred_counter\(28) & \counter_1|LessThan2~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(29),
	datab => \counter_1|hundred_counter\(30),
	datac => \counter_1|hundred_counter\(28),
	datad => \counter_1|LessThan2~8_combout\,
	combout => \counter_1|LessThan2~9_combout\);

-- Location: LCCOMB_X24_Y11_N26
\counter_1|LessThan2~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan2~10_combout\ = (!\counter_1|hundred_counter\(31) & (((!\counter_1|LessThan2~9_combout\) # (!\counter_1|LessThan2~4_combout\)) # (!\counter_1|LessThan2~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|LessThan2~7_combout\,
	datab => \counter_1|hundred_counter\(31),
	datac => \counter_1|LessThan2~4_combout\,
	datad => \counter_1|LessThan2~9_combout\,
	combout => \counter_1|LessThan2~10_combout\);

-- Location: FF_X23_Y13_N1
\counter_1|hundred_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[0]~32_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(0));

-- Location: LCCOMB_X23_Y13_N2
\counter_1|hundred_counter[1]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[1]~35_combout\ = (\counter_1|hundred_counter\(1) & (!\counter_1|hundred_counter[0]~33\)) # (!\counter_1|hundred_counter\(1) & ((\counter_1|hundred_counter[0]~33\) # (GND)))
-- \counter_1|hundred_counter[1]~36\ = CARRY((!\counter_1|hundred_counter[0]~33\) # (!\counter_1|hundred_counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(1),
	datad => VCC,
	cin => \counter_1|hundred_counter[0]~33\,
	combout => \counter_1|hundred_counter[1]~35_combout\,
	cout => \counter_1|hundred_counter[1]~36\);

-- Location: FF_X23_Y13_N3
\counter_1|hundred_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[1]~35_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(1));

-- Location: LCCOMB_X23_Y13_N4
\counter_1|hundred_counter[2]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|hundred_counter[2]~37_combout\ = (\counter_1|hundred_counter\(2) & (\counter_1|hundred_counter[1]~36\ $ (GND))) # (!\counter_1|hundred_counter\(2) & (!\counter_1|hundred_counter[1]~36\ & VCC))
-- \counter_1|hundred_counter[2]~38\ = CARRY((\counter_1|hundred_counter\(2) & !\counter_1|hundred_counter[1]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|hundred_counter\(2),
	datad => VCC,
	cin => \counter_1|hundred_counter[1]~36\,
	combout => \counter_1|hundred_counter[2]~37_combout\,
	cout => \counter_1|hundred_counter[2]~38\);

-- Location: FF_X23_Y13_N5
\counter_1|hundred_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[2]~37_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(2));

-- Location: FF_X23_Y13_N7
\counter_1|hundred_counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|hundred_counter[3]~39_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan2~10_combout\,
	ena => \counter_1|hundred_counter[24]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|hundred_counter\(3));

-- Location: LCCOMB_X24_Y13_N0
\bcd_3|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_3|Mux6~0_combout\ = (\counter_1|hundred_counter\(2) & ((\counter_1|hundred_counter\(0) & ((\counter_1|hundred_counter\(1)))) # (!\counter_1|hundred_counter\(0) & (\counter_1|hundred_counter\(3) & !\counter_1|hundred_counter\(1))))) # 
-- (!\counter_1|hundred_counter\(2) & (((!\counter_1|hundred_counter\(3) & !\counter_1|hundred_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000001000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(0),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(2),
	datad => \counter_1|hundred_counter\(1),
	combout => \bcd_3|Mux6~0_combout\);

-- Location: FF_X24_Y13_N1
\bcd_3|seven_o[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_3|Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_3|seven_o\(0));

-- Location: LCCOMB_X25_Y11_N0
\counter_1|thousand_counter[0]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[0]~32_combout\ = \counter_1|thousand_counter\(0) $ (VCC)
-- \counter_1|thousand_counter[0]~33\ = CARRY(\counter_1|thousand_counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(0),
	datad => VCC,
	combout => \counter_1|thousand_counter[0]~32_combout\,
	cout => \counter_1|thousand_counter[0]~33\);

-- Location: LCCOMB_X25_Y11_N6
\counter_1|thousand_counter[3]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[3]~39_combout\ = (\counter_1|thousand_counter\(3) & (!\counter_1|thousand_counter[2]~38\)) # (!\counter_1|thousand_counter\(3) & ((\counter_1|thousand_counter[2]~38\) # (GND)))
-- \counter_1|thousand_counter[3]~40\ = CARRY((!\counter_1|thousand_counter[2]~38\) # (!\counter_1|thousand_counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(3),
	datad => VCC,
	cin => \counter_1|thousand_counter[2]~38\,
	combout => \counter_1|thousand_counter[3]~39_combout\,
	cout => \counter_1|thousand_counter[3]~40\);

-- Location: LCCOMB_X25_Y11_N8
\counter_1|thousand_counter[4]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[4]~41_combout\ = (\counter_1|thousand_counter\(4) & (\counter_1|thousand_counter[3]~40\ $ (GND))) # (!\counter_1|thousand_counter\(4) & (!\counter_1|thousand_counter[3]~40\ & VCC))
-- \counter_1|thousand_counter[4]~42\ = CARRY((\counter_1|thousand_counter\(4) & !\counter_1|thousand_counter[3]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(4),
	datad => VCC,
	cin => \counter_1|thousand_counter[3]~40\,
	combout => \counter_1|thousand_counter[4]~41_combout\,
	cout => \counter_1|thousand_counter[4]~42\);

-- Location: LCCOMB_X24_Y11_N2
\counter_1|thousand_counter[3]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[3]~34_combout\ = (\counter_1|LessThan0~10_combout\ & (\counter_1|LessThan2~10_combout\ & \counter_1|LessThan1~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|LessThan0~10_combout\,
	datac => \counter_1|LessThan2~10_combout\,
	datad => \counter_1|LessThan1~10_combout\,
	combout => \counter_1|thousand_counter[3]~34_combout\);

-- Location: FF_X25_Y11_N9
\counter_1|thousand_counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[4]~41_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(4));

-- Location: LCCOMB_X25_Y11_N14
\counter_1|thousand_counter[7]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[7]~47_combout\ = (\counter_1|thousand_counter\(7) & (!\counter_1|thousand_counter[6]~46\)) # (!\counter_1|thousand_counter\(7) & ((\counter_1|thousand_counter[6]~46\) # (GND)))
-- \counter_1|thousand_counter[7]~48\ = CARRY((!\counter_1|thousand_counter[6]~46\) # (!\counter_1|thousand_counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(7),
	datad => VCC,
	cin => \counter_1|thousand_counter[6]~46\,
	combout => \counter_1|thousand_counter[7]~47_combout\,
	cout => \counter_1|thousand_counter[7]~48\);

-- Location: FF_X25_Y11_N15
\counter_1|thousand_counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[7]~47_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(7));

-- Location: LCCOMB_X25_Y11_N16
\counter_1|thousand_counter[8]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[8]~49_combout\ = (\counter_1|thousand_counter\(8) & (\counter_1|thousand_counter[7]~48\ $ (GND))) # (!\counter_1|thousand_counter\(8) & (!\counter_1|thousand_counter[7]~48\ & VCC))
-- \counter_1|thousand_counter[8]~50\ = CARRY((\counter_1|thousand_counter\(8) & !\counter_1|thousand_counter[7]~48\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(8),
	datad => VCC,
	cin => \counter_1|thousand_counter[7]~48\,
	combout => \counter_1|thousand_counter[8]~49_combout\,
	cout => \counter_1|thousand_counter[8]~50\);

-- Location: FF_X25_Y11_N17
\counter_1|thousand_counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[8]~49_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(8));

-- Location: LCCOMB_X25_Y11_N18
\counter_1|thousand_counter[9]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[9]~51_combout\ = (\counter_1|thousand_counter\(9) & (!\counter_1|thousand_counter[8]~50\)) # (!\counter_1|thousand_counter\(9) & ((\counter_1|thousand_counter[8]~50\) # (GND)))
-- \counter_1|thousand_counter[9]~52\ = CARRY((!\counter_1|thousand_counter[8]~50\) # (!\counter_1|thousand_counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(9),
	datad => VCC,
	cin => \counter_1|thousand_counter[8]~50\,
	combout => \counter_1|thousand_counter[9]~51_combout\,
	cout => \counter_1|thousand_counter[9]~52\);

-- Location: FF_X25_Y11_N19
\counter_1|thousand_counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[9]~51_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(9));

-- Location: LCCOMB_X25_Y11_N20
\counter_1|thousand_counter[10]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[10]~53_combout\ = (\counter_1|thousand_counter\(10) & (\counter_1|thousand_counter[9]~52\ $ (GND))) # (!\counter_1|thousand_counter\(10) & (!\counter_1|thousand_counter[9]~52\ & VCC))
-- \counter_1|thousand_counter[10]~54\ = CARRY((\counter_1|thousand_counter\(10) & !\counter_1|thousand_counter[9]~52\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(10),
	datad => VCC,
	cin => \counter_1|thousand_counter[9]~52\,
	combout => \counter_1|thousand_counter[10]~53_combout\,
	cout => \counter_1|thousand_counter[10]~54\);

-- Location: FF_X25_Y11_N21
\counter_1|thousand_counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[10]~53_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(10));

-- Location: LCCOMB_X25_Y11_N22
\counter_1|thousand_counter[11]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[11]~55_combout\ = (\counter_1|thousand_counter\(11) & (!\counter_1|thousand_counter[10]~54\)) # (!\counter_1|thousand_counter\(11) & ((\counter_1|thousand_counter[10]~54\) # (GND)))
-- \counter_1|thousand_counter[11]~56\ = CARRY((!\counter_1|thousand_counter[10]~54\) # (!\counter_1|thousand_counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(11),
	datad => VCC,
	cin => \counter_1|thousand_counter[10]~54\,
	combout => \counter_1|thousand_counter[11]~55_combout\,
	cout => \counter_1|thousand_counter[11]~56\);

-- Location: LCCOMB_X25_Y11_N24
\counter_1|thousand_counter[12]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[12]~57_combout\ = (\counter_1|thousand_counter\(12) & (\counter_1|thousand_counter[11]~56\ $ (GND))) # (!\counter_1|thousand_counter\(12) & (!\counter_1|thousand_counter[11]~56\ & VCC))
-- \counter_1|thousand_counter[12]~58\ = CARRY((\counter_1|thousand_counter\(12) & !\counter_1|thousand_counter[11]~56\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(12),
	datad => VCC,
	cin => \counter_1|thousand_counter[11]~56\,
	combout => \counter_1|thousand_counter[12]~57_combout\,
	cout => \counter_1|thousand_counter[12]~58\);

-- Location: FF_X25_Y11_N25
\counter_1|thousand_counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[12]~57_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(12));

-- Location: LCCOMB_X25_Y11_N28
\counter_1|thousand_counter[14]~61\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[14]~61_combout\ = (\counter_1|thousand_counter\(14) & (\counter_1|thousand_counter[13]~60\ $ (GND))) # (!\counter_1|thousand_counter\(14) & (!\counter_1|thousand_counter[13]~60\ & VCC))
-- \counter_1|thousand_counter[14]~62\ = CARRY((\counter_1|thousand_counter\(14) & !\counter_1|thousand_counter[13]~60\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(14),
	datad => VCC,
	cin => \counter_1|thousand_counter[13]~60\,
	combout => \counter_1|thousand_counter[14]~61_combout\,
	cout => \counter_1|thousand_counter[14]~62\);

-- Location: FF_X25_Y11_N29
\counter_1|thousand_counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[14]~61_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(14));

-- Location: LCCOMB_X25_Y11_N30
\counter_1|thousand_counter[15]~63\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[15]~63_combout\ = (\counter_1|thousand_counter\(15) & (!\counter_1|thousand_counter[14]~62\)) # (!\counter_1|thousand_counter\(15) & ((\counter_1|thousand_counter[14]~62\) # (GND)))
-- \counter_1|thousand_counter[15]~64\ = CARRY((!\counter_1|thousand_counter[14]~62\) # (!\counter_1|thousand_counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(15),
	datad => VCC,
	cin => \counter_1|thousand_counter[14]~62\,
	combout => \counter_1|thousand_counter[15]~63_combout\,
	cout => \counter_1|thousand_counter[15]~64\);

-- Location: LCCOMB_X25_Y10_N0
\counter_1|thousand_counter[16]~65\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[16]~65_combout\ = (\counter_1|thousand_counter\(16) & (\counter_1|thousand_counter[15]~64\ $ (GND))) # (!\counter_1|thousand_counter\(16) & (!\counter_1|thousand_counter[15]~64\ & VCC))
-- \counter_1|thousand_counter[16]~66\ = CARRY((\counter_1|thousand_counter\(16) & !\counter_1|thousand_counter[15]~64\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(16),
	datad => VCC,
	cin => \counter_1|thousand_counter[15]~64\,
	combout => \counter_1|thousand_counter[16]~65_combout\,
	cout => \counter_1|thousand_counter[16]~66\);

-- Location: FF_X25_Y10_N1
\counter_1|thousand_counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[16]~65_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(16));

-- Location: LCCOMB_X25_Y10_N2
\counter_1|thousand_counter[17]~67\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[17]~67_combout\ = (\counter_1|thousand_counter\(17) & (!\counter_1|thousand_counter[16]~66\)) # (!\counter_1|thousand_counter\(17) & ((\counter_1|thousand_counter[16]~66\) # (GND)))
-- \counter_1|thousand_counter[17]~68\ = CARRY((!\counter_1|thousand_counter[16]~66\) # (!\counter_1|thousand_counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(17),
	datad => VCC,
	cin => \counter_1|thousand_counter[16]~66\,
	combout => \counter_1|thousand_counter[17]~67_combout\,
	cout => \counter_1|thousand_counter[17]~68\);

-- Location: FF_X25_Y10_N3
\counter_1|thousand_counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[17]~67_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(17));

-- Location: LCCOMB_X25_Y10_N4
\counter_1|thousand_counter[18]~69\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[18]~69_combout\ = (\counter_1|thousand_counter\(18) & (\counter_1|thousand_counter[17]~68\ $ (GND))) # (!\counter_1|thousand_counter\(18) & (!\counter_1|thousand_counter[17]~68\ & VCC))
-- \counter_1|thousand_counter[18]~70\ = CARRY((\counter_1|thousand_counter\(18) & !\counter_1|thousand_counter[17]~68\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(18),
	datad => VCC,
	cin => \counter_1|thousand_counter[17]~68\,
	combout => \counter_1|thousand_counter[18]~69_combout\,
	cout => \counter_1|thousand_counter[18]~70\);

-- Location: FF_X25_Y10_N5
\counter_1|thousand_counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[18]~69_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(18));

-- Location: LCCOMB_X25_Y10_N6
\counter_1|thousand_counter[19]~71\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[19]~71_combout\ = (\counter_1|thousand_counter\(19) & (!\counter_1|thousand_counter[18]~70\)) # (!\counter_1|thousand_counter\(19) & ((\counter_1|thousand_counter[18]~70\) # (GND)))
-- \counter_1|thousand_counter[19]~72\ = CARRY((!\counter_1|thousand_counter[18]~70\) # (!\counter_1|thousand_counter\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(19),
	datad => VCC,
	cin => \counter_1|thousand_counter[18]~70\,
	combout => \counter_1|thousand_counter[19]~71_combout\,
	cout => \counter_1|thousand_counter[19]~72\);

-- Location: LCCOMB_X25_Y10_N8
\counter_1|thousand_counter[20]~73\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[20]~73_combout\ = (\counter_1|thousand_counter\(20) & (\counter_1|thousand_counter[19]~72\ $ (GND))) # (!\counter_1|thousand_counter\(20) & (!\counter_1|thousand_counter[19]~72\ & VCC))
-- \counter_1|thousand_counter[20]~74\ = CARRY((\counter_1|thousand_counter\(20) & !\counter_1|thousand_counter[19]~72\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(20),
	datad => VCC,
	cin => \counter_1|thousand_counter[19]~72\,
	combout => \counter_1|thousand_counter[20]~73_combout\,
	cout => \counter_1|thousand_counter[20]~74\);

-- Location: FF_X25_Y10_N9
\counter_1|thousand_counter[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[20]~73_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(20));

-- Location: LCCOMB_X25_Y10_N14
\counter_1|thousand_counter[23]~79\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[23]~79_combout\ = (\counter_1|thousand_counter\(23) & (!\counter_1|thousand_counter[22]~78\)) # (!\counter_1|thousand_counter\(23) & ((\counter_1|thousand_counter[22]~78\) # (GND)))
-- \counter_1|thousand_counter[23]~80\ = CARRY((!\counter_1|thousand_counter[22]~78\) # (!\counter_1|thousand_counter\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(23),
	datad => VCC,
	cin => \counter_1|thousand_counter[22]~78\,
	combout => \counter_1|thousand_counter[23]~79_combout\,
	cout => \counter_1|thousand_counter[23]~80\);

-- Location: FF_X25_Y10_N15
\counter_1|thousand_counter[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[23]~79_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(23));

-- Location: LCCOMB_X25_Y10_N16
\counter_1|thousand_counter[24]~81\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[24]~81_combout\ = (\counter_1|thousand_counter\(24) & (\counter_1|thousand_counter[23]~80\ $ (GND))) # (!\counter_1|thousand_counter\(24) & (!\counter_1|thousand_counter[23]~80\ & VCC))
-- \counter_1|thousand_counter[24]~82\ = CARRY((\counter_1|thousand_counter\(24) & !\counter_1|thousand_counter[23]~80\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(24),
	datad => VCC,
	cin => \counter_1|thousand_counter[23]~80\,
	combout => \counter_1|thousand_counter[24]~81_combout\,
	cout => \counter_1|thousand_counter[24]~82\);

-- Location: FF_X25_Y10_N17
\counter_1|thousand_counter[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[24]~81_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(24));

-- Location: LCCOMB_X25_Y10_N18
\counter_1|thousand_counter[25]~83\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[25]~83_combout\ = (\counter_1|thousand_counter\(25) & (!\counter_1|thousand_counter[24]~82\)) # (!\counter_1|thousand_counter\(25) & ((\counter_1|thousand_counter[24]~82\) # (GND)))
-- \counter_1|thousand_counter[25]~84\ = CARRY((!\counter_1|thousand_counter[24]~82\) # (!\counter_1|thousand_counter\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(25),
	datad => VCC,
	cin => \counter_1|thousand_counter[24]~82\,
	combout => \counter_1|thousand_counter[25]~83_combout\,
	cout => \counter_1|thousand_counter[25]~84\);

-- Location: FF_X25_Y10_N19
\counter_1|thousand_counter[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[25]~83_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(25));

-- Location: LCCOMB_X25_Y10_N20
\counter_1|thousand_counter[26]~85\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[26]~85_combout\ = (\counter_1|thousand_counter\(26) & (\counter_1|thousand_counter[25]~84\ $ (GND))) # (!\counter_1|thousand_counter\(26) & (!\counter_1|thousand_counter[25]~84\ & VCC))
-- \counter_1|thousand_counter[26]~86\ = CARRY((\counter_1|thousand_counter\(26) & !\counter_1|thousand_counter[25]~84\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(26),
	datad => VCC,
	cin => \counter_1|thousand_counter[25]~84\,
	combout => \counter_1|thousand_counter[26]~85_combout\,
	cout => \counter_1|thousand_counter[26]~86\);

-- Location: FF_X25_Y10_N21
\counter_1|thousand_counter[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[26]~85_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(26));

-- Location: LCCOMB_X25_Y10_N22
\counter_1|thousand_counter[27]~87\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[27]~87_combout\ = (\counter_1|thousand_counter\(27) & (!\counter_1|thousand_counter[26]~86\)) # (!\counter_1|thousand_counter\(27) & ((\counter_1|thousand_counter[26]~86\) # (GND)))
-- \counter_1|thousand_counter[27]~88\ = CARRY((!\counter_1|thousand_counter[26]~86\) # (!\counter_1|thousand_counter\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(27),
	datad => VCC,
	cin => \counter_1|thousand_counter[26]~86\,
	combout => \counter_1|thousand_counter[27]~87_combout\,
	cout => \counter_1|thousand_counter[27]~88\);

-- Location: LCCOMB_X25_Y10_N24
\counter_1|thousand_counter[28]~89\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[28]~89_combout\ = (\counter_1|thousand_counter\(28) & (\counter_1|thousand_counter[27]~88\ $ (GND))) # (!\counter_1|thousand_counter\(28) & (!\counter_1|thousand_counter[27]~88\ & VCC))
-- \counter_1|thousand_counter[28]~90\ = CARRY((\counter_1|thousand_counter\(28) & !\counter_1|thousand_counter[27]~88\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(28),
	datad => VCC,
	cin => \counter_1|thousand_counter[27]~88\,
	combout => \counter_1|thousand_counter[28]~89_combout\,
	cout => \counter_1|thousand_counter[28]~90\);

-- Location: FF_X25_Y10_N25
\counter_1|thousand_counter[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[28]~89_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(28));

-- Location: LCCOMB_X25_Y10_N28
\counter_1|thousand_counter[30]~93\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[30]~93_combout\ = (\counter_1|thousand_counter\(30) & (\counter_1|thousand_counter[29]~92\ $ (GND))) # (!\counter_1|thousand_counter\(30) & (!\counter_1|thousand_counter[29]~92\ & VCC))
-- \counter_1|thousand_counter[30]~94\ = CARRY((\counter_1|thousand_counter\(30) & !\counter_1|thousand_counter[29]~92\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(30),
	datad => VCC,
	cin => \counter_1|thousand_counter[29]~92\,
	combout => \counter_1|thousand_counter[30]~93_combout\,
	cout => \counter_1|thousand_counter[30]~94\);

-- Location: FF_X25_Y10_N29
\counter_1|thousand_counter[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[30]~93_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(30));

-- Location: LCCOMB_X25_Y10_N30
\counter_1|thousand_counter[31]~95\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[31]~95_combout\ = \counter_1|thousand_counter\(31) $ (\counter_1|thousand_counter[30]~94\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(31),
	cin => \counter_1|thousand_counter[30]~94\,
	combout => \counter_1|thousand_counter[31]~95_combout\);

-- Location: FF_X25_Y10_N31
\counter_1|thousand_counter[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[31]~95_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(31));

-- Location: LCCOMB_X26_Y11_N18
\counter_1|LessThan3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~0_combout\ = ((!\counter_1|thousand_counter\(0) & (!\counter_1|thousand_counter\(2) & !\counter_1|thousand_counter\(1)))) # (!\counter_1|thousand_counter\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(0),
	datab => \counter_1|thousand_counter\(2),
	datac => \counter_1|thousand_counter\(3),
	datad => \counter_1|thousand_counter\(1),
	combout => \counter_1|LessThan3~0_combout\);

-- Location: FF_X25_Y11_N31
\counter_1|thousand_counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[15]~63_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(15));

-- Location: LCCOMB_X26_Y11_N8
\counter_1|LessThan3~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~3_combout\ = (!\counter_1|thousand_counter\(13) & (!\counter_1|thousand_counter\(14) & (!\counter_1|thousand_counter\(15) & !\counter_1|thousand_counter\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(13),
	datab => \counter_1|thousand_counter\(14),
	datac => \counter_1|thousand_counter\(15),
	datad => \counter_1|thousand_counter\(12),
	combout => \counter_1|LessThan3~3_combout\);

-- Location: FF_X25_Y11_N23
\counter_1|thousand_counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[11]~55_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(11));

-- Location: LCCOMB_X26_Y11_N6
\counter_1|LessThan3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~2_combout\ = (!\counter_1|thousand_counter\(8) & (!\counter_1|thousand_counter\(11) & (!\counter_1|thousand_counter\(10) & !\counter_1|thousand_counter\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(8),
	datab => \counter_1|thousand_counter\(11),
	datac => \counter_1|thousand_counter\(10),
	datad => \counter_1|thousand_counter\(9),
	combout => \counter_1|LessThan3~2_combout\);

-- Location: LCCOMB_X26_Y11_N14
\counter_1|LessThan3~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~4_combout\ = (\counter_1|LessThan3~1_combout\ & (\counter_1|LessThan3~0_combout\ & (\counter_1|LessThan3~3_combout\ & \counter_1|LessThan3~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|LessThan3~1_combout\,
	datab => \counter_1|LessThan3~0_combout\,
	datac => \counter_1|LessThan3~3_combout\,
	datad => \counter_1|LessThan3~2_combout\,
	combout => \counter_1|LessThan3~4_combout\);

-- Location: FF_X25_Y10_N23
\counter_1|thousand_counter[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[27]~87_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(27));

-- Location: LCCOMB_X26_Y11_N24
\counter_1|LessThan3~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~7_combout\ = (!\counter_1|thousand_counter\(26) & (!\counter_1|thousand_counter\(24) & (!\counter_1|thousand_counter\(27) & !\counter_1|thousand_counter\(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(26),
	datab => \counter_1|thousand_counter\(24),
	datac => \counter_1|thousand_counter\(27),
	datad => \counter_1|thousand_counter\(25),
	combout => \counter_1|LessThan3~7_combout\);

-- Location: LCCOMB_X26_Y11_N26
\counter_1|LessThan3~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~8_combout\ = (!\counter_1|thousand_counter\(29) & (!\counter_1|thousand_counter\(30) & (!\counter_1|thousand_counter\(28) & \counter_1|LessThan3~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(29),
	datab => \counter_1|thousand_counter\(30),
	datac => \counter_1|thousand_counter\(28),
	datad => \counter_1|LessThan3~7_combout\,
	combout => \counter_1|LessThan3~8_combout\);

-- Location: FF_X25_Y10_N7
\counter_1|thousand_counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[19]~71_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(19));

-- Location: LCCOMB_X26_Y10_N0
\counter_1|LessThan3~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~5_combout\ = (!\counter_1|thousand_counter\(16) & (!\counter_1|thousand_counter\(18) & (!\counter_1|thousand_counter\(19) & !\counter_1|thousand_counter\(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(16),
	datab => \counter_1|thousand_counter\(18),
	datac => \counter_1|thousand_counter\(19),
	datad => \counter_1|thousand_counter\(17),
	combout => \counter_1|LessThan3~5_combout\);

-- Location: LCCOMB_X26_Y11_N20
\counter_1|LessThan3~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~9_combout\ = (\counter_1|LessThan3~6_combout\ & (\counter_1|LessThan3~4_combout\ & (\counter_1|LessThan3~8_combout\ & \counter_1|LessThan3~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|LessThan3~6_combout\,
	datab => \counter_1|LessThan3~4_combout\,
	datac => \counter_1|LessThan3~8_combout\,
	datad => \counter_1|LessThan3~5_combout\,
	combout => \counter_1|LessThan3~9_combout\);

-- Location: LCCOMB_X26_Y11_N30
\counter_1|LessThan3~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|LessThan3~10_combout\ = (!\counter_1|thousand_counter\(31) & !\counter_1|LessThan3~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \counter_1|thousand_counter\(31),
	datad => \counter_1|LessThan3~9_combout\,
	combout => \counter_1|LessThan3~10_combout\);

-- Location: FF_X25_Y11_N1
\counter_1|thousand_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[0]~32_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(0));

-- Location: LCCOMB_X25_Y11_N2
\counter_1|thousand_counter[1]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[1]~35_combout\ = (\counter_1|thousand_counter\(1) & (!\counter_1|thousand_counter[0]~33\)) # (!\counter_1|thousand_counter\(1) & ((\counter_1|thousand_counter[0]~33\) # (GND)))
-- \counter_1|thousand_counter[1]~36\ = CARRY((!\counter_1|thousand_counter[0]~33\) # (!\counter_1|thousand_counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(1),
	datad => VCC,
	cin => \counter_1|thousand_counter[0]~33\,
	combout => \counter_1|thousand_counter[1]~35_combout\,
	cout => \counter_1|thousand_counter[1]~36\);

-- Location: FF_X25_Y11_N3
\counter_1|thousand_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[1]~35_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(1));

-- Location: LCCOMB_X25_Y11_N4
\counter_1|thousand_counter[2]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \counter_1|thousand_counter[2]~37_combout\ = (\counter_1|thousand_counter\(2) & (\counter_1|thousand_counter[1]~36\ $ (GND))) # (!\counter_1|thousand_counter\(2) & (!\counter_1|thousand_counter[1]~36\ & VCC))
-- \counter_1|thousand_counter[2]~38\ = CARRY((\counter_1|thousand_counter\(2) & !\counter_1|thousand_counter[1]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \counter_1|thousand_counter\(2),
	datad => VCC,
	cin => \counter_1|thousand_counter[1]~36\,
	combout => \counter_1|thousand_counter[2]~37_combout\,
	cout => \counter_1|thousand_counter[2]~38\);

-- Location: FF_X25_Y11_N5
\counter_1|thousand_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[2]~37_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(2));

-- Location: FF_X25_Y11_N7
\counter_1|thousand_counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \counter_1|clk_1s~clkctrl_outclk\,
	d => \counter_1|thousand_counter[3]~39_combout\,
	clrn => \reset_i~input_o\,
	sclr => \counter_1|LessThan3~10_combout\,
	ena => \counter_1|thousand_counter[3]~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \counter_1|thousand_counter\(3));

-- Location: LCCOMB_X26_Y11_N16
\bcd_4|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_4|Mux6~0_combout\ = (\counter_1|thousand_counter\(2) & ((\counter_1|thousand_counter\(0) & ((\counter_1|thousand_counter\(1)))) # (!\counter_1|thousand_counter\(0) & (\counter_1|thousand_counter\(3) & !\counter_1|thousand_counter\(1))))) # 
-- (!\counter_1|thousand_counter\(2) & (((!\counter_1|thousand_counter\(3) & !\counter_1|thousand_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000001000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(0),
	datab => \counter_1|thousand_counter\(3),
	datac => \counter_1|thousand_counter\(2),
	datad => \counter_1|thousand_counter\(1),
	combout => \bcd_4|Mux6~0_combout\);

-- Location: FF_X26_Y11_N17
\bcd_4|seven_o[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_4|Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_4|seven_o\(0));

-- Location: LCCOMB_X28_Y9_N16
\four_digit_mux_1|period_display[1]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[1]~17_combout\ = (\four_digit_mux_1|period_display\(0) & (\four_digit_mux_1|period_display\(1) $ (VCC))) # (!\four_digit_mux_1|period_display\(0) & (\four_digit_mux_1|period_display\(1) & VCC))
-- \four_digit_mux_1|period_display[1]~18\ = CARRY((\four_digit_mux_1|period_display\(0) & \four_digit_mux_1|period_display\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(0),
	datab => \four_digit_mux_1|period_display\(1),
	datad => VCC,
	combout => \four_digit_mux_1|period_display[1]~17_combout\,
	cout => \four_digit_mux_1|period_display[1]~18\);

-- Location: FF_X28_Y9_N17
\four_digit_mux_1|period_display[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[1]~17_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(1));

-- Location: LCCOMB_X28_Y9_N18
\four_digit_mux_1|period_display[2]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[2]~19_combout\ = (\four_digit_mux_1|period_display\(2) & (!\four_digit_mux_1|period_display[1]~18\)) # (!\four_digit_mux_1|period_display\(2) & ((\four_digit_mux_1|period_display[1]~18\) # (GND)))
-- \four_digit_mux_1|period_display[2]~20\ = CARRY((!\four_digit_mux_1|period_display[1]~18\) # (!\four_digit_mux_1|period_display\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(2),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[1]~18\,
	combout => \four_digit_mux_1|period_display[2]~19_combout\,
	cout => \four_digit_mux_1|period_display[2]~20\);

-- Location: FF_X28_Y9_N19
\four_digit_mux_1|period_display[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[2]~19_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(2));

-- Location: LCCOMB_X28_Y9_N20
\four_digit_mux_1|period_display[3]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[3]~21_combout\ = (\four_digit_mux_1|period_display\(3) & (\four_digit_mux_1|period_display[2]~20\ $ (GND))) # (!\four_digit_mux_1|period_display\(3) & (!\four_digit_mux_1|period_display[2]~20\ & VCC))
-- \four_digit_mux_1|period_display[3]~22\ = CARRY((\four_digit_mux_1|period_display\(3) & !\four_digit_mux_1|period_display[2]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(3),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[2]~20\,
	combout => \four_digit_mux_1|period_display[3]~21_combout\,
	cout => \four_digit_mux_1|period_display[3]~22\);

-- Location: FF_X28_Y9_N21
\four_digit_mux_1|period_display[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[3]~21_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(3));

-- Location: LCCOMB_X28_Y9_N24
\four_digit_mux_1|period_display[5]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[5]~25_combout\ = (\four_digit_mux_1|period_display\(5) & (\four_digit_mux_1|period_display[4]~24\ $ (GND))) # (!\four_digit_mux_1|period_display\(5) & (!\four_digit_mux_1|period_display[4]~24\ & VCC))
-- \four_digit_mux_1|period_display[5]~26\ = CARRY((\four_digit_mux_1|period_display\(5) & !\four_digit_mux_1|period_display[4]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(5),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[4]~24\,
	combout => \four_digit_mux_1|period_display[5]~25_combout\,
	cout => \four_digit_mux_1|period_display[5]~26\);

-- Location: FF_X28_Y9_N25
\four_digit_mux_1|period_display[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[5]~25_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(5));

-- Location: LCCOMB_X28_Y9_N28
\four_digit_mux_1|period_display[7]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[7]~29_combout\ = (\four_digit_mux_1|period_display\(7) & (\four_digit_mux_1|period_display[6]~28\ $ (GND))) # (!\four_digit_mux_1|period_display\(7) & (!\four_digit_mux_1|period_display[6]~28\ & VCC))
-- \four_digit_mux_1|period_display[7]~30\ = CARRY((\four_digit_mux_1|period_display\(7) & !\four_digit_mux_1|period_display[6]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(7),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[6]~28\,
	combout => \four_digit_mux_1|period_display[7]~29_combout\,
	cout => \four_digit_mux_1|period_display[7]~30\);

-- Location: FF_X28_Y9_N29
\four_digit_mux_1|period_display[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[7]~29_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(7));

-- Location: LCCOMB_X28_Y8_N0
\four_digit_mux_1|period_display[9]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[9]~33_combout\ = (\four_digit_mux_1|period_display\(9) & (\four_digit_mux_1|period_display[8]~32\ $ (GND))) # (!\four_digit_mux_1|period_display\(9) & (!\four_digit_mux_1|period_display[8]~32\ & VCC))
-- \four_digit_mux_1|period_display[9]~34\ = CARRY((\four_digit_mux_1|period_display\(9) & !\four_digit_mux_1|period_display[8]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(9),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[8]~32\,
	combout => \four_digit_mux_1|period_display[9]~33_combout\,
	cout => \four_digit_mux_1|period_display[9]~34\);

-- Location: FF_X28_Y8_N1
\four_digit_mux_1|period_display[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[9]~33_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(9));

-- Location: LCCOMB_X28_Y8_N2
\four_digit_mux_1|period_display[10]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[10]~35_combout\ = (\four_digit_mux_1|period_display\(10) & (!\four_digit_mux_1|period_display[9]~34\)) # (!\four_digit_mux_1|period_display\(10) & ((\four_digit_mux_1|period_display[9]~34\) # (GND)))
-- \four_digit_mux_1|period_display[10]~36\ = CARRY((!\four_digit_mux_1|period_display[9]~34\) # (!\four_digit_mux_1|period_display\(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(10),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[9]~34\,
	combout => \four_digit_mux_1|period_display[10]~35_combout\,
	cout => \four_digit_mux_1|period_display[10]~36\);

-- Location: FF_X28_Y8_N3
\four_digit_mux_1|period_display[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[10]~35_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(10));

-- Location: LCCOMB_X28_Y8_N4
\four_digit_mux_1|period_display[11]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[11]~37_combout\ = (\four_digit_mux_1|period_display\(11) & (\four_digit_mux_1|period_display[10]~36\ $ (GND))) # (!\four_digit_mux_1|period_display\(11) & (!\four_digit_mux_1|period_display[10]~36\ & VCC))
-- \four_digit_mux_1|period_display[11]~38\ = CARRY((\four_digit_mux_1|period_display\(11) & !\four_digit_mux_1|period_display[10]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(11),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[10]~36\,
	combout => \four_digit_mux_1|period_display[11]~37_combout\,
	cout => \four_digit_mux_1|period_display[11]~38\);

-- Location: FF_X28_Y8_N5
\four_digit_mux_1|period_display[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[11]~37_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(11));

-- Location: LCCOMB_X28_Y8_N8
\four_digit_mux_1|period_display[13]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[13]~41_combout\ = (\four_digit_mux_1|period_display\(13) & (\four_digit_mux_1|period_display[12]~40\ $ (GND))) # (!\four_digit_mux_1|period_display\(13) & (!\four_digit_mux_1|period_display[12]~40\ & VCC))
-- \four_digit_mux_1|period_display[13]~42\ = CARRY((\four_digit_mux_1|period_display\(13) & !\four_digit_mux_1|period_display[12]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(13),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[12]~40\,
	combout => \four_digit_mux_1|period_display[13]~41_combout\,
	cout => \four_digit_mux_1|period_display[13]~42\);

-- Location: FF_X28_Y8_N9
\four_digit_mux_1|period_display[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[13]~41_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(13));

-- Location: LCCOMB_X28_Y8_N14
\four_digit_mux_1|period_display[16]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[16]~47_combout\ = (\four_digit_mux_1|period_display\(16) & (!\four_digit_mux_1|period_display[15]~46\)) # (!\four_digit_mux_1|period_display\(16) & ((\four_digit_mux_1|period_display[15]~46\) # (GND)))
-- \four_digit_mux_1|period_display[16]~48\ = CARRY((!\four_digit_mux_1|period_display[15]~46\) # (!\four_digit_mux_1|period_display\(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \four_digit_mux_1|period_display\(16),
	datad => VCC,
	cin => \four_digit_mux_1|period_display[15]~46\,
	combout => \four_digit_mux_1|period_display[16]~47_combout\,
	cout => \four_digit_mux_1|period_display[16]~48\);

-- Location: FF_X28_Y8_N15
\four_digit_mux_1|period_display[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[16]~47_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(16));

-- Location: LCCOMB_X25_Y9_N22
\four_digit_mux_1|Mux10~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux10~0_combout\ = (\four_digit_mux_1|period_display\(17) & (((\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|period_display\(17) & ((\four_digit_mux_1|period_display\(16) & (\bcd_3|seven_o\(0))) # 
-- (!\four_digit_mux_1|period_display\(16) & ((\bcd_4|seven_o\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(17),
	datab => \bcd_3|seven_o\(0),
	datac => \bcd_4|seven_o\(0),
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux10~0_combout\);

-- Location: LCCOMB_X28_Y8_N16
\four_digit_mux_1|period_display[17]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|period_display[17]~49_combout\ = \four_digit_mux_1|period_display[16]~48\ $ (!\four_digit_mux_1|period_display\(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \four_digit_mux_1|period_display\(17),
	cin => \four_digit_mux_1|period_display[16]~48\,
	combout => \four_digit_mux_1|period_display[17]~49_combout\);

-- Location: FF_X28_Y8_N17
\four_digit_mux_1|period_display[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \four_digit_mux_1|period_display[17]~49_combout\,
	clrn => \reset_i~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \four_digit_mux_1|period_display\(17));

-- Location: LCCOMB_X25_Y9_N4
\four_digit_mux_1|Mux10~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux10~1_combout\ = (\four_digit_mux_1|Mux10~0_combout\ & ((\bcd_1|seven_o\(0)) # ((!\four_digit_mux_1|period_display\(17))))) # (!\four_digit_mux_1|Mux10~0_combout\ & (((\bcd_2|seven_o\(0) & \four_digit_mux_1|period_display\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_1|seven_o\(0),
	datab => \bcd_2|seven_o\(0),
	datac => \four_digit_mux_1|Mux10~0_combout\,
	datad => \four_digit_mux_1|period_display\(17),
	combout => \four_digit_mux_1|Mux10~1_combout\);

-- Location: LCCOMB_X24_Y13_N10
\bcd_3|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_3|Mux5~0_combout\ = (\counter_1|hundred_counter\(0) & (\counter_1|hundred_counter\(3) $ (((\counter_1|hundred_counter\(1)) # (!\counter_1|hundred_counter\(2)))))) # (!\counter_1|hundred_counter\(0) & (((!\counter_1|hundred_counter\(2) & 
-- \counter_1|hundred_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(0),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(2),
	datad => \counter_1|hundred_counter\(1),
	combout => \bcd_3|Mux5~0_combout\);

-- Location: FF_X24_Y13_N11
\bcd_3|seven_o[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_3|Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_3|seven_o\(1));

-- Location: LCCOMB_X25_Y9_N26
\bcd_2|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_2|Mux5~0_combout\ = (\counter_1|tens_counter\(0) & (\counter_1|tens_counter\(3) $ (((\counter_1|tens_counter\(1)) # (!\counter_1|tens_counter\(2)))))) # (!\counter_1|tens_counter\(0) & (\counter_1|tens_counter\(1) & (!\counter_1|tens_counter\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010010001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(0),
	datab => \counter_1|tens_counter\(1),
	datac => \counter_1|tens_counter\(2),
	datad => \counter_1|tens_counter\(3),
	combout => \bcd_2|Mux5~0_combout\);

-- Location: FF_X25_Y9_N27
\bcd_2|seven_o[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_2|Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_2|seven_o\(1));

-- Location: LCCOMB_X24_Y13_N4
\four_digit_mux_1|Mux9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux9~0_combout\ = (\four_digit_mux_1|period_display\(17) & (((\bcd_2|seven_o\(1)) # (\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|period_display\(17) & (\bcd_4|seven_o\(1) & ((!\four_digit_mux_1|period_display\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_4|seven_o\(1),
	datab => \bcd_2|seven_o\(1),
	datac => \four_digit_mux_1|period_display\(17),
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux9~0_combout\);

-- Location: LCCOMB_X23_Y10_N14
\bcd_1|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_1|Mux5~0_combout\ = (\counter_1|unit_counter\(0) & (\counter_1|unit_counter\(3) $ (((\counter_1|unit_counter\(1)) # (!\counter_1|unit_counter\(2)))))) # (!\counter_1|unit_counter\(0) & (((!\counter_1|unit_counter\(2) & \counter_1|unit_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(0),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(2),
	datad => \counter_1|unit_counter\(1),
	combout => \bcd_1|Mux5~0_combout\);

-- Location: FF_X23_Y10_N15
\bcd_1|seven_o[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_1|Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_1|seven_o\(1));

-- Location: LCCOMB_X24_Y13_N30
\four_digit_mux_1|Mux9~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux9~1_combout\ = (\four_digit_mux_1|Mux9~0_combout\ & (((\bcd_1|seven_o\(1)) # (!\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|Mux9~0_combout\ & (\bcd_3|seven_o\(1) & ((\four_digit_mux_1|period_display\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_3|seven_o\(1),
	datab => \four_digit_mux_1|Mux9~0_combout\,
	datac => \bcd_1|seven_o\(1),
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux9~1_combout\);

-- Location: LCCOMB_X24_Y13_N24
\bcd_3|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_3|Mux4~0_combout\ = (\counter_1|hundred_counter\(1) & (\counter_1|hundred_counter\(0) & (!\counter_1|hundred_counter\(3)))) # (!\counter_1|hundred_counter\(1) & ((\counter_1|hundred_counter\(2) & ((!\counter_1|hundred_counter\(3)))) # 
-- (!\counter_1|hundred_counter\(2) & (\counter_1|hundred_counter\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(0),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(2),
	datad => \counter_1|hundred_counter\(1),
	combout => \bcd_3|Mux4~0_combout\);

-- Location: FF_X24_Y13_N25
\bcd_3|seven_o[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_3|Mux4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_3|seven_o\(2));

-- Location: LCCOMB_X24_Y13_N22
\four_digit_mux_1|Mux8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux8~0_combout\ = (\four_digit_mux_1|period_display\(17) & (((\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|period_display\(17) & ((\four_digit_mux_1|period_display\(16) & ((\bcd_3|seven_o\(2)))) # 
-- (!\four_digit_mux_1|period_display\(16) & (\bcd_4|seven_o\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_4|seven_o\(2),
	datab => \bcd_3|seven_o\(2),
	datac => \four_digit_mux_1|period_display\(17),
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux8~0_combout\);

-- Location: LCCOMB_X25_Y9_N24
\bcd_2|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_2|Mux4~0_combout\ = (\counter_1|tens_counter\(1) & (\counter_1|tens_counter\(0) & ((!\counter_1|tens_counter\(3))))) # (!\counter_1|tens_counter\(1) & ((\counter_1|tens_counter\(2) & ((!\counter_1|tens_counter\(3)))) # (!\counter_1|tens_counter\(2) & 
-- (\counter_1|tens_counter\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(0),
	datab => \counter_1|tens_counter\(1),
	datac => \counter_1|tens_counter\(2),
	datad => \counter_1|tens_counter\(3),
	combout => \bcd_2|Mux4~0_combout\);

-- Location: FF_X25_Y9_N25
\bcd_2|seven_o[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_2|Mux4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_2|seven_o\(2));

-- Location: LCCOMB_X23_Y10_N28
\bcd_1|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_1|Mux4~0_combout\ = (\counter_1|unit_counter\(1) & (\counter_1|unit_counter\(0) & (!\counter_1|unit_counter\(3)))) # (!\counter_1|unit_counter\(1) & ((\counter_1|unit_counter\(2) & ((!\counter_1|unit_counter\(3)))) # (!\counter_1|unit_counter\(2) & 
-- (\counter_1|unit_counter\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(0),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(2),
	datad => \counter_1|unit_counter\(1),
	combout => \bcd_1|Mux4~0_combout\);

-- Location: FF_X23_Y10_N29
\bcd_1|seven_o[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_1|Mux4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_1|seven_o\(2));

-- Location: LCCOMB_X25_Y9_N10
\four_digit_mux_1|Mux8~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux8~1_combout\ = (\four_digit_mux_1|Mux8~0_combout\ & (((\bcd_1|seven_o\(2)) # (!\four_digit_mux_1|period_display\(17))))) # (!\four_digit_mux_1|Mux8~0_combout\ & (\bcd_2|seven_o\(2) & ((\four_digit_mux_1|period_display\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|Mux8~0_combout\,
	datab => \bcd_2|seven_o\(2),
	datac => \bcd_1|seven_o\(2),
	datad => \four_digit_mux_1|period_display\(17),
	combout => \four_digit_mux_1|Mux8~1_combout\);

-- Location: LCCOMB_X23_Y10_N26
\bcd_1|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_1|Mux3~0_combout\ = (!\counter_1|unit_counter\(3) & ((\counter_1|unit_counter\(0) & (\counter_1|unit_counter\(2) $ (!\counter_1|unit_counter\(1)))) # (!\counter_1|unit_counter\(0) & (\counter_1|unit_counter\(2) & !\counter_1|unit_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(0),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(2),
	datad => \counter_1|unit_counter\(1),
	combout => \bcd_1|Mux3~0_combout\);

-- Location: FF_X23_Y10_N27
\bcd_1|seven_o[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_1|Mux3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_1|seven_o\(3));

-- Location: LCCOMB_X24_Y13_N28
\bcd_3|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_3|Mux3~0_combout\ = (!\counter_1|hundred_counter\(3) & ((\counter_1|hundred_counter\(0) & (\counter_1|hundred_counter\(2) $ (!\counter_1|hundred_counter\(1)))) # (!\counter_1|hundred_counter\(0) & (\counter_1|hundred_counter\(2) & 
-- !\counter_1|hundred_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(0),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(2),
	datad => \counter_1|hundred_counter\(1),
	combout => \bcd_3|Mux3~0_combout\);

-- Location: FF_X24_Y13_N29
\bcd_3|seven_o[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_3|Mux3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_3|seven_o\(3));

-- Location: LCCOMB_X26_Y11_N22
\bcd_4|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_4|Mux3~0_combout\ = (!\counter_1|thousand_counter\(3) & ((\counter_1|thousand_counter\(0) & (\counter_1|thousand_counter\(2) $ (!\counter_1|thousand_counter\(1)))) # (!\counter_1|thousand_counter\(0) & (\counter_1|thousand_counter\(2) & 
-- !\counter_1|thousand_counter\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(0),
	datab => \counter_1|thousand_counter\(3),
	datac => \counter_1|thousand_counter\(2),
	datad => \counter_1|thousand_counter\(1),
	combout => \bcd_4|Mux3~0_combout\);

-- Location: FF_X26_Y11_N23
\bcd_4|seven_o[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_4|Mux3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_4|seven_o\(3));

-- Location: LCCOMB_X25_Y9_N8
\bcd_2|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_2|Mux3~0_combout\ = (!\counter_1|tens_counter\(3) & ((\counter_1|tens_counter\(0) & (\counter_1|tens_counter\(1) $ (!\counter_1|tens_counter\(2)))) # (!\counter_1|tens_counter\(0) & (!\counter_1|tens_counter\(1) & \counter_1|tens_counter\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(0),
	datab => \counter_1|tens_counter\(1),
	datac => \counter_1|tens_counter\(2),
	datad => \counter_1|tens_counter\(3),
	combout => \bcd_2|Mux3~0_combout\);

-- Location: FF_X25_Y9_N9
\bcd_2|seven_o[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_2|Mux3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_2|seven_o\(3));

-- Location: LCCOMB_X25_Y9_N18
\four_digit_mux_1|Mux7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux7~0_combout\ = (\four_digit_mux_1|period_display\(17) & ((\four_digit_mux_1|period_display\(16)) # ((\bcd_2|seven_o\(3))))) # (!\four_digit_mux_1|period_display\(17) & (!\four_digit_mux_1|period_display\(16) & (\bcd_4|seven_o\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(17),
	datab => \four_digit_mux_1|period_display\(16),
	datac => \bcd_4|seven_o\(3),
	datad => \bcd_2|seven_o\(3),
	combout => \four_digit_mux_1|Mux7~0_combout\);

-- Location: LCCOMB_X23_Y10_N8
\four_digit_mux_1|Mux7~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux7~1_combout\ = (\four_digit_mux_1|Mux7~0_combout\ & ((\bcd_1|seven_o\(3)) # ((!\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|Mux7~0_combout\ & (((\bcd_3|seven_o\(3) & \four_digit_mux_1|period_display\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_1|seven_o\(3),
	datab => \bcd_3|seven_o\(3),
	datac => \four_digit_mux_1|Mux7~0_combout\,
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux7~1_combout\);

-- Location: LCCOMB_X23_Y10_N18
\bcd_1|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_1|Mux2~0_combout\ = (!\counter_1|unit_counter\(0) & ((\counter_1|unit_counter\(3) & ((\counter_1|unit_counter\(2)))) # (!\counter_1|unit_counter\(3) & (\counter_1|unit_counter\(1) & !\counter_1|unit_counter\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(1),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(0),
	datad => \counter_1|unit_counter\(2),
	combout => \bcd_1|Mux2~0_combout\);

-- Location: FF_X23_Y10_N19
\bcd_1|seven_o[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_1|Mux2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_1|seven_o\(4));

-- Location: LCCOMB_X25_Y9_N12
\bcd_2|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_2|Mux2~0_combout\ = (!\counter_1|tens_counter\(0) & ((\counter_1|tens_counter\(2) & ((\counter_1|tens_counter\(3)))) # (!\counter_1|tens_counter\(2) & (\counter_1|tens_counter\(1) & !\counter_1|tens_counter\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(1),
	datab => \counter_1|tens_counter\(2),
	datac => \counter_1|tens_counter\(0),
	datad => \counter_1|tens_counter\(3),
	combout => \bcd_2|Mux2~0_combout\);

-- Location: FF_X25_Y9_N13
\bcd_2|seven_o[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_2|Mux2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_2|seven_o\(4));

-- Location: LCCOMB_X26_Y11_N4
\bcd_4|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_4|Mux2~0_combout\ = (!\counter_1|thousand_counter\(0) & ((\counter_1|thousand_counter\(2) & ((\counter_1|thousand_counter\(3)))) # (!\counter_1|thousand_counter\(2) & (\counter_1|thousand_counter\(1) & !\counter_1|thousand_counter\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|thousand_counter\(1),
	datab => \counter_1|thousand_counter\(2),
	datac => \counter_1|thousand_counter\(0),
	datad => \counter_1|thousand_counter\(3),
	combout => \bcd_4|Mux2~0_combout\);

-- Location: FF_X26_Y11_N5
\bcd_4|seven_o[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_4|Mux2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_4|seven_o\(4));

-- Location: LCCOMB_X24_Y13_N14
\bcd_3|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_3|Mux2~0_combout\ = (!\counter_1|hundred_counter\(0) & ((\counter_1|hundred_counter\(3) & ((\counter_1|hundred_counter\(2)))) # (!\counter_1|hundred_counter\(3) & (\counter_1|hundred_counter\(1) & !\counter_1|hundred_counter\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(1),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(0),
	datad => \counter_1|hundred_counter\(2),
	combout => \bcd_3|Mux2~0_combout\);

-- Location: FF_X24_Y13_N15
\bcd_3|seven_o[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_3|Mux2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_3|seven_o\(4));

-- Location: LCCOMB_X25_Y13_N4
\four_digit_mux_1|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux6~0_combout\ = (\four_digit_mux_1|period_display\(16) & (((\four_digit_mux_1|period_display\(17)) # (\bcd_3|seven_o\(4))))) # (!\four_digit_mux_1|period_display\(16) & (\bcd_4|seven_o\(4) & (!\four_digit_mux_1|period_display\(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|period_display\(16),
	datab => \bcd_4|seven_o\(4),
	datac => \four_digit_mux_1|period_display\(17),
	datad => \bcd_3|seven_o\(4),
	combout => \four_digit_mux_1|Mux6~0_combout\);

-- Location: LCCOMB_X24_Y13_N16
\four_digit_mux_1|Mux6~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux6~1_combout\ = (\four_digit_mux_1|period_display\(17) & ((\four_digit_mux_1|Mux6~0_combout\ & (\bcd_1|seven_o\(4))) # (!\four_digit_mux_1|Mux6~0_combout\ & ((\bcd_2|seven_o\(4)))))) # (!\four_digit_mux_1|period_display\(17) & 
-- (((\four_digit_mux_1|Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_1|seven_o\(4),
	datab => \bcd_2|seven_o\(4),
	datac => \four_digit_mux_1|period_display\(17),
	datad => \four_digit_mux_1|Mux6~0_combout\,
	combout => \four_digit_mux_1|Mux6~1_combout\);

-- Location: LCCOMB_X25_Y9_N14
\bcd_2|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_2|Mux1~0_combout\ = (\counter_1|tens_counter\(2) & (\counter_1|tens_counter\(0) $ (((\counter_1|tens_counter\(1)) # (\counter_1|tens_counter\(3)))))) # (!\counter_1|tens_counter\(2) & (\counter_1|tens_counter\(1) & (\counter_1|tens_counter\(0) & 
-- \counter_1|tens_counter\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(1),
	datab => \counter_1|tens_counter\(2),
	datac => \counter_1|tens_counter\(0),
	datad => \counter_1|tens_counter\(3),
	combout => \bcd_2|Mux1~0_combout\);

-- Location: FF_X25_Y9_N15
\bcd_2|seven_o[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_2|Mux1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_2|seven_o\(5));

-- Location: LCCOMB_X23_Y10_N12
\four_digit_mux_1|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux5~0_combout\ = (\four_digit_mux_1|period_display\(17) & (((\bcd_2|seven_o\(5)) # (\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|period_display\(17) & (\bcd_4|seven_o\(5) & ((!\four_digit_mux_1|period_display\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_4|seven_o\(5),
	datab => \bcd_2|seven_o\(5),
	datac => \four_digit_mux_1|period_display\(17),
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux5~0_combout\);

-- Location: LCCOMB_X24_Y13_N18
\bcd_3|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_3|Mux1~0_combout\ = (\counter_1|hundred_counter\(2) & (\counter_1|hundred_counter\(0) $ (((\counter_1|hundred_counter\(1)) # (\counter_1|hundred_counter\(3)))))) # (!\counter_1|hundred_counter\(2) & (\counter_1|hundred_counter\(1) & 
-- (\counter_1|hundred_counter\(3) & \counter_1|hundred_counter\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(1),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(0),
	datad => \counter_1|hundred_counter\(2),
	combout => \bcd_3|Mux1~0_combout\);

-- Location: FF_X24_Y13_N19
\bcd_3|seven_o[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_3|Mux1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_3|seven_o\(5));

-- Location: LCCOMB_X23_Y10_N22
\bcd_1|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_1|Mux1~0_combout\ = (\counter_1|unit_counter\(2) & (\counter_1|unit_counter\(0) $ (((\counter_1|unit_counter\(1)) # (\counter_1|unit_counter\(3)))))) # (!\counter_1|unit_counter\(2) & (\counter_1|unit_counter\(1) & (\counter_1|unit_counter\(3) & 
-- \counter_1|unit_counter\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(1),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(0),
	datad => \counter_1|unit_counter\(2),
	combout => \bcd_1|Mux1~0_combout\);

-- Location: FF_X23_Y10_N23
\bcd_1|seven_o[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_1|Mux1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_1|seven_o\(5));

-- Location: LCCOMB_X23_Y10_N20
\four_digit_mux_1|Mux5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux5~1_combout\ = (\four_digit_mux_1|Mux5~0_combout\ & (((\bcd_1|seven_o\(5)) # (!\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|Mux5~0_combout\ & (\bcd_3|seven_o\(5) & ((\four_digit_mux_1|period_display\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \four_digit_mux_1|Mux5~0_combout\,
	datab => \bcd_3|seven_o\(5),
	datac => \bcd_1|seven_o\(5),
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux5~1_combout\);

-- Location: LCCOMB_X23_Y10_N30
\bcd_1|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_1|Mux0~0_combout\ = (\counter_1|unit_counter\(3) & (\counter_1|unit_counter\(0) & (\counter_1|unit_counter\(2) $ (\counter_1|unit_counter\(1))))) # (!\counter_1|unit_counter\(3) & (!\counter_1|unit_counter\(1) & (\counter_1|unit_counter\(0) $ 
-- (\counter_1|unit_counter\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|unit_counter\(0),
	datab => \counter_1|unit_counter\(3),
	datac => \counter_1|unit_counter\(2),
	datad => \counter_1|unit_counter\(1),
	combout => \bcd_1|Mux0~0_combout\);

-- Location: FF_X23_Y10_N31
\bcd_1|seven_o[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_1|Mux0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_1|seven_o\(6));

-- Location: LCCOMB_X25_Y9_N28
\bcd_2|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_2|Mux0~0_combout\ = (\counter_1|tens_counter\(2) & (!\counter_1|tens_counter\(1) & (\counter_1|tens_counter\(0) $ (!\counter_1|tens_counter\(3))))) # (!\counter_1|tens_counter\(2) & (\counter_1|tens_counter\(0) & (\counter_1|tens_counter\(1) $ 
-- (!\counter_1|tens_counter\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|tens_counter\(0),
	datab => \counter_1|tens_counter\(1),
	datac => \counter_1|tens_counter\(2),
	datad => \counter_1|tens_counter\(3),
	combout => \bcd_2|Mux0~0_combout\);

-- Location: FF_X25_Y9_N29
\bcd_2|seven_o[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_2|Mux0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_2|seven_o\(6));

-- Location: LCCOMB_X24_Y13_N8
\bcd_3|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bcd_3|Mux0~0_combout\ = (\counter_1|hundred_counter\(3) & (\counter_1|hundred_counter\(0) & (\counter_1|hundred_counter\(2) $ (\counter_1|hundred_counter\(1))))) # (!\counter_1|hundred_counter\(3) & (!\counter_1|hundred_counter\(1) & 
-- (\counter_1|hundred_counter\(0) $ (\counter_1|hundred_counter\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \counter_1|hundred_counter\(0),
	datab => \counter_1|hundred_counter\(3),
	datac => \counter_1|hundred_counter\(2),
	datad => \counter_1|hundred_counter\(1),
	combout => \bcd_3|Mux0~0_combout\);

-- Location: FF_X24_Y13_N9
\bcd_3|seven_o[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clock_i~inputclkctrl_outclk\,
	d => \bcd_3|Mux0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bcd_3|seven_o\(6));

-- Location: LCCOMB_X24_Y13_N26
\four_digit_mux_1|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux4~0_combout\ = (\four_digit_mux_1|period_display\(17) & (((\four_digit_mux_1|period_display\(16))))) # (!\four_digit_mux_1|period_display\(17) & ((\four_digit_mux_1|period_display\(16) & ((\bcd_3|seven_o\(6)))) # 
-- (!\four_digit_mux_1|period_display\(16) & (\bcd_4|seven_o\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_4|seven_o\(6),
	datab => \four_digit_mux_1|period_display\(17),
	datac => \bcd_3|seven_o\(6),
	datad => \four_digit_mux_1|period_display\(16),
	combout => \four_digit_mux_1|Mux4~0_combout\);

-- Location: LCCOMB_X25_Y9_N30
\four_digit_mux_1|Mux4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux4~1_combout\ = (\four_digit_mux_1|Mux4~0_combout\ & ((\bcd_1|seven_o\(6)) # ((!\four_digit_mux_1|period_display\(17))))) # (!\four_digit_mux_1|Mux4~0_combout\ & (((\bcd_2|seven_o\(6) & \four_digit_mux_1|period_display\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd_1|seven_o\(6),
	datab => \bcd_2|seven_o\(6),
	datac => \four_digit_mux_1|Mux4~0_combout\,
	datad => \four_digit_mux_1|period_display\(17),
	combout => \four_digit_mux_1|Mux4~1_combout\);

-- Location: LCCOMB_X28_Y8_N26
\four_digit_mux_1|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux3~0_combout\ = (\four_digit_mux_1|period_display\(16)) # (\four_digit_mux_1|period_display\(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \four_digit_mux_1|period_display\(16),
	datad => \four_digit_mux_1|period_display\(17),
	combout => \four_digit_mux_1|Mux3~0_combout\);

-- Location: LCCOMB_X28_Y8_N28
\four_digit_mux_1|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux2~0_combout\ = (\four_digit_mux_1|period_display\(17)) # (!\four_digit_mux_1|period_display\(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \four_digit_mux_1|period_display\(16),
	datad => \four_digit_mux_1|period_display\(17),
	combout => \four_digit_mux_1|Mux2~0_combout\);

-- Location: LCCOMB_X28_Y8_N22
\four_digit_mux_1|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux1~0_combout\ = (\four_digit_mux_1|period_display\(16)) # (!\four_digit_mux_1|period_display\(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \four_digit_mux_1|period_display\(16),
	datad => \four_digit_mux_1|period_display\(17),
	combout => \four_digit_mux_1|Mux1~0_combout\);

-- Location: LCCOMB_X28_Y8_N20
\four_digit_mux_1|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \four_digit_mux_1|Mux0~0_combout\ = (!\four_digit_mux_1|period_display\(17)) # (!\four_digit_mux_1|period_display\(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \four_digit_mux_1|period_display\(16),
	datad => \four_digit_mux_1|period_display\(17),
	combout => \four_digit_mux_1|Mux0~0_combout\);

ww_digit_o(0) <= \digit_o[0]~output_o\;

ww_digit_o(1) <= \digit_o[1]~output_o\;

ww_digit_o(2) <= \digit_o[2]~output_o\;

ww_digit_o(3) <= \digit_o[3]~output_o\;

ww_digit_o(4) <= \digit_o[4]~output_o\;

ww_digit_o(5) <= \digit_o[5]~output_o\;

ww_digit_o(6) <= \digit_o[6]~output_o\;

ww_anode_o(0) <= \anode_o[0]~output_o\;

ww_anode_o(1) <= \anode_o[1]~output_o\;

ww_anode_o(2) <= \anode_o[2]~output_o\;

ww_anode_o(3) <= \anode_o[3]~output_o\;
END structure;


