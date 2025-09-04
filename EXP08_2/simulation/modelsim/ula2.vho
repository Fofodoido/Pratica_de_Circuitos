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

-- DATE "07/02/2025 17:04:02"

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

ENTITY 	ula2 IS
    PORT (
	clk : IN std_logic;
	rst : IN std_logic;
	A : IN std_logic;
	B : IN std_logic;
	SEL : IN std_logic;
	c_out : OUT std_logic;
	over : OUT std_logic;
	oper : OUT std_logic_vector(1 DOWNTO 0);
	display : OUT std_logic_vector(6 DOWNTO 0);
	anode : OUT std_logic_vector(3 DOWNTO 0)
	);
END ula2;

-- Design Ports Information
-- c_out	=>  Location: PIN_E10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- over	=>  Location: PIN_F9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- oper[0]	=>  Location: PIN_D9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- oper[1]	=>  Location: PIN_C9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- display[0]	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- display[1]	=>  Location: PIN_N12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- display[2]	=>  Location: PIN_P15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- display[3]	=>  Location: PIN_T15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- display[4]	=>  Location: PIN_P16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- display[5]	=>  Location: PIN_N16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- display[6]	=>  Location: PIN_R14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode[0]	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode[1]	=>  Location: PIN_P9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode[2]	=>  Location: PIN_M10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- anode[3]	=>  Location: PIN_N11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_N13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SEL	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B	=>  Location: PIN_M16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ula2 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_A : std_logic;
SIGNAL ww_B : std_logic;
SIGNAL ww_SEL : std_logic;
SIGNAL ww_c_out : std_logic;
SIGNAL ww_over : std_logic;
SIGNAL ww_oper : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_display : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_anode : std_logic_vector(3 DOWNTO 0);
SIGNAL \slow_clk~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Add4~0_combout\ : std_logic;
SIGNAL \Add4~12_combout\ : std_logic;
SIGNAL \Add4~18_combout\ : std_logic;
SIGNAL \Add4~26_combout\ : std_logic;
SIGNAL \Add4~28_combout\ : std_logic;
SIGNAL \Add4~36_combout\ : std_logic;
SIGNAL \Add4~38_combout\ : std_logic;
SIGNAL \Add4~40_combout\ : std_logic;
SIGNAL \Add4~42_combout\ : std_logic;
SIGNAL \Add4~44_combout\ : std_logic;
SIGNAL \Add4~46_combout\ : std_logic;
SIGNAL \Add4~48_combout\ : std_logic;
SIGNAL \Add4~58_combout\ : std_logic;
SIGNAL \Add4~61\ : std_logic;
SIGNAL \Add4~62_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Add0~1\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \Add0~3\ : std_logic;
SIGNAL \Add0~4_combout\ : std_logic;
SIGNAL \Add0~5\ : std_logic;
SIGNAL \Add0~6_combout\ : std_logic;
SIGNAL \Add0~7\ : std_logic;
SIGNAL \Add0~8_combout\ : std_logic;
SIGNAL \Add0~9\ : std_logic;
SIGNAL \Add0~10_combout\ : std_logic;
SIGNAL \Add0~11\ : std_logic;
SIGNAL \Add0~12_combout\ : std_logic;
SIGNAL \Add0~13\ : std_logic;
SIGNAL \Add0~14_combout\ : std_logic;
SIGNAL \Add0~15\ : std_logic;
SIGNAL \Add0~16_combout\ : std_logic;
SIGNAL \Add0~17\ : std_logic;
SIGNAL \Add0~18_combout\ : std_logic;
SIGNAL \Add0~19\ : std_logic;
SIGNAL \Add0~20_combout\ : std_logic;
SIGNAL \Add0~21\ : std_logic;
SIGNAL \Add0~22_combout\ : std_logic;
SIGNAL \Add0~23\ : std_logic;
SIGNAL \Add0~24_combout\ : std_logic;
SIGNAL \Add0~25\ : std_logic;
SIGNAL \Add0~26_combout\ : std_logic;
SIGNAL \Add0~27\ : std_logic;
SIGNAL \Add0~28_combout\ : std_logic;
SIGNAL \Add0~29\ : std_logic;
SIGNAL \Add0~30_combout\ : std_logic;
SIGNAL \Add0~31\ : std_logic;
SIGNAL \Add0~32_combout\ : std_logic;
SIGNAL \Add0~33\ : std_logic;
SIGNAL \Add0~34_combout\ : std_logic;
SIGNAL \Add0~35\ : std_logic;
SIGNAL \Add0~36_combout\ : std_logic;
SIGNAL \Add0~37\ : std_logic;
SIGNAL \Add0~38_combout\ : std_logic;
SIGNAL \Add0~39\ : std_logic;
SIGNAL \Add0~40_combout\ : std_logic;
SIGNAL \Add0~41\ : std_logic;
SIGNAL \Add0~42_combout\ : std_logic;
SIGNAL \Add0~43\ : std_logic;
SIGNAL \Add0~44_combout\ : std_logic;
SIGNAL \Add0~45\ : std_logic;
SIGNAL \Add0~46_combout\ : std_logic;
SIGNAL \Add0~47\ : std_logic;
SIGNAL \Add0~48_combout\ : std_logic;
SIGNAL \Add0~49\ : std_logic;
SIGNAL \Add0~50_combout\ : std_logic;
SIGNAL \Add0~51\ : std_logic;
SIGNAL \Add0~52_combout\ : std_logic;
SIGNAL \Add0~53\ : std_logic;
SIGNAL \Add0~54_combout\ : std_logic;
SIGNAL \Add0~55\ : std_logic;
SIGNAL \Add0~56_combout\ : std_logic;
SIGNAL \Add0~57\ : std_logic;
SIGNAL \Add0~58_combout\ : std_logic;
SIGNAL \Add0~59\ : std_logic;
SIGNAL \Add0~60_combout\ : std_logic;
SIGNAL \Add0~61\ : std_logic;
SIGNAL \Add0~62_combout\ : std_logic;
SIGNAL \Mux6~2_combout\ : std_logic;
SIGNAL \c_out~0_combout\ : std_logic;
SIGNAL \over~3_combout\ : std_logic;
SIGNAL \Equal3~2_combout\ : std_logic;
SIGNAL \Equal3~6_combout\ : std_logic;
SIGNAL \Equal3~7_combout\ : std_logic;
SIGNAL \slow_clk~q\ : std_logic;
SIGNAL \result~0_combout\ : std_logic;
SIGNAL \debounce_count[0]~12_combout\ : std_logic;
SIGNAL \debounce_count[13]~18_combout\ : std_logic;
SIGNAL \debounce_count[21]~24_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \Equal0~4_combout\ : std_logic;
SIGNAL \Equal0~5_combout\ : std_logic;
SIGNAL \Equal0~6_combout\ : std_logic;
SIGNAL \Equal0~7_combout\ : std_logic;
SIGNAL \Equal0~8_combout\ : std_logic;
SIGNAL \Equal0~9_combout\ : std_logic;
SIGNAL \slow_clk~0_combout\ : std_logic;
SIGNAL \clk_div~0_combout\ : std_logic;
SIGNAL \clk_div~1_combout\ : std_logic;
SIGNAL \clk_div~2_combout\ : std_logic;
SIGNAL \clk_div~3_combout\ : std_logic;
SIGNAL \clk_div~4_combout\ : std_logic;
SIGNAL \clk_div~5_combout\ : std_logic;
SIGNAL \clk_div~6_combout\ : std_logic;
SIGNAL \slow_clk~clkctrl_outclk\ : std_logic;
SIGNAL \slow_clk~feeder_combout\ : std_logic;
SIGNAL \c_out~output_o\ : std_logic;
SIGNAL \over~output_o\ : std_logic;
SIGNAL \oper[0]~output_o\ : std_logic;
SIGNAL \oper[1]~output_o\ : std_logic;
SIGNAL \display[0]~output_o\ : std_logic;
SIGNAL \display[1]~output_o\ : std_logic;
SIGNAL \display[2]~output_o\ : std_logic;
SIGNAL \display[3]~output_o\ : std_logic;
SIGNAL \display[4]~output_o\ : std_logic;
SIGNAL \display[5]~output_o\ : std_logic;
SIGNAL \display[6]~output_o\ : std_logic;
SIGNAL \anode[0]~output_o\ : std_logic;
SIGNAL \anode[1]~output_o\ : std_logic;
SIGNAL \anode[2]~output_o\ : std_logic;
SIGNAL \anode[3]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \b_value~0_combout\ : std_logic;
SIGNAL \B~input_o\ : std_logic;
SIGNAL \B_sync~feeder_combout\ : std_logic;
SIGNAL \B_sync~q\ : std_logic;
SIGNAL \B_reg~feeder_combout\ : std_logic;
SIGNAL \B_reg~q\ : std_logic;
SIGNAL \B_last~q\ : std_logic;
SIGNAL \A~input_o\ : std_logic;
SIGNAL \A_sync~feeder_combout\ : std_logic;
SIGNAL \A_sync~q\ : std_logic;
SIGNAL \A_reg~q\ : std_logic;
SIGNAL \A_last~q\ : std_logic;
SIGNAL \process_2~0_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \SEL~input_o\ : std_logic;
SIGNAL \SEL_sync~q\ : std_logic;
SIGNAL \SEL_reg~q\ : std_logic;
SIGNAL \SEL_last~q\ : std_logic;
SIGNAL \operation[0]~1_combout\ : std_logic;
SIGNAL \debounce_count[27]~7_combout\ : std_logic;
SIGNAL \debounce_count[27]~8_combout\ : std_logic;
SIGNAL \debounce_count[27]~6_combout\ : std_logic;
SIGNAL \debounce_count[23]~26_combout\ : std_logic;
SIGNAL \debounce_count[22]~25_combout\ : std_logic;
SIGNAL \debounce_count[24]~27_combout\ : std_logic;
SIGNAL \Equal3~5_combout\ : std_logic;
SIGNAL \debounce_count[9]~3_combout\ : std_logic;
SIGNAL \debounce_count[14]~4_combout\ : std_logic;
SIGNAL \Add4~1\ : std_logic;
SIGNAL \Add4~3\ : std_logic;
SIGNAL \Add4~4_combout\ : std_logic;
SIGNAL \debounce_count[2]~10_combout\ : std_logic;
SIGNAL \Add4~5\ : std_logic;
SIGNAL \Add4~6_combout\ : std_logic;
SIGNAL \debounce_count[3]~9_combout\ : std_logic;
SIGNAL \Add4~7\ : std_logic;
SIGNAL \Add4~8_combout\ : std_logic;
SIGNAL \debounce_count[4]~0_combout\ : std_logic;
SIGNAL \debounce_count[6]~1_combout\ : std_logic;
SIGNAL \Add4~9\ : std_logic;
SIGNAL \Add4~10_combout\ : std_logic;
SIGNAL \debounce_count[5]~13_combout\ : std_logic;
SIGNAL \Add4~11\ : std_logic;
SIGNAL \Add4~13\ : std_logic;
SIGNAL \Add4~15\ : std_logic;
SIGNAL \Add4~16_combout\ : std_logic;
SIGNAL \debounce_count[8]~2_combout\ : std_logic;
SIGNAL \debounce_count[29]~32_combout\ : std_logic;
SIGNAL \debounce_count[18]~21_combout\ : std_logic;
SIGNAL \Add4~17\ : std_logic;
SIGNAL \Add4~19\ : std_logic;
SIGNAL \Add4~20_combout\ : std_logic;
SIGNAL \debounce_count[10]~15_combout\ : std_logic;
SIGNAL \Add4~21\ : std_logic;
SIGNAL \Add4~22_combout\ : std_logic;
SIGNAL \debounce_count[11]~16_combout\ : std_logic;
SIGNAL \Add4~23\ : std_logic;
SIGNAL \Add4~24_combout\ : std_logic;
SIGNAL \debounce_count[12]~17_combout\ : std_logic;
SIGNAL \Add4~25\ : std_logic;
SIGNAL \Add4~27\ : std_logic;
SIGNAL \Add4~29\ : std_logic;
SIGNAL \Add4~30_combout\ : std_logic;
SIGNAL \debounce_count[15]~5_combout\ : std_logic;
SIGNAL \Add4~31\ : std_logic;
SIGNAL \Add4~32_combout\ : std_logic;
SIGNAL \debounce_count[16]~19_combout\ : std_logic;
SIGNAL \Add4~33\ : std_logic;
SIGNAL \Add4~34_combout\ : std_logic;
SIGNAL \debounce_count[17]~20_combout\ : std_logic;
SIGNAL \Add4~35\ : std_logic;
SIGNAL \Add4~37\ : std_logic;
SIGNAL \Add4~39\ : std_logic;
SIGNAL \Add4~41\ : std_logic;
SIGNAL \Add4~43\ : std_logic;
SIGNAL \Add4~45\ : std_logic;
SIGNAL \Add4~47\ : std_logic;
SIGNAL \Add4~49\ : std_logic;
SIGNAL \Add4~50_combout\ : std_logic;
SIGNAL \debounce_count[25]~28_combout\ : std_logic;
SIGNAL \Add4~51\ : std_logic;
SIGNAL \Add4~52_combout\ : std_logic;
SIGNAL \debounce_count[26]~29_combout\ : std_logic;
SIGNAL \Add4~53\ : std_logic;
SIGNAL \Add4~54_combout\ : std_logic;
SIGNAL \debounce_count[27]~30_combout\ : std_logic;
SIGNAL \Add4~55\ : std_logic;
SIGNAL \Add4~56_combout\ : std_logic;
SIGNAL \debounce_count[28]~31_combout\ : std_logic;
SIGNAL \Add4~57\ : std_logic;
SIGNAL \Add4~59\ : std_logic;
SIGNAL \Add4~60_combout\ : std_logic;
SIGNAL \debounce_count[30]~33_combout\ : std_logic;
SIGNAL \Equal3~8_combout\ : std_logic;
SIGNAL \Equal3~9_combout\ : std_logic;
SIGNAL \debounce_count[20]~23_combout\ : std_logic;
SIGNAL \debounce_count[19]~22_combout\ : std_logic;
SIGNAL \Equal3~3_combout\ : std_logic;
SIGNAL \Add4~14_combout\ : std_logic;
SIGNAL \debounce_count[7]~14_combout\ : std_logic;
SIGNAL \Equal3~1_combout\ : std_logic;
SIGNAL \Add4~2_combout\ : std_logic;
SIGNAL \debounce_count[1]~11_combout\ : std_logic;
SIGNAL \Equal3~0_combout\ : std_logic;
SIGNAL \Equal3~4_combout\ : std_logic;
SIGNAL \Equal3~11_combout\ : std_logic;
SIGNAL \debounce_count[31]~34_combout\ : std_logic;
SIGNAL \Equal3~10_combout\ : std_logic;
SIGNAL \b_value[0]~1_combout\ : std_logic;
SIGNAL \b_value[0]~2_combout\ : std_logic;
SIGNAL \b_value~3_combout\ : std_logic;
SIGNAL \Add2~0_combout\ : std_logic;
SIGNAL \b_value~4_combout\ : std_logic;
SIGNAL \b_value~5_combout\ : std_logic;
SIGNAL \a_value~0_combout\ : std_logic;
SIGNAL \a_value[1]~1_combout\ : std_logic;
SIGNAL \Add1~0_combout\ : std_logic;
SIGNAL \a_value~4_combout\ : std_logic;
SIGNAL \a_value[1]~2_combout\ : std_logic;
SIGNAL \a_value~3_combout\ : std_logic;
SIGNAL \Add6~1\ : std_logic;
SIGNAL \Add6~3\ : std_logic;
SIGNAL \Add6~5\ : std_logic;
SIGNAL \Add6~7\ : std_logic;
SIGNAL \Add6~8_combout\ : std_logic;
SIGNAL \operation~0_combout\ : std_logic;
SIGNAL \a_value~5_combout\ : std_logic;
SIGNAL \Add5~1\ : std_logic;
SIGNAL \Add5~3\ : std_logic;
SIGNAL \Add5~5\ : std_logic;
SIGNAL \Add5~7\ : std_logic;
SIGNAL \Add5~8_combout\ : std_logic;
SIGNAL \c_out~1_combout\ : std_logic;
SIGNAL \c_out~reg0_q\ : std_logic;
SIGNAL \operation~2_combout\ : std_logic;
SIGNAL \Add5~6_combout\ : std_logic;
SIGNAL \over~2_combout\ : std_logic;
SIGNAL \over~4_combout\ : std_logic;
SIGNAL \over~reg0_q\ : std_logic;
SIGNAL \Add5~4_combout\ : std_logic;
SIGNAL \Add6~4_combout\ : std_logic;
SIGNAL \result~4_combout\ : std_logic;
SIGNAL \result~5_combout\ : std_logic;
SIGNAL \anode_sel[0]~1_combout\ : std_logic;
SIGNAL \Add6~6_combout\ : std_logic;
SIGNAL \result~6_combout\ : std_logic;
SIGNAL \result~7_combout\ : std_logic;
SIGNAL \negative~0_combout\ : std_logic;
SIGNAL \negative~q\ : std_logic;
SIGNAL \Mux8~2_combout\ : std_logic;
SIGNAL \Add6~0_combout\ : std_logic;
SIGNAL \Add5~0_combout\ : std_logic;
SIGNAL \result~1_combout\ : std_logic;
SIGNAL \anode_sel[1]~0_combout\ : std_logic;
SIGNAL \Mux7~2_combout\ : std_logic;
SIGNAL \Mux7~3_combout\ : std_logic;
SIGNAL \Mux7~4_combout\ : std_logic;
SIGNAL \Mux8~3_combout\ : std_logic;
SIGNAL \Mux8~6_combout\ : std_logic;
SIGNAL \Mux8~5_combout\ : std_logic;
SIGNAL \Add5~2_combout\ : std_logic;
SIGNAL \Add6~2_combout\ : std_logic;
SIGNAL \result~2_combout\ : std_logic;
SIGNAL \result~3_combout\ : std_logic;
SIGNAL \Add8~0_combout\ : std_logic;
SIGNAL \Mux6~3_combout\ : std_logic;
SIGNAL \Mux6~4_combout\ : std_logic;
SIGNAL \Mux9~0_combout\ : std_logic;
SIGNAL \Mux9~1_combout\ : std_logic;
SIGNAL \Mux16~0_combout\ : std_logic;
SIGNAL \Mux15~0_combout\ : std_logic;
SIGNAL \Mux14~0_combout\ : std_logic;
SIGNAL \Mux13~0_combout\ : std_logic;
SIGNAL \Mux12~0_combout\ : std_logic;
SIGNAL \Mux11~0_combout\ : std_logic;
SIGNAL \Mux10~0_combout\ : std_logic;
SIGNAL \Equal8~0_combout\ : std_logic;
SIGNAL \Equal7~0_combout\ : std_logic;
SIGNAL \Mux8~4_combout\ : std_logic;
SIGNAL \anode~0_combout\ : std_logic;
SIGNAL result : std_logic_vector(3 DOWNTO 0);
SIGNAL operation : std_logic_vector(1 DOWNTO 0);
SIGNAL debounce_count : std_logic_vector(31 DOWNTO 0);
SIGNAL clk_div : std_logic_vector(31 DOWNTO 0);
SIGNAL b_value : std_logic_vector(3 DOWNTO 0);
SIGNAL anode_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL a_value : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_rst~input_o\ : std_logic;
SIGNAL \ALT_INV_Equal7~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux16~0_combout\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst <= rst;
ww_A <= A;
ww_B <= B;
ww_SEL <= SEL;
c_out <= ww_c_out;
over <= ww_over;
oper <= ww_oper;
display <= ww_display;
anode <= ww_anode;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\slow_clk~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \slow_clk~q\);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\ALT_INV_rst~input_o\ <= NOT \rst~input_o\;
\ALT_INV_Equal7~0_combout\ <= NOT \Equal7~0_combout\;
\ALT_INV_Mux16~0_combout\ <= NOT \Mux16~0_combout\;

-- Location: LCCOMB_X29_Y11_N0
\Add4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~0_combout\ = debounce_count(0) $ (VCC)
-- \Add4~1\ = CARRY(debounce_count(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(0),
	datad => VCC,
	combout => \Add4~0_combout\,
	cout => \Add4~1\);

-- Location: LCCOMB_X29_Y11_N12
\Add4~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~12_combout\ = (debounce_count(6) & ((GND) # (!\Add4~11\))) # (!debounce_count(6) & (\Add4~11\ $ (GND)))
-- \Add4~13\ = CARRY((debounce_count(6)) # (!\Add4~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(6),
	datad => VCC,
	cin => \Add4~11\,
	combout => \Add4~12_combout\,
	cout => \Add4~13\);

-- Location: LCCOMB_X29_Y11_N18
\Add4~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~18_combout\ = (debounce_count(9) & (\Add4~17\ & VCC)) # (!debounce_count(9) & (!\Add4~17\))
-- \Add4~19\ = CARRY((!debounce_count(9) & !\Add4~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(9),
	datad => VCC,
	cin => \Add4~17\,
	combout => \Add4~18_combout\,
	cout => \Add4~19\);

-- Location: LCCOMB_X29_Y11_N26
\Add4~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~26_combout\ = (debounce_count(13) & (\Add4~25\ & VCC)) # (!debounce_count(13) & (!\Add4~25\))
-- \Add4~27\ = CARRY((!debounce_count(13) & !\Add4~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(13),
	datad => VCC,
	cin => \Add4~25\,
	combout => \Add4~26_combout\,
	cout => \Add4~27\);

-- Location: LCCOMB_X29_Y11_N28
\Add4~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~28_combout\ = (debounce_count(14) & ((GND) # (!\Add4~27\))) # (!debounce_count(14) & (\Add4~27\ $ (GND)))
-- \Add4~29\ = CARRY((debounce_count(14)) # (!\Add4~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(14),
	datad => VCC,
	cin => \Add4~27\,
	combout => \Add4~28_combout\,
	cout => \Add4~29\);

-- Location: LCCOMB_X29_Y10_N4
\Add4~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~36_combout\ = (debounce_count(18) & ((GND) # (!\Add4~35\))) # (!debounce_count(18) & (\Add4~35\ $ (GND)))
-- \Add4~37\ = CARRY((debounce_count(18)) # (!\Add4~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(18),
	datad => VCC,
	cin => \Add4~35\,
	combout => \Add4~36_combout\,
	cout => \Add4~37\);

-- Location: LCCOMB_X29_Y10_N6
\Add4~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~38_combout\ = (debounce_count(19) & (\Add4~37\ & VCC)) # (!debounce_count(19) & (!\Add4~37\))
-- \Add4~39\ = CARRY((!debounce_count(19) & !\Add4~37\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(19),
	datad => VCC,
	cin => \Add4~37\,
	combout => \Add4~38_combout\,
	cout => \Add4~39\);

-- Location: LCCOMB_X29_Y10_N8
\Add4~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~40_combout\ = (debounce_count(20) & ((GND) # (!\Add4~39\))) # (!debounce_count(20) & (\Add4~39\ $ (GND)))
-- \Add4~41\ = CARRY((debounce_count(20)) # (!\Add4~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(20),
	datad => VCC,
	cin => \Add4~39\,
	combout => \Add4~40_combout\,
	cout => \Add4~41\);

-- Location: LCCOMB_X29_Y10_N10
\Add4~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~42_combout\ = (debounce_count(21) & (\Add4~41\ & VCC)) # (!debounce_count(21) & (!\Add4~41\))
-- \Add4~43\ = CARRY((!debounce_count(21) & !\Add4~41\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(21),
	datad => VCC,
	cin => \Add4~41\,
	combout => \Add4~42_combout\,
	cout => \Add4~43\);

-- Location: LCCOMB_X29_Y10_N12
\Add4~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~44_combout\ = (debounce_count(22) & ((GND) # (!\Add4~43\))) # (!debounce_count(22) & (\Add4~43\ $ (GND)))
-- \Add4~45\ = CARRY((debounce_count(22)) # (!\Add4~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(22),
	datad => VCC,
	cin => \Add4~43\,
	combout => \Add4~44_combout\,
	cout => \Add4~45\);

-- Location: LCCOMB_X29_Y10_N14
\Add4~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~46_combout\ = (debounce_count(23) & (\Add4~45\ & VCC)) # (!debounce_count(23) & (!\Add4~45\))
-- \Add4~47\ = CARRY((!debounce_count(23) & !\Add4~45\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(23),
	datad => VCC,
	cin => \Add4~45\,
	combout => \Add4~46_combout\,
	cout => \Add4~47\);

-- Location: LCCOMB_X29_Y10_N16
\Add4~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~48_combout\ = (debounce_count(24) & ((GND) # (!\Add4~47\))) # (!debounce_count(24) & (\Add4~47\ $ (GND)))
-- \Add4~49\ = CARRY((debounce_count(24)) # (!\Add4~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(24),
	datad => VCC,
	cin => \Add4~47\,
	combout => \Add4~48_combout\,
	cout => \Add4~49\);

-- Location: LCCOMB_X29_Y10_N26
\Add4~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~58_combout\ = (debounce_count(29) & (\Add4~57\ & VCC)) # (!debounce_count(29) & (!\Add4~57\))
-- \Add4~59\ = CARRY((!debounce_count(29) & !\Add4~57\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(29),
	datad => VCC,
	cin => \Add4~57\,
	combout => \Add4~58_combout\,
	cout => \Add4~59\);

-- Location: LCCOMB_X29_Y10_N28
\Add4~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~60_combout\ = (debounce_count(30) & ((GND) # (!\Add4~59\))) # (!debounce_count(30) & (\Add4~59\ $ (GND)))
-- \Add4~61\ = CARRY((debounce_count(30)) # (!\Add4~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(30),
	datad => VCC,
	cin => \Add4~59\,
	combout => \Add4~60_combout\,
	cout => \Add4~61\);

-- Location: LCCOMB_X29_Y10_N30
\Add4~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~62_combout\ = \Add4~61\ $ (!debounce_count(31))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => debounce_count(31),
	cin => \Add4~61\,
	combout => \Add4~62_combout\);

-- Location: LCCOMB_X25_Y11_N0
\Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = clk_div(0) $ (VCC)
-- \Add0~1\ = CARRY(clk_div(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(0),
	datad => VCC,
	combout => \Add0~0_combout\,
	cout => \Add0~1\);

-- Location: LCCOMB_X25_Y11_N2
\Add0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = (clk_div(1) & (!\Add0~1\)) # (!clk_div(1) & ((\Add0~1\) # (GND)))
-- \Add0~3\ = CARRY((!\Add0~1\) # (!clk_div(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(1),
	datad => VCC,
	cin => \Add0~1\,
	combout => \Add0~2_combout\,
	cout => \Add0~3\);

-- Location: LCCOMB_X25_Y11_N4
\Add0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = (clk_div(2) & (\Add0~3\ $ (GND))) # (!clk_div(2) & (!\Add0~3\ & VCC))
-- \Add0~5\ = CARRY((clk_div(2) & !\Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(2),
	datad => VCC,
	cin => \Add0~3\,
	combout => \Add0~4_combout\,
	cout => \Add0~5\);

-- Location: LCCOMB_X25_Y11_N6
\Add0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~6_combout\ = (clk_div(3) & (!\Add0~5\)) # (!clk_div(3) & ((\Add0~5\) # (GND)))
-- \Add0~7\ = CARRY((!\Add0~5\) # (!clk_div(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(3),
	datad => VCC,
	cin => \Add0~5\,
	combout => \Add0~6_combout\,
	cout => \Add0~7\);

-- Location: LCCOMB_X25_Y11_N8
\Add0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~8_combout\ = (clk_div(4) & (\Add0~7\ $ (GND))) # (!clk_div(4) & (!\Add0~7\ & VCC))
-- \Add0~9\ = CARRY((clk_div(4) & !\Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(4),
	datad => VCC,
	cin => \Add0~7\,
	combout => \Add0~8_combout\,
	cout => \Add0~9\);

-- Location: LCCOMB_X25_Y11_N10
\Add0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~10_combout\ = (clk_div(5) & (!\Add0~9\)) # (!clk_div(5) & ((\Add0~9\) # (GND)))
-- \Add0~11\ = CARRY((!\Add0~9\) # (!clk_div(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(5),
	datad => VCC,
	cin => \Add0~9\,
	combout => \Add0~10_combout\,
	cout => \Add0~11\);

-- Location: LCCOMB_X25_Y11_N12
\Add0~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~12_combout\ = (clk_div(6) & (\Add0~11\ $ (GND))) # (!clk_div(6) & (!\Add0~11\ & VCC))
-- \Add0~13\ = CARRY((clk_div(6) & !\Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(6),
	datad => VCC,
	cin => \Add0~11\,
	combout => \Add0~12_combout\,
	cout => \Add0~13\);

-- Location: LCCOMB_X25_Y11_N14
\Add0~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~14_combout\ = (clk_div(7) & (!\Add0~13\)) # (!clk_div(7) & ((\Add0~13\) # (GND)))
-- \Add0~15\ = CARRY((!\Add0~13\) # (!clk_div(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(7),
	datad => VCC,
	cin => \Add0~13\,
	combout => \Add0~14_combout\,
	cout => \Add0~15\);

-- Location: LCCOMB_X25_Y11_N16
\Add0~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~16_combout\ = (clk_div(8) & (\Add0~15\ $ (GND))) # (!clk_div(8) & (!\Add0~15\ & VCC))
-- \Add0~17\ = CARRY((clk_div(8) & !\Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(8),
	datad => VCC,
	cin => \Add0~15\,
	combout => \Add0~16_combout\,
	cout => \Add0~17\);

-- Location: LCCOMB_X25_Y11_N18
\Add0~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~18_combout\ = (clk_div(9) & (!\Add0~17\)) # (!clk_div(9) & ((\Add0~17\) # (GND)))
-- \Add0~19\ = CARRY((!\Add0~17\) # (!clk_div(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(9),
	datad => VCC,
	cin => \Add0~17\,
	combout => \Add0~18_combout\,
	cout => \Add0~19\);

-- Location: LCCOMB_X25_Y11_N20
\Add0~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~20_combout\ = (clk_div(10) & (\Add0~19\ $ (GND))) # (!clk_div(10) & (!\Add0~19\ & VCC))
-- \Add0~21\ = CARRY((clk_div(10) & !\Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(10),
	datad => VCC,
	cin => \Add0~19\,
	combout => \Add0~20_combout\,
	cout => \Add0~21\);

-- Location: LCCOMB_X25_Y11_N22
\Add0~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~22_combout\ = (clk_div(11) & (!\Add0~21\)) # (!clk_div(11) & ((\Add0~21\) # (GND)))
-- \Add0~23\ = CARRY((!\Add0~21\) # (!clk_div(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(11),
	datad => VCC,
	cin => \Add0~21\,
	combout => \Add0~22_combout\,
	cout => \Add0~23\);

-- Location: LCCOMB_X25_Y11_N24
\Add0~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~24_combout\ = (clk_div(12) & (\Add0~23\ $ (GND))) # (!clk_div(12) & (!\Add0~23\ & VCC))
-- \Add0~25\ = CARRY((clk_div(12) & !\Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(12),
	datad => VCC,
	cin => \Add0~23\,
	combout => \Add0~24_combout\,
	cout => \Add0~25\);

-- Location: LCCOMB_X25_Y11_N26
\Add0~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~26_combout\ = (clk_div(13) & (!\Add0~25\)) # (!clk_div(13) & ((\Add0~25\) # (GND)))
-- \Add0~27\ = CARRY((!\Add0~25\) # (!clk_div(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(13),
	datad => VCC,
	cin => \Add0~25\,
	combout => \Add0~26_combout\,
	cout => \Add0~27\);

-- Location: LCCOMB_X25_Y11_N28
\Add0~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~28_combout\ = (clk_div(14) & (\Add0~27\ $ (GND))) # (!clk_div(14) & (!\Add0~27\ & VCC))
-- \Add0~29\ = CARRY((clk_div(14) & !\Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(14),
	datad => VCC,
	cin => \Add0~27\,
	combout => \Add0~28_combout\,
	cout => \Add0~29\);

-- Location: LCCOMB_X25_Y11_N30
\Add0~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~30_combout\ = (clk_div(15) & (!\Add0~29\)) # (!clk_div(15) & ((\Add0~29\) # (GND)))
-- \Add0~31\ = CARRY((!\Add0~29\) # (!clk_div(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(15),
	datad => VCC,
	cin => \Add0~29\,
	combout => \Add0~30_combout\,
	cout => \Add0~31\);

-- Location: LCCOMB_X25_Y10_N0
\Add0~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~32_combout\ = (clk_div(16) & (\Add0~31\ $ (GND))) # (!clk_div(16) & (!\Add0~31\ & VCC))
-- \Add0~33\ = CARRY((clk_div(16) & !\Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(16),
	datad => VCC,
	cin => \Add0~31\,
	combout => \Add0~32_combout\,
	cout => \Add0~33\);

-- Location: LCCOMB_X25_Y10_N2
\Add0~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~34_combout\ = (clk_div(17) & (!\Add0~33\)) # (!clk_div(17) & ((\Add0~33\) # (GND)))
-- \Add0~35\ = CARRY((!\Add0~33\) # (!clk_div(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(17),
	datad => VCC,
	cin => \Add0~33\,
	combout => \Add0~34_combout\,
	cout => \Add0~35\);

-- Location: LCCOMB_X25_Y10_N4
\Add0~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~36_combout\ = (clk_div(18) & (\Add0~35\ $ (GND))) # (!clk_div(18) & (!\Add0~35\ & VCC))
-- \Add0~37\ = CARRY((clk_div(18) & !\Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(18),
	datad => VCC,
	cin => \Add0~35\,
	combout => \Add0~36_combout\,
	cout => \Add0~37\);

-- Location: LCCOMB_X25_Y10_N6
\Add0~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~38_combout\ = (clk_div(19) & (!\Add0~37\)) # (!clk_div(19) & ((\Add0~37\) # (GND)))
-- \Add0~39\ = CARRY((!\Add0~37\) # (!clk_div(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(19),
	datad => VCC,
	cin => \Add0~37\,
	combout => \Add0~38_combout\,
	cout => \Add0~39\);

-- Location: LCCOMB_X25_Y10_N8
\Add0~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~40_combout\ = (clk_div(20) & (\Add0~39\ $ (GND))) # (!clk_div(20) & (!\Add0~39\ & VCC))
-- \Add0~41\ = CARRY((clk_div(20) & !\Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(20),
	datad => VCC,
	cin => \Add0~39\,
	combout => \Add0~40_combout\,
	cout => \Add0~41\);

-- Location: LCCOMB_X25_Y10_N10
\Add0~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~42_combout\ = (clk_div(21) & (!\Add0~41\)) # (!clk_div(21) & ((\Add0~41\) # (GND)))
-- \Add0~43\ = CARRY((!\Add0~41\) # (!clk_div(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(21),
	datad => VCC,
	cin => \Add0~41\,
	combout => \Add0~42_combout\,
	cout => \Add0~43\);

-- Location: LCCOMB_X25_Y10_N12
\Add0~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~44_combout\ = (clk_div(22) & (\Add0~43\ $ (GND))) # (!clk_div(22) & (!\Add0~43\ & VCC))
-- \Add0~45\ = CARRY((clk_div(22) & !\Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(22),
	datad => VCC,
	cin => \Add0~43\,
	combout => \Add0~44_combout\,
	cout => \Add0~45\);

-- Location: LCCOMB_X25_Y10_N14
\Add0~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~46_combout\ = (clk_div(23) & (!\Add0~45\)) # (!clk_div(23) & ((\Add0~45\) # (GND)))
-- \Add0~47\ = CARRY((!\Add0~45\) # (!clk_div(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(23),
	datad => VCC,
	cin => \Add0~45\,
	combout => \Add0~46_combout\,
	cout => \Add0~47\);

-- Location: LCCOMB_X25_Y10_N16
\Add0~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~48_combout\ = (clk_div(24) & (\Add0~47\ $ (GND))) # (!clk_div(24) & (!\Add0~47\ & VCC))
-- \Add0~49\ = CARRY((clk_div(24) & !\Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(24),
	datad => VCC,
	cin => \Add0~47\,
	combout => \Add0~48_combout\,
	cout => \Add0~49\);

-- Location: LCCOMB_X25_Y10_N18
\Add0~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~50_combout\ = (clk_div(25) & (!\Add0~49\)) # (!clk_div(25) & ((\Add0~49\) # (GND)))
-- \Add0~51\ = CARRY((!\Add0~49\) # (!clk_div(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(25),
	datad => VCC,
	cin => \Add0~49\,
	combout => \Add0~50_combout\,
	cout => \Add0~51\);

-- Location: LCCOMB_X25_Y10_N20
\Add0~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~52_combout\ = (clk_div(26) & (\Add0~51\ $ (GND))) # (!clk_div(26) & (!\Add0~51\ & VCC))
-- \Add0~53\ = CARRY((clk_div(26) & !\Add0~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(26),
	datad => VCC,
	cin => \Add0~51\,
	combout => \Add0~52_combout\,
	cout => \Add0~53\);

-- Location: LCCOMB_X25_Y10_N22
\Add0~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~54_combout\ = (clk_div(27) & (!\Add0~53\)) # (!clk_div(27) & ((\Add0~53\) # (GND)))
-- \Add0~55\ = CARRY((!\Add0~53\) # (!clk_div(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(27),
	datad => VCC,
	cin => \Add0~53\,
	combout => \Add0~54_combout\,
	cout => \Add0~55\);

-- Location: LCCOMB_X25_Y10_N24
\Add0~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~56_combout\ = (clk_div(28) & (\Add0~55\ $ (GND))) # (!clk_div(28) & (!\Add0~55\ & VCC))
-- \Add0~57\ = CARRY((clk_div(28) & !\Add0~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(28),
	datad => VCC,
	cin => \Add0~55\,
	combout => \Add0~56_combout\,
	cout => \Add0~57\);

-- Location: LCCOMB_X25_Y10_N26
\Add0~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~58_combout\ = (clk_div(29) & (!\Add0~57\)) # (!clk_div(29) & ((\Add0~57\) # (GND)))
-- \Add0~59\ = CARRY((!\Add0~57\) # (!clk_div(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(29),
	datad => VCC,
	cin => \Add0~57\,
	combout => \Add0~58_combout\,
	cout => \Add0~59\);

-- Location: LCCOMB_X25_Y10_N28
\Add0~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~60_combout\ = (clk_div(30) & (\Add0~59\ $ (GND))) # (!clk_div(30) & (!\Add0~59\ & VCC))
-- \Add0~61\ = CARRY((clk_div(30) & !\Add0~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_div(30),
	datad => VCC,
	cin => \Add0~59\,
	combout => \Add0~60_combout\,
	cout => \Add0~61\);

-- Location: LCCOMB_X25_Y10_N30
\Add0~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~62_combout\ = clk_div(31) $ (\Add0~61\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(31),
	cin => \Add0~61\,
	combout => \Add0~62_combout\);

-- Location: LCCOMB_X33_Y8_N26
\Mux6~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux6~2_combout\ = (anode_sel(1) & ((\Mux8~2_combout\) # ((result(3))))) # (!anode_sel(1) & (!\Mux8~2_combout\ & (a_value(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => anode_sel(1),
	datab => \Mux8~2_combout\,
	datac => a_value(3),
	datad => result(3),
	combout => \Mux6~2_combout\);

-- Location: LCCOMB_X32_Y11_N26
\c_out~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \c_out~0_combout\ = (!operation(1) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => operation(1),
	datad => \rst~input_o\,
	combout => \c_out~0_combout\);

-- Location: LCCOMB_X33_Y10_N26
\over~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \over~3_combout\ = (operation(0) & (a_value(3) $ (!\Add6~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => operation(0),
	datac => a_value(3),
	datad => \Add6~6_combout\,
	combout => \over~3_combout\);

-- Location: FF_X30_Y11_N31
\debounce_count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[0]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(0));

-- Location: FF_X30_Y11_N7
\debounce_count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[13]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(13));

-- Location: LCCOMB_X30_Y11_N28
\Equal3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~2_combout\ = (!debounce_count(13) & (!debounce_count(16) & (!debounce_count(17) & !debounce_count(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(13),
	datab => debounce_count(16),
	datac => debounce_count(17),
	datad => debounce_count(12),
	combout => \Equal3~2_combout\);

-- Location: FF_X31_Y10_N23
\debounce_count[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[21]~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(21));

-- Location: LCCOMB_X30_Y10_N22
\Equal3~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~6_combout\ = (!debounce_count(27) & (!debounce_count(28) & (!debounce_count(26) & !debounce_count(29))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(27),
	datab => debounce_count(28),
	datac => debounce_count(26),
	datad => debounce_count(29),
	combout => \Equal3~6_combout\);

-- Location: LCCOMB_X31_Y10_N30
\Equal3~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~7_combout\ = (\Equal3~6_combout\ & \Equal3~5_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal3~6_combout\,
	datad => \Equal3~5_combout\,
	combout => \Equal3~7_combout\);

-- Location: FF_X26_Y11_N17
slow_clk : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \slow_clk~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \slow_clk~q\);

-- Location: LCCOMB_X32_Y11_N12
\result~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~0_combout\ = (operation(0) & (((a_value(0)) # (b_value(0))) # (!operation(1)))) # (!operation(0) & (operation(1) & (a_value(0) & b_value(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => operation(0),
	datab => operation(1),
	datac => a_value(0),
	datad => b_value(0),
	combout => \result~0_combout\);

-- Location: LCCOMB_X30_Y11_N30
\debounce_count[0]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[0]~12_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(0))))) # (!\debounce_count[27]~8_combout\ & (\Add4~0_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~0_combout\,
	datac => debounce_count(0),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[0]~12_combout\);

-- Location: LCCOMB_X30_Y11_N6
\debounce_count[13]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[13]~18_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(13))))) # (!\debounce_count[27]~8_combout\ & (\Add4~26_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~26_combout\,
	datac => debounce_count(13),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[13]~18_combout\);

-- Location: LCCOMB_X31_Y10_N22
\debounce_count[21]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[21]~24_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(21))))) # (!\debounce_count[27]~8_combout\ & (\Add4~42_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~42_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(21),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[21]~24_combout\);

-- Location: FF_X25_Y11_N7
\clk_div[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \clk_div~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(3));

-- Location: FF_X25_Y11_N27
\clk_div[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \clk_div~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(0));

-- Location: FF_X25_Y11_N3
\clk_div[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(1));

-- Location: FF_X25_Y11_N5
\clk_div[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(2));

-- Location: LCCOMB_X26_Y11_N12
\Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (!clk_div(1) & (!clk_div(2) & (!clk_div(0) & clk_div(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(1),
	datab => clk_div(2),
	datac => clk_div(0),
	datad => clk_div(3),
	combout => \Equal0~0_combout\);

-- Location: FF_X26_Y11_N5
\clk_div[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \clk_div~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(5));

-- Location: FF_X26_Y11_N7
\clk_div[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \clk_div~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(7));

-- Location: FF_X25_Y11_N9
\clk_div[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(4));

-- Location: FF_X25_Y11_N13
\clk_div[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(6));

-- Location: LCCOMB_X26_Y11_N14
\Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (clk_div(7) & (!clk_div(6) & (clk_div(5) & !clk_div(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(7),
	datab => clk_div(6),
	datac => clk_div(5),
	datad => clk_div(4),
	combout => \Equal0~1_combout\);

-- Location: FF_X26_Y11_N27
\clk_div[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \clk_div~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(8));

-- Location: FF_X25_Y11_N19
\clk_div[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(9));

-- Location: FF_X25_Y11_N21
\clk_div[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(10));

-- Location: FF_X25_Y11_N23
\clk_div[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(11));

-- Location: LCCOMB_X26_Y11_N24
\Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (clk_div(8) & (!clk_div(10) & (!clk_div(11) & !clk_div(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(8),
	datab => clk_div(10),
	datac => clk_div(11),
	datad => clk_div(9),
	combout => \Equal0~2_combout\);

-- Location: FF_X26_Y11_N31
\clk_div[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \clk_div~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(13));

-- Location: FF_X26_Y11_N3
\clk_div[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \clk_div~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(14));

-- Location: FF_X25_Y11_N25
\clk_div[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(12));

-- Location: FF_X25_Y11_N31
\clk_div[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(15));

-- Location: LCCOMB_X26_Y11_N8
\Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = (!clk_div(15) & (clk_div(14) & (clk_div(13) & !clk_div(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(15),
	datab => clk_div(14),
	datac => clk_div(13),
	datad => clk_div(12),
	combout => \Equal0~3_combout\);

-- Location: LCCOMB_X26_Y11_N18
\Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~4_combout\ = (\Equal0~0_combout\ & (\Equal0~3_combout\ & (\Equal0~1_combout\ & \Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \Equal0~3_combout\,
	datac => \Equal0~1_combout\,
	datad => \Equal0~2_combout\,
	combout => \Equal0~4_combout\);

-- Location: FF_X25_Y10_N1
\clk_div[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(16));

-- Location: FF_X25_Y10_N3
\clk_div[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(17));

-- Location: FF_X25_Y10_N5
\clk_div[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(18));

-- Location: FF_X25_Y10_N7
\clk_div[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(19));

-- Location: LCCOMB_X26_Y10_N24
\Equal0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~5_combout\ = (!clk_div(16) & (!clk_div(19) & (!clk_div(18) & !clk_div(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(16),
	datab => clk_div(19),
	datac => clk_div(18),
	datad => clk_div(17),
	combout => \Equal0~5_combout\);

-- Location: FF_X25_Y10_N9
\clk_div[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~40_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(20));

-- Location: FF_X25_Y10_N11
\clk_div[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~42_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(21));

-- Location: FF_X25_Y10_N13
\clk_div[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~44_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(22));

-- Location: FF_X25_Y10_N15
\clk_div[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~46_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(23));

-- Location: LCCOMB_X26_Y10_N18
\Equal0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~6_combout\ = (!clk_div(20) & (!clk_div(21) & (!clk_div(23) & !clk_div(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(20),
	datab => clk_div(21),
	datac => clk_div(23),
	datad => clk_div(22),
	combout => \Equal0~6_combout\);

-- Location: FF_X25_Y10_N17
\clk_div[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~48_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(24));

-- Location: FF_X25_Y10_N19
\clk_div[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~50_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(25));

-- Location: FF_X25_Y10_N21
\clk_div[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(26));

-- Location: FF_X25_Y10_N23
\clk_div[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~54_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(27));

-- Location: LCCOMB_X26_Y10_N0
\Equal0~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~7_combout\ = (!clk_div(24) & (!clk_div(27) & (!clk_div(26) & !clk_div(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(24),
	datab => clk_div(27),
	datac => clk_div(26),
	datad => clk_div(25),
	combout => \Equal0~7_combout\);

-- Location: FF_X25_Y10_N25
\clk_div[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~56_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(28));

-- Location: FF_X25_Y10_N27
\clk_div[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~58_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(29));

-- Location: FF_X25_Y10_N29
\clk_div[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~60_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(30));

-- Location: FF_X25_Y10_N31
\clk_div[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~62_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_div(31));

-- Location: LCCOMB_X26_Y10_N22
\Equal0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~8_combout\ = (!clk_div(29) & (!clk_div(28) & (!clk_div(30) & !clk_div(31))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_div(29),
	datab => clk_div(28),
	datac => clk_div(30),
	datad => clk_div(31),
	combout => \Equal0~8_combout\);

-- Location: LCCOMB_X26_Y11_N28
\Equal0~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~9_combout\ = (\Equal0~6_combout\ & (\Equal0~7_combout\ & (\Equal0~8_combout\ & \Equal0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~6_combout\,
	datab => \Equal0~7_combout\,
	datac => \Equal0~8_combout\,
	datad => \Equal0~5_combout\,
	combout => \Equal0~9_combout\);

-- Location: LCCOMB_X26_Y11_N22
\slow_clk~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \slow_clk~0_combout\ = \slow_clk~q\ $ (((\Equal0~4_combout\ & \Equal0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~4_combout\,
	datac => \slow_clk~q\,
	datad => \Equal0~9_combout\,
	combout => \slow_clk~0_combout\);

-- Location: LCCOMB_X26_Y11_N10
\clk_div~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_div~0_combout\ = (\Add0~6_combout\ & ((!\Equal0~9_combout\) # (!\Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~4_combout\,
	datac => \Add0~6_combout\,
	datad => \Equal0~9_combout\,
	combout => \clk_div~0_combout\);

-- Location: LCCOMB_X26_Y11_N20
\clk_div~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_div~1_combout\ = (\Add0~0_combout\ & ((!\Equal0~9_combout\) # (!\Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \Equal0~4_combout\,
	datad => \Equal0~9_combout\,
	combout => \clk_div~1_combout\);

-- Location: LCCOMB_X26_Y11_N4
\clk_div~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_div~2_combout\ = (\Add0~10_combout\ & ((!\Equal0~9_combout\) # (!\Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~10_combout\,
	datab => \Equal0~4_combout\,
	datad => \Equal0~9_combout\,
	combout => \clk_div~2_combout\);

-- Location: LCCOMB_X26_Y11_N6
\clk_div~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_div~3_combout\ = (\Add0~14_combout\ & ((!\Equal0~9_combout\) # (!\Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~14_combout\,
	datab => \Equal0~4_combout\,
	datad => \Equal0~9_combout\,
	combout => \clk_div~3_combout\);

-- Location: LCCOMB_X26_Y11_N26
\clk_div~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_div~4_combout\ = (\Add0~16_combout\ & ((!\Equal0~9_combout\) # (!\Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~4_combout\,
	datac => \Add0~16_combout\,
	datad => \Equal0~9_combout\,
	combout => \clk_div~4_combout\);

-- Location: LCCOMB_X26_Y11_N30
\clk_div~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_div~5_combout\ = (\Add0~26_combout\ & ((!\Equal0~9_combout\) # (!\Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~4_combout\,
	datac => \Add0~26_combout\,
	datad => \Equal0~9_combout\,
	combout => \clk_div~5_combout\);

-- Location: LCCOMB_X26_Y11_N2
\clk_div~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_div~6_combout\ = (\Add0~28_combout\ & ((!\Equal0~4_combout\) # (!\Equal0~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~9_combout\,
	datac => \Equal0~4_combout\,
	datad => \Add0~28_combout\,
	combout => \clk_div~6_combout\);

-- Location: CLKCTRL_G7
\slow_clk~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \slow_clk~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \slow_clk~clkctrl_outclk\);

-- Location: LCCOMB_X26_Y11_N16
\slow_clk~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \slow_clk~feeder_combout\ = \slow_clk~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \slow_clk~0_combout\,
	combout => \slow_clk~feeder_combout\);

-- Location: IOOBUF_X28_Y24_N23
\c_out~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c_out~reg0_q\,
	devoe => ww_devoe,
	o => \c_out~output_o\);

-- Location: IOOBUF_X23_Y24_N16
\over~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \over~reg0_q\,
	devoe => ww_devoe,
	o => \over~output_o\);

-- Location: IOOBUF_X18_Y24_N16
\oper[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => operation(0),
	devoe => ww_devoe,
	o => \oper[0]~output_o\);

-- Location: IOOBUF_X18_Y24_N9
\oper[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => operation(1),
	devoe => ww_devoe,
	o => \oper[1]~output_o\);

-- Location: IOOBUF_X34_Y7_N16
\display[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux16~0_combout\,
	devoe => ww_devoe,
	o => \display[0]~output_o\);

-- Location: IOOBUF_X32_Y0_N2
\display[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux15~0_combout\,
	devoe => ww_devoe,
	o => \display[1]~output_o\);

-- Location: IOOBUF_X34_Y4_N16
\display[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux14~0_combout\,
	devoe => ww_devoe,
	o => \display[2]~output_o\);

-- Location: IOOBUF_X30_Y0_N9
\display[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux13~0_combout\,
	devoe => ww_devoe,
	o => \display[3]~output_o\);

-- Location: IOOBUF_X34_Y5_N23
\display[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux12~0_combout\,
	devoe => ww_devoe,
	o => \display[4]~output_o\);

-- Location: IOOBUF_X34_Y7_N23
\display[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux11~0_combout\,
	devoe => ww_devoe,
	o => \display[5]~output_o\);

-- Location: IOOBUF_X30_Y0_N2
\display[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux10~0_combout\,
	devoe => ww_devoe,
	o => \display[6]~output_o\);

-- Location: IOOBUF_X21_Y0_N16
\anode[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Equal8~0_combout\,
	devoe => ww_devoe,
	o => \anode[0]~output_o\);

-- Location: IOOBUF_X25_Y0_N2
\anode[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Equal7~0_combout\,
	devoe => ww_devoe,
	o => \anode[1]~output_o\);

-- Location: IOOBUF_X28_Y0_N2
\anode[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux8~4_combout\,
	devoe => ww_devoe,
	o => \anode[2]~output_o\);

-- Location: IOOBUF_X30_Y0_N23
\anode[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \anode~0_combout\,
	devoe => ww_devoe,
	o => \anode[3]~output_o\);

-- Location: IOIBUF_X0_Y11_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G2
\clk~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: LCCOMB_X32_Y10_N26
\b_value~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \b_value~0_combout\ = (\rst~input_o\ & !b_value(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datac => b_value(0),
	combout => \b_value~0_combout\);

-- Location: IOIBUF_X34_Y12_N22
\B~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_B,
	o => \B~input_o\);

-- Location: LCCOMB_X33_Y11_N0
\B_sync~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_sync~feeder_combout\ = \B~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \B~input_o\,
	combout => \B_sync~feeder_combout\);

-- Location: FF_X33_Y11_N1
B_sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \B_sync~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \B_sync~q\);

-- Location: LCCOMB_X32_Y10_N30
\B_reg~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg~feeder_combout\ = \B_sync~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \B_sync~q\,
	combout => \B_reg~feeder_combout\);

-- Location: FF_X32_Y10_N31
B_reg : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \B_reg~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \B_reg~q\);

-- Location: FF_X31_Y10_N19
B_last : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \B_reg~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \B_last~q\);

-- Location: IOIBUF_X34_Y12_N15
\A~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_A,
	o => \A~input_o\);

-- Location: LCCOMB_X33_Y11_N30
\A_sync~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_sync~feeder_combout\ = \A~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \A~input_o\,
	combout => \A_sync~feeder_combout\);

-- Location: FF_X33_Y11_N31
A_sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \A_sync~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \A_sync~q\);

-- Location: FF_X32_Y10_N9
A_reg : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \A_sync~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \A_reg~q\);

-- Location: FF_X32_Y10_N11
A_last : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \A_reg~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \A_last~q\);

-- Location: LCCOMB_X32_Y10_N12
\process_2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_2~0_combout\ = (\A_reg~q\) # (!\A_last~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \A_reg~q\,
	datad => \A_last~q\,
	combout => \process_2~0_combout\);

-- Location: IOIBUF_X34_Y2_N22
\rst~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: IOIBUF_X34_Y12_N8
\SEL~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SEL,
	o => \SEL~input_o\);

-- Location: FF_X32_Y10_N13
SEL_sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \SEL~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SEL_sync~q\);

-- Location: FF_X31_Y10_N31
SEL_reg : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \SEL_sync~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SEL_reg~q\);

-- Location: FF_X31_Y10_N27
SEL_last : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \SEL_reg~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \SEL_last~q\);

-- Location: LCCOMB_X31_Y10_N26
\operation[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \operation[0]~1_combout\ = ((!\SEL_reg~q\ & (\SEL_last~q\ & \Equal3~10_combout\))) # (!\rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SEL_reg~q\,
	datab => \rst~input_o\,
	datac => \SEL_last~q\,
	datad => \Equal3~10_combout\,
	combout => \operation[0]~1_combout\);

-- Location: LCCOMB_X31_Y10_N18
\debounce_count[27]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[27]~7_combout\ = (debounce_count(31)) # ((\Equal3~11_combout\ & ((\B_reg~q\) # (!\B_last~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \B_reg~q\,
	datab => debounce_count(31),
	datac => \B_last~q\,
	datad => \Equal3~11_combout\,
	combout => \debounce_count[27]~7_combout\);

-- Location: LCCOMB_X31_Y10_N0
\debounce_count[27]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[27]~8_combout\ = (!\operation[0]~1_combout\ & (\debounce_count[27]~7_combout\ & ((\process_2~0_combout\) # (!\Equal3~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal3~10_combout\,
	datab => \process_2~0_combout\,
	datac => \operation[0]~1_combout\,
	datad => \debounce_count[27]~7_combout\,
	combout => \debounce_count[27]~8_combout\);

-- Location: LCCOMB_X30_Y10_N20
\debounce_count[27]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[27]~6_combout\ = (!debounce_count(31) & (\rst~input_o\ & !\Equal3~11_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(31),
	datab => \rst~input_o\,
	datad => \Equal3~11_combout\,
	combout => \debounce_count[27]~6_combout\);

-- Location: LCCOMB_X31_Y10_N4
\debounce_count[23]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[23]~26_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(23))))) # (!\debounce_count[27]~8_combout\ & (\Add4~46_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~46_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(23),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[23]~26_combout\);

-- Location: FF_X31_Y10_N5
\debounce_count[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[23]~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(23));

-- Location: LCCOMB_X31_Y10_N14
\debounce_count[22]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[22]~25_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(22))))) # (!\debounce_count[27]~8_combout\ & (\Add4~44_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~44_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(22),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[22]~25_combout\);

-- Location: FF_X31_Y10_N15
\debounce_count[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[22]~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(22));

-- Location: LCCOMB_X31_Y10_N10
\debounce_count[24]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[24]~27_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(24))))) # (!\debounce_count[27]~8_combout\ & (\Add4~48_combout\ & (\debounce_count[27]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~48_combout\,
	datab => \debounce_count[27]~6_combout\,
	datac => debounce_count(24),
	datad => \debounce_count[27]~8_combout\,
	combout => \debounce_count[24]~27_combout\);

-- Location: FF_X31_Y10_N11
\debounce_count[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[24]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(24));

-- Location: LCCOMB_X31_Y10_N24
\Equal3~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~5_combout\ = (!debounce_count(25) & (!debounce_count(23) & (!debounce_count(22) & !debounce_count(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(25),
	datab => debounce_count(23),
	datac => debounce_count(22),
	datad => debounce_count(24),
	combout => \Equal3~5_combout\);

-- Location: LCCOMB_X30_Y10_N10
\debounce_count[9]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[9]~3_combout\ = (\debounce_count[27]~6_combout\ & (\Add4~18_combout\)) # (!\debounce_count[27]~6_combout\ & ((\rst~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~18_combout\,
	datab => \rst~input_o\,
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[9]~3_combout\);

-- Location: FF_X30_Y10_N11
\debounce_count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[9]~3_combout\,
	asdata => debounce_count(9),
	sload => \debounce_count[27]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(9));

-- Location: LCCOMB_X30_Y10_N8
\debounce_count[14]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[14]~4_combout\ = (\debounce_count[27]~6_combout\ & (\Add4~28_combout\)) # (!\debounce_count[27]~6_combout\ & ((\rst~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~28_combout\,
	datab => \rst~input_o\,
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[14]~4_combout\);

-- Location: FF_X30_Y10_N9
\debounce_count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[14]~4_combout\,
	asdata => debounce_count(14),
	sload => \debounce_count[27]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(14));

-- Location: LCCOMB_X29_Y11_N2
\Add4~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~2_combout\ = (debounce_count(1) & (\Add4~1\ & VCC)) # (!debounce_count(1) & (!\Add4~1\))
-- \Add4~3\ = CARRY((!debounce_count(1) & !\Add4~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(1),
	datad => VCC,
	cin => \Add4~1\,
	combout => \Add4~2_combout\,
	cout => \Add4~3\);

-- Location: LCCOMB_X29_Y11_N4
\Add4~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~4_combout\ = (debounce_count(2) & ((GND) # (!\Add4~3\))) # (!debounce_count(2) & (\Add4~3\ $ (GND)))
-- \Add4~5\ = CARRY((debounce_count(2)) # (!\Add4~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(2),
	datad => VCC,
	cin => \Add4~3\,
	combout => \Add4~4_combout\,
	cout => \Add4~5\);

-- Location: LCCOMB_X30_Y11_N22
\debounce_count[2]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[2]~10_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(2))))) # (!\debounce_count[27]~8_combout\ & (\Add4~4_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~4_combout\,
	datac => debounce_count(2),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[2]~10_combout\);

-- Location: FF_X30_Y11_N23
\debounce_count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[2]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(2));

-- Location: LCCOMB_X29_Y11_N6
\Add4~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~6_combout\ = (debounce_count(3) & (\Add4~5\ & VCC)) # (!debounce_count(3) & (!\Add4~5\))
-- \Add4~7\ = CARRY((!debounce_count(3) & !\Add4~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(3),
	datad => VCC,
	cin => \Add4~5\,
	combout => \Add4~6_combout\,
	cout => \Add4~7\);

-- Location: LCCOMB_X30_Y11_N12
\debounce_count[3]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[3]~9_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(3))))) # (!\debounce_count[27]~8_combout\ & (\Add4~6_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~6_combout\,
	datac => debounce_count(3),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[3]~9_combout\);

-- Location: FF_X30_Y11_N13
\debounce_count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[3]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(3));

-- Location: LCCOMB_X29_Y11_N8
\Add4~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~8_combout\ = (debounce_count(4) & ((GND) # (!\Add4~7\))) # (!debounce_count(4) & (\Add4~7\ $ (GND)))
-- \Add4~9\ = CARRY((debounce_count(4)) # (!\Add4~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(4),
	datad => VCC,
	cin => \Add4~7\,
	combout => \Add4~8_combout\,
	cout => \Add4~9\);

-- Location: LCCOMB_X30_Y10_N0
\debounce_count[4]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[4]~0_combout\ = (\debounce_count[27]~6_combout\ & ((\Add4~8_combout\))) # (!\debounce_count[27]~6_combout\ & (\rst~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datab => \Add4~8_combout\,
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[4]~0_combout\);

-- Location: FF_X30_Y10_N1
\debounce_count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[4]~0_combout\,
	asdata => debounce_count(4),
	sload => \debounce_count[27]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(4));

-- Location: LCCOMB_X30_Y10_N26
\debounce_count[6]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[6]~1_combout\ = (\debounce_count[27]~6_combout\ & (\Add4~12_combout\)) # (!\debounce_count[27]~6_combout\ & ((\rst~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~12_combout\,
	datab => \rst~input_o\,
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[6]~1_combout\);

-- Location: FF_X30_Y10_N27
\debounce_count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[6]~1_combout\,
	asdata => debounce_count(6),
	sload => \debounce_count[27]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(6));

-- Location: LCCOMB_X29_Y11_N10
\Add4~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~10_combout\ = (debounce_count(5) & (\Add4~9\ & VCC)) # (!debounce_count(5) & (!\Add4~9\))
-- \Add4~11\ = CARRY((!debounce_count(5) & !\Add4~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(5),
	datad => VCC,
	cin => \Add4~9\,
	combout => \Add4~10_combout\,
	cout => \Add4~11\);

-- Location: LCCOMB_X30_Y11_N14
\debounce_count[5]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[5]~13_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(5))))) # (!\debounce_count[27]~8_combout\ & (\Add4~10_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~10_combout\,
	datac => debounce_count(5),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[5]~13_combout\);

-- Location: FF_X30_Y11_N15
\debounce_count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[5]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(5));

-- Location: LCCOMB_X29_Y11_N14
\Add4~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~14_combout\ = (debounce_count(7) & (\Add4~13\ & VCC)) # (!debounce_count(7) & (!\Add4~13\))
-- \Add4~15\ = CARRY((!debounce_count(7) & !\Add4~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(7),
	datad => VCC,
	cin => \Add4~13\,
	combout => \Add4~14_combout\,
	cout => \Add4~15\);

-- Location: LCCOMB_X29_Y11_N16
\Add4~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~16_combout\ = (debounce_count(8) & ((GND) # (!\Add4~15\))) # (!debounce_count(8) & (\Add4~15\ $ (GND)))
-- \Add4~17\ = CARRY((debounce_count(8)) # (!\Add4~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(8),
	datad => VCC,
	cin => \Add4~15\,
	combout => \Add4~16_combout\,
	cout => \Add4~17\);

-- Location: LCCOMB_X30_Y10_N4
\debounce_count[8]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[8]~2_combout\ = (\debounce_count[27]~6_combout\ & ((\Add4~16_combout\))) # (!\debounce_count[27]~6_combout\ & (\rst~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datab => \Add4~16_combout\,
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[8]~2_combout\);

-- Location: FF_X30_Y10_N5
\debounce_count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[8]~2_combout\,
	asdata => debounce_count(8),
	sload => \debounce_count[27]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(8));

-- Location: LCCOMB_X30_Y10_N24
\debounce_count[29]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[29]~32_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(29))))) # (!\debounce_count[27]~8_combout\ & (\Add4~58_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~58_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(29),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[29]~32_combout\);

-- Location: FF_X30_Y10_N25
\debounce_count[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[29]~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(29));

-- Location: LCCOMB_X31_Y10_N8
\debounce_count[18]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[18]~21_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(18))))) # (!\debounce_count[27]~8_combout\ & (\Add4~36_combout\ & (\debounce_count[27]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~36_combout\,
	datab => \debounce_count[27]~6_combout\,
	datac => debounce_count(18),
	datad => \debounce_count[27]~8_combout\,
	combout => \debounce_count[18]~21_combout\);

-- Location: FF_X31_Y10_N9
\debounce_count[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[18]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(18));

-- Location: LCCOMB_X29_Y11_N20
\Add4~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~20_combout\ = (debounce_count(10) & ((GND) # (!\Add4~19\))) # (!debounce_count(10) & (\Add4~19\ $ (GND)))
-- \Add4~21\ = CARRY((debounce_count(10)) # (!\Add4~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(10),
	datad => VCC,
	cin => \Add4~19\,
	combout => \Add4~20_combout\,
	cout => \Add4~21\);

-- Location: LCCOMB_X30_Y11_N18
\debounce_count[10]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[10]~15_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(10))))) # (!\debounce_count[27]~8_combout\ & (\Add4~20_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~20_combout\,
	datac => debounce_count(10),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[10]~15_combout\);

-- Location: FF_X30_Y11_N19
\debounce_count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[10]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(10));

-- Location: LCCOMB_X29_Y11_N22
\Add4~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~22_combout\ = (debounce_count(11) & (\Add4~21\ & VCC)) # (!debounce_count(11) & (!\Add4~21\))
-- \Add4~23\ = CARRY((!debounce_count(11) & !\Add4~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(11),
	datad => VCC,
	cin => \Add4~21\,
	combout => \Add4~22_combout\,
	cout => \Add4~23\);

-- Location: LCCOMB_X30_Y11_N16
\debounce_count[11]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[11]~16_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(11))))) # (!\debounce_count[27]~8_combout\ & (\Add4~22_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~22_combout\,
	datac => debounce_count(11),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[11]~16_combout\);

-- Location: FF_X30_Y11_N17
\debounce_count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[11]~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(11));

-- Location: LCCOMB_X29_Y11_N24
\Add4~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~24_combout\ = (debounce_count(12) & ((GND) # (!\Add4~23\))) # (!debounce_count(12) & (\Add4~23\ $ (GND)))
-- \Add4~25\ = CARRY((debounce_count(12)) # (!\Add4~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(12),
	datad => VCC,
	cin => \Add4~23\,
	combout => \Add4~24_combout\,
	cout => \Add4~25\);

-- Location: LCCOMB_X30_Y11_N24
\debounce_count[12]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[12]~17_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(12))))) # (!\debounce_count[27]~8_combout\ & (\Add4~24_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~24_combout\,
	datac => debounce_count(12),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[12]~17_combout\);

-- Location: FF_X30_Y11_N25
\debounce_count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[12]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(12));

-- Location: LCCOMB_X29_Y11_N30
\Add4~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~30_combout\ = (debounce_count(15) & (\Add4~29\ & VCC)) # (!debounce_count(15) & (!\Add4~29\))
-- \Add4~31\ = CARRY((!debounce_count(15) & !\Add4~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(15),
	datad => VCC,
	cin => \Add4~29\,
	combout => \Add4~30_combout\,
	cout => \Add4~31\);

-- Location: LCCOMB_X30_Y10_N30
\debounce_count[15]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[15]~5_combout\ = (\debounce_count[27]~6_combout\ & ((\Add4~30_combout\))) # (!\debounce_count[27]~6_combout\ & (\rst~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datab => \Add4~30_combout\,
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[15]~5_combout\);

-- Location: FF_X30_Y10_N31
\debounce_count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[15]~5_combout\,
	asdata => debounce_count(15),
	sload => \debounce_count[27]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(15));

-- Location: LCCOMB_X29_Y10_N0
\Add4~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~32_combout\ = (debounce_count(16) & ((GND) # (!\Add4~31\))) # (!debounce_count(16) & (\Add4~31\ $ (GND)))
-- \Add4~33\ = CARRY((debounce_count(16)) # (!\Add4~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(16),
	datad => VCC,
	cin => \Add4~31\,
	combout => \Add4~32_combout\,
	cout => \Add4~33\);

-- Location: LCCOMB_X30_Y11_N0
\debounce_count[16]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[16]~19_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(16))))) # (!\debounce_count[27]~8_combout\ & (\Add4~32_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~32_combout\,
	datac => debounce_count(16),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[16]~19_combout\);

-- Location: FF_X30_Y11_N1
\debounce_count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[16]~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(16));

-- Location: LCCOMB_X29_Y10_N2
\Add4~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~34_combout\ = (debounce_count(17) & (\Add4~33\ & VCC)) # (!debounce_count(17) & (!\Add4~33\))
-- \Add4~35\ = CARRY((!debounce_count(17) & !\Add4~33\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(17),
	datad => VCC,
	cin => \Add4~33\,
	combout => \Add4~34_combout\,
	cout => \Add4~35\);

-- Location: LCCOMB_X30_Y11_N26
\debounce_count[17]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[17]~20_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(17))))) # (!\debounce_count[27]~8_combout\ & (\Add4~34_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~34_combout\,
	datac => debounce_count(17),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[17]~20_combout\);

-- Location: FF_X30_Y11_N27
\debounce_count[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[17]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(17));

-- Location: LCCOMB_X29_Y10_N18
\Add4~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~50_combout\ = (debounce_count(25) & (\Add4~49\ & VCC)) # (!debounce_count(25) & (!\Add4~49\))
-- \Add4~51\ = CARRY((!debounce_count(25) & !\Add4~49\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(25),
	datad => VCC,
	cin => \Add4~49\,
	combout => \Add4~50_combout\,
	cout => \Add4~51\);

-- Location: LCCOMB_X30_Y10_N16
\debounce_count[25]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[25]~28_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(25))))) # (!\debounce_count[27]~8_combout\ & (\debounce_count[27]~6_combout\ & ((\Add4~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~6_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(25),
	datad => \Add4~50_combout\,
	combout => \debounce_count[25]~28_combout\);

-- Location: FF_X30_Y10_N17
\debounce_count[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[25]~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(25));

-- Location: LCCOMB_X29_Y10_N20
\Add4~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~52_combout\ = (debounce_count(26) & ((GND) # (!\Add4~51\))) # (!debounce_count(26) & (\Add4~51\ $ (GND)))
-- \Add4~53\ = CARRY((debounce_count(26)) # (!\Add4~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(26),
	datad => VCC,
	cin => \Add4~51\,
	combout => \Add4~52_combout\,
	cout => \Add4~53\);

-- Location: LCCOMB_X30_Y10_N14
\debounce_count[26]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[26]~29_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(26))))) # (!\debounce_count[27]~8_combout\ & (\debounce_count[27]~6_combout\ & ((\Add4~52_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~6_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(26),
	datad => \Add4~52_combout\,
	combout => \debounce_count[26]~29_combout\);

-- Location: FF_X30_Y10_N15
\debounce_count[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[26]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(26));

-- Location: LCCOMB_X29_Y10_N22
\Add4~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~54_combout\ = (debounce_count(27) & (\Add4~53\ & VCC)) # (!debounce_count(27) & (!\Add4~53\))
-- \Add4~55\ = CARRY((!debounce_count(27) & !\Add4~53\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(27),
	datad => VCC,
	cin => \Add4~53\,
	combout => \Add4~54_combout\,
	cout => \Add4~55\);

-- Location: LCCOMB_X30_Y10_N12
\debounce_count[27]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[27]~30_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(27))))) # (!\debounce_count[27]~8_combout\ & (\debounce_count[27]~6_combout\ & ((\Add4~54_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~6_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(27),
	datad => \Add4~54_combout\,
	combout => \debounce_count[27]~30_combout\);

-- Location: FF_X30_Y10_N13
\debounce_count[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[27]~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(27));

-- Location: LCCOMB_X29_Y10_N24
\Add4~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add4~56_combout\ = (debounce_count(28) & ((GND) # (!\Add4~55\))) # (!debounce_count(28) & (\Add4~55\ $ (GND)))
-- \Add4~57\ = CARRY((debounce_count(28)) # (!\Add4~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => debounce_count(28),
	datad => VCC,
	cin => \Add4~55\,
	combout => \Add4~56_combout\,
	cout => \Add4~57\);

-- Location: LCCOMB_X30_Y10_N18
\debounce_count[28]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[28]~31_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(28))))) # (!\debounce_count[27]~8_combout\ & (\debounce_count[27]~6_combout\ & ((\Add4~56_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~6_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(28),
	datad => \Add4~56_combout\,
	combout => \debounce_count[28]~31_combout\);

-- Location: FF_X30_Y10_N19
\debounce_count[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[28]~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(28));

-- Location: LCCOMB_X28_Y10_N24
\debounce_count[30]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[30]~33_combout\ = (debounce_count(31) & (((debounce_count(30))))) # (!debounce_count(31) & (!\Equal3~11_combout\ & ((\Add4~60_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(31),
	datab => \Equal3~11_combout\,
	datac => debounce_count(30),
	datad => \Add4~60_combout\,
	combout => \debounce_count[30]~33_combout\);

-- Location: FF_X28_Y10_N25
\debounce_count[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[30]~33_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(30));

-- Location: LCCOMB_X30_Y10_N28
\Equal3~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~8_combout\ = (!debounce_count(6) & (!debounce_count(4) & (!debounce_count(8) & !debounce_count(30))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(6),
	datab => debounce_count(4),
	datac => debounce_count(8),
	datad => debounce_count(30),
	combout => \Equal3~8_combout\);

-- Location: LCCOMB_X30_Y10_N6
\Equal3~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~9_combout\ = (!debounce_count(15) & (!debounce_count(9) & (!debounce_count(14) & \Equal3~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(15),
	datab => debounce_count(9),
	datac => debounce_count(14),
	datad => \Equal3~8_combout\,
	combout => \Equal3~9_combout\);

-- Location: LCCOMB_X31_Y10_N16
\debounce_count[20]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[20]~23_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(20))))) # (!\debounce_count[27]~8_combout\ & (\Add4~40_combout\ & (\debounce_count[27]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~40_combout\,
	datab => \debounce_count[27]~6_combout\,
	datac => debounce_count(20),
	datad => \debounce_count[27]~8_combout\,
	combout => \debounce_count[20]~23_combout\);

-- Location: FF_X31_Y10_N17
\debounce_count[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[20]~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(20));

-- Location: LCCOMB_X31_Y10_N12
\debounce_count[19]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[19]~22_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(19))))) # (!\debounce_count[27]~8_combout\ & (\Add4~38_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~38_combout\,
	datab => \debounce_count[27]~8_combout\,
	datac => debounce_count(19),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[19]~22_combout\);

-- Location: FF_X31_Y10_N13
\debounce_count[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[19]~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(19));

-- Location: LCCOMB_X31_Y10_N28
\Equal3~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~3_combout\ = (!debounce_count(21) & (!debounce_count(20) & (!debounce_count(18) & !debounce_count(19))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(21),
	datab => debounce_count(20),
	datac => debounce_count(18),
	datad => debounce_count(19),
	combout => \Equal3~3_combout\);

-- Location: LCCOMB_X30_Y11_N4
\debounce_count[7]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[7]~14_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(7))))) # (!\debounce_count[27]~8_combout\ & (\Add4~14_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~14_combout\,
	datac => debounce_count(7),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[7]~14_combout\);

-- Location: FF_X30_Y11_N5
\debounce_count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(7));

-- Location: LCCOMB_X30_Y11_N10
\Equal3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~1_combout\ = (!debounce_count(10) & (!debounce_count(5) & (!debounce_count(7) & !debounce_count(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(10),
	datab => debounce_count(5),
	datac => debounce_count(7),
	datad => debounce_count(11),
	combout => \Equal3~1_combout\);

-- Location: LCCOMB_X30_Y11_N20
\debounce_count[1]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[1]~11_combout\ = (\debounce_count[27]~8_combout\ & (((debounce_count(1))))) # (!\debounce_count[27]~8_combout\ & (\Add4~2_combout\ & ((\debounce_count[27]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \debounce_count[27]~8_combout\,
	datab => \Add4~2_combout\,
	datac => debounce_count(1),
	datad => \debounce_count[27]~6_combout\,
	combout => \debounce_count[1]~11_combout\);

-- Location: FF_X30_Y11_N21
\debounce_count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[1]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(1));

-- Location: LCCOMB_X30_Y11_N8
\Equal3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~0_combout\ = (!debounce_count(0) & (!debounce_count(1) & (!debounce_count(2) & !debounce_count(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => debounce_count(0),
	datab => debounce_count(1),
	datac => debounce_count(2),
	datad => debounce_count(3),
	combout => \Equal3~0_combout\);

-- Location: LCCOMB_X31_Y10_N20
\Equal3~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~4_combout\ = (\Equal3~2_combout\ & (\Equal3~3_combout\ & (\Equal3~1_combout\ & \Equal3~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal3~2_combout\,
	datab => \Equal3~3_combout\,
	datac => \Equal3~1_combout\,
	datad => \Equal3~0_combout\,
	combout => \Equal3~4_combout\);

-- Location: LCCOMB_X31_Y10_N2
\Equal3~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~11_combout\ = (\Equal3~6_combout\ & (\Equal3~5_combout\ & (\Equal3~9_combout\ & \Equal3~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal3~6_combout\,
	datab => \Equal3~5_combout\,
	datac => \Equal3~9_combout\,
	datad => \Equal3~4_combout\,
	combout => \Equal3~11_combout\);

-- Location: LCCOMB_X28_Y10_N10
\debounce_count[31]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \debounce_count[31]~34_combout\ = (debounce_count(31)) # ((\Add4~62_combout\ & !\Equal3~11_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add4~62_combout\,
	datab => \Equal3~11_combout\,
	datac => debounce_count(31),
	combout => \debounce_count[31]~34_combout\);

-- Location: FF_X28_Y10_N11
\debounce_count[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \debounce_count[31]~34_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => debounce_count(31));

-- Location: LCCOMB_X31_Y10_N6
\Equal3~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal3~10_combout\ = (\Equal3~7_combout\ & (!debounce_count(31) & (\Equal3~9_combout\ & \Equal3~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal3~7_combout\,
	datab => debounce_count(31),
	datac => \Equal3~9_combout\,
	datad => \Equal3~4_combout\,
	combout => \Equal3~10_combout\);

-- Location: LCCOMB_X32_Y10_N0
\b_value[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \b_value[0]~1_combout\ = ((\B_last~q\ & (\Equal3~10_combout\ & !\B_reg~q\))) # (!\rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datab => \B_last~q\,
	datac => \Equal3~10_combout\,
	datad => \B_reg~q\,
	combout => \b_value[0]~1_combout\);

-- Location: FF_X32_Y10_N27
\b_value[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \b_value~0_combout\,
	ena => \b_value[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_value(0));

-- Location: LCCOMB_X32_Y10_N4
\b_value[0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \b_value[0]~2_combout\ = (((!b_value(2)) # (!b_value(0))) # (!b_value(3))) # (!b_value(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(1),
	datab => b_value(3),
	datac => b_value(0),
	datad => b_value(2),
	combout => \b_value[0]~2_combout\);

-- Location: LCCOMB_X32_Y10_N14
\b_value~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \b_value~3_combout\ = (\b_value[0]~2_combout\ & (\rst~input_o\ & (b_value(0) $ (b_value(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(0),
	datab => \b_value[0]~2_combout\,
	datac => b_value(1),
	datad => \rst~input_o\,
	combout => \b_value~3_combout\);

-- Location: FF_X32_Y10_N15
\b_value[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \b_value~3_combout\,
	ena => \b_value[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_value(1));

-- Location: LCCOMB_X32_Y10_N10
\Add2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~0_combout\ = (b_value(0) & b_value(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(0),
	datad => b_value(1),
	combout => \Add2~0_combout\);

-- Location: LCCOMB_X32_Y10_N28
\b_value~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \b_value~4_combout\ = (\rst~input_o\ & (\b_value[0]~2_combout\ & (b_value(2) $ (\Add2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datab => \b_value[0]~2_combout\,
	datac => b_value(2),
	datad => \Add2~0_combout\,
	combout => \b_value~4_combout\);

-- Location: FF_X32_Y10_N29
\b_value[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \b_value~4_combout\,
	ena => \b_value[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_value(2));

-- Location: LCCOMB_X32_Y10_N2
\b_value~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \b_value~5_combout\ = (\rst~input_o\ & (b_value(3) $ (((b_value(2) & \Add2~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datab => b_value(2),
	datac => b_value(3),
	datad => \Add2~0_combout\,
	combout => \b_value~5_combout\);

-- Location: FF_X32_Y10_N3
\b_value[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \b_value~5_combout\,
	ena => \b_value[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_value(3));

-- Location: LCCOMB_X33_Y10_N10
\a_value~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \a_value~0_combout\ = (!a_value(0) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => a_value(0),
	datad => \rst~input_o\,
	combout => \a_value~0_combout\);

-- Location: LCCOMB_X33_Y10_N12
\a_value[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \a_value[1]~1_combout\ = ((!\A_reg~q\ & (\Equal3~10_combout\ & \A_last~q\))) # (!\rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \A_reg~q\,
	datab => \rst~input_o\,
	datac => \Equal3~10_combout\,
	datad => \A_last~q\,
	combout => \a_value[1]~1_combout\);

-- Location: FF_X33_Y10_N11
\a_value[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \a_value~0_combout\,
	ena => \a_value[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => a_value(0));

-- Location: LCCOMB_X32_Y10_N8
\Add1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add1~0_combout\ = (a_value(1) & a_value(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => a_value(1),
	datad => a_value(0),
	combout => \Add1~0_combout\);

-- Location: LCCOMB_X33_Y10_N30
\a_value~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \a_value~4_combout\ = (\rst~input_o\ & (\a_value[1]~2_combout\ & (\Add1~0_combout\ $ (a_value(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datab => \Add1~0_combout\,
	datac => a_value(2),
	datad => \a_value[1]~2_combout\,
	combout => \a_value~4_combout\);

-- Location: FF_X33_Y10_N31
\a_value[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \a_value~4_combout\,
	ena => \a_value[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => a_value(2));

-- Location: LCCOMB_X33_Y9_N0
\a_value[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \a_value[1]~2_combout\ = (((!a_value(1)) # (!a_value(2))) # (!a_value(0))) # (!a_value(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => a_value(3),
	datab => a_value(0),
	datac => a_value(2),
	datad => a_value(1),
	combout => \a_value[1]~2_combout\);

-- Location: LCCOMB_X33_Y10_N0
\a_value~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \a_value~3_combout\ = (\a_value[1]~2_combout\ & (\rst~input_o\ & (a_value(0) $ (a_value(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => a_value(0),
	datab => \a_value[1]~2_combout\,
	datac => a_value(1),
	datad => \rst~input_o\,
	combout => \a_value~3_combout\);

-- Location: FF_X33_Y10_N1
\a_value[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \a_value~3_combout\,
	ena => \a_value[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => a_value(1));

-- Location: LCCOMB_X32_Y10_N16
\Add6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add6~0_combout\ = (b_value(0) & (a_value(0) $ (VCC))) # (!b_value(0) & ((a_value(0)) # (GND)))
-- \Add6~1\ = CARRY((a_value(0)) # (!b_value(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(0),
	datab => a_value(0),
	datad => VCC,
	combout => \Add6~0_combout\,
	cout => \Add6~1\);

-- Location: LCCOMB_X32_Y10_N18
\Add6~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add6~2_combout\ = (b_value(1) & ((a_value(1) & (!\Add6~1\)) # (!a_value(1) & ((\Add6~1\) # (GND))))) # (!b_value(1) & ((a_value(1) & (\Add6~1\ & VCC)) # (!a_value(1) & (!\Add6~1\))))
-- \Add6~3\ = CARRY((b_value(1) & ((!\Add6~1\) # (!a_value(1)))) # (!b_value(1) & (!a_value(1) & !\Add6~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => b_value(1),
	datab => a_value(1),
	datad => VCC,
	cin => \Add6~1\,
	combout => \Add6~2_combout\,
	cout => \Add6~3\);

-- Location: LCCOMB_X32_Y10_N20
\Add6~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add6~4_combout\ = ((a_value(2) $ (b_value(2) $ (\Add6~3\)))) # (GND)
-- \Add6~5\ = CARRY((a_value(2) & ((!\Add6~3\) # (!b_value(2)))) # (!a_value(2) & (!b_value(2) & !\Add6~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => a_value(2),
	datab => b_value(2),
	datad => VCC,
	cin => \Add6~3\,
	combout => \Add6~4_combout\,
	cout => \Add6~5\);

-- Location: LCCOMB_X32_Y10_N22
\Add6~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add6~6_combout\ = (a_value(3) & ((b_value(3) & (!\Add6~5\)) # (!b_value(3) & (\Add6~5\ & VCC)))) # (!a_value(3) & ((b_value(3) & ((\Add6~5\) # (GND))) # (!b_value(3) & (!\Add6~5\))))
-- \Add6~7\ = CARRY((a_value(3) & (b_value(3) & !\Add6~5\)) # (!a_value(3) & ((b_value(3)) # (!\Add6~5\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => a_value(3),
	datab => b_value(3),
	datad => VCC,
	cin => \Add6~5\,
	combout => \Add6~6_combout\,
	cout => \Add6~7\);

-- Location: LCCOMB_X32_Y10_N24
\Add6~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add6~8_combout\ = a_value(3) $ (\Add6~7\ $ (b_value(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => a_value(3),
	datad => b_value(3),
	cin => \Add6~7\,
	combout => \Add6~8_combout\);

-- Location: LCCOMB_X32_Y11_N30
\operation~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \operation~0_combout\ = (!operation(0) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => operation(0),
	datad => \rst~input_o\,
	combout => \operation~0_combout\);

-- Location: FF_X32_Y11_N31
\operation[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \operation~0_combout\,
	ena => \operation[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => operation(0));

-- Location: LCCOMB_X33_Y10_N4
\a_value~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \a_value~5_combout\ = (\rst~input_o\ & (a_value(3) $ (((a_value(2) & \Add1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => a_value(2),
	datab => \Add1~0_combout\,
	datac => a_value(3),
	datad => \rst~input_o\,
	combout => \a_value~5_combout\);

-- Location: FF_X33_Y10_N5
\a_value[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \a_value~5_combout\,
	ena => \a_value[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => a_value(3));

-- Location: LCCOMB_X33_Y10_N16
\Add5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add5~0_combout\ = (b_value(0) & (a_value(0) $ (VCC))) # (!b_value(0) & (a_value(0) & VCC))
-- \Add5~1\ = CARRY((b_value(0) & a_value(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(0),
	datab => a_value(0),
	datad => VCC,
	combout => \Add5~0_combout\,
	cout => \Add5~1\);

-- Location: LCCOMB_X33_Y10_N18
\Add5~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add5~2_combout\ = (b_value(1) & ((a_value(1) & (\Add5~1\ & VCC)) # (!a_value(1) & (!\Add5~1\)))) # (!b_value(1) & ((a_value(1) & (!\Add5~1\)) # (!a_value(1) & ((\Add5~1\) # (GND)))))
-- \Add5~3\ = CARRY((b_value(1) & (!a_value(1) & !\Add5~1\)) # (!b_value(1) & ((!\Add5~1\) # (!a_value(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => b_value(1),
	datab => a_value(1),
	datad => VCC,
	cin => \Add5~1\,
	combout => \Add5~2_combout\,
	cout => \Add5~3\);

-- Location: LCCOMB_X33_Y10_N20
\Add5~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add5~4_combout\ = ((a_value(2) $ (b_value(2) $ (!\Add5~3\)))) # (GND)
-- \Add5~5\ = CARRY((a_value(2) & ((b_value(2)) # (!\Add5~3\))) # (!a_value(2) & (b_value(2) & !\Add5~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => a_value(2),
	datab => b_value(2),
	datad => VCC,
	cin => \Add5~3\,
	combout => \Add5~4_combout\,
	cout => \Add5~5\);

-- Location: LCCOMB_X33_Y10_N22
\Add5~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add5~6_combout\ = (b_value(3) & ((a_value(3) & (\Add5~5\ & VCC)) # (!a_value(3) & (!\Add5~5\)))) # (!b_value(3) & ((a_value(3) & (!\Add5~5\)) # (!a_value(3) & ((\Add5~5\) # (GND)))))
-- \Add5~7\ = CARRY((b_value(3) & (!a_value(3) & !\Add5~5\)) # (!b_value(3) & ((!\Add5~5\) # (!a_value(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => b_value(3),
	datab => a_value(3),
	datad => VCC,
	cin => \Add5~5\,
	combout => \Add5~6_combout\,
	cout => \Add5~7\);

-- Location: LCCOMB_X33_Y10_N24
\Add5~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add5~8_combout\ = a_value(3) $ (\Add5~7\ $ (!b_value(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => a_value(3),
	datad => b_value(3),
	cin => \Add5~7\,
	combout => \Add5~8_combout\);

-- Location: LCCOMB_X32_Y10_N6
\c_out~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \c_out~1_combout\ = (\c_out~0_combout\ & ((operation(0) & (\Add6~8_combout\)) # (!operation(0) & ((\Add5~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \c_out~0_combout\,
	datab => \Add6~8_combout\,
	datac => operation(0),
	datad => \Add5~8_combout\,
	combout => \c_out~1_combout\);

-- Location: FF_X32_Y10_N7
\c_out~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \c_out~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \c_out~reg0_q\);

-- Location: LCCOMB_X32_Y11_N20
\operation~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \operation~2_combout\ = operation(0) $ (operation(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => operation(0),
	datac => operation(1),
	combout => \operation~2_combout\);

-- Location: FF_X32_Y11_N21
\operation[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \operation~2_combout\,
	sclr => \ALT_INV_rst~input_o\,
	ena => \operation[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => operation(1));

-- Location: LCCOMB_X33_Y10_N14
\over~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \over~2_combout\ = (operation(0) & (b_value(3) $ ((!a_value(3))))) # (!operation(0) & ((b_value(3) & ((\Add5~6_combout\) # (!a_value(3)))) # (!b_value(3) & ((a_value(3)) # (!\Add5~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100111100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(3),
	datab => a_value(3),
	datac => \Add5~6_combout\,
	datad => operation(0),
	combout => \over~2_combout\);

-- Location: LCCOMB_X33_Y10_N28
\over~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \over~4_combout\ = (!\over~3_combout\ & (!operation(1) & (!\over~2_combout\ & \rst~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \over~3_combout\,
	datab => operation(1),
	datac => \over~2_combout\,
	datad => \rst~input_o\,
	combout => \over~4_combout\);

-- Location: FF_X33_Y10_N29
\over~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \over~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \over~reg0_q\);

-- Location: LCCOMB_X32_Y11_N0
\result~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~4_combout\ = (operation(0) & ((operation(1)) # ((\Add6~4_combout\)))) # (!operation(0) & (!operation(1) & (\Add5~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => operation(0),
	datab => operation(1),
	datac => \Add5~4_combout\,
	datad => \Add6~4_combout\,
	combout => \result~4_combout\);

-- Location: LCCOMB_X32_Y11_N28
\result~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~5_combout\ = (b_value(2) & ((\result~4_combout\) # ((operation(1) & a_value(2))))) # (!b_value(2) & (\result~4_combout\ & ((a_value(2)) # (!operation(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(2),
	datab => operation(1),
	datac => a_value(2),
	datad => \result~4_combout\,
	combout => \result~5_combout\);

-- Location: FF_X32_Y11_N29
\result[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \result~5_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => result(2));

-- Location: LCCOMB_X33_Y8_N20
\anode_sel[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \anode_sel[0]~1_combout\ = !anode_sel(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => anode_sel(0),
	combout => \anode_sel[0]~1_combout\);

-- Location: FF_X33_Y8_N21
\anode_sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \slow_clk~clkctrl_outclk\,
	d => \anode_sel[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => anode_sel(0));

-- Location: LCCOMB_X33_Y10_N2
\result~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~6_combout\ = (operation(0) & ((operation(1)) # ((\Add6~6_combout\)))) # (!operation(0) & (!operation(1) & (\Add5~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => operation(0),
	datab => operation(1),
	datac => \Add5~6_combout\,
	datad => \Add6~6_combout\,
	combout => \result~6_combout\);

-- Location: LCCOMB_X33_Y10_N6
\result~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~7_combout\ = (b_value(3) & ((\result~6_combout\) # ((operation(1) & a_value(3))))) # (!b_value(3) & (\result~6_combout\ & ((a_value(3)) # (!operation(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(3),
	datab => operation(1),
	datac => a_value(3),
	datad => \result~6_combout\,
	combout => \result~7_combout\);

-- Location: FF_X33_Y10_N7
\result[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \result~7_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => result(3));

-- Location: LCCOMB_X32_Y11_N8
\negative~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \negative~0_combout\ = (result(3) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => result(3),
	datad => \rst~input_o\,
	combout => \negative~0_combout\);

-- Location: FF_X32_Y11_N9
negative : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \negative~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \negative~q\);

-- Location: LCCOMB_X33_Y8_N0
\Mux8~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux8~2_combout\ = (anode_sel(1) & (\negative~q\)) # (!anode_sel(1) & ((anode_sel(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => anode_sel(1),
	datab => \negative~q\,
	datac => anode_sel(0),
	combout => \Mux8~2_combout\);

-- Location: LCCOMB_X33_Y10_N8
\result~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~1_combout\ = (\result~0_combout\ & ((operation(1)) # ((\Add6~0_combout\)))) # (!\result~0_combout\ & (!operation(1) & ((\Add5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \result~0_combout\,
	datab => operation(1),
	datac => \Add6~0_combout\,
	datad => \Add5~0_combout\,
	combout => \result~1_combout\);

-- Location: FF_X33_Y10_N9
\result[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \result~1_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => result(0));

-- Location: LCCOMB_X33_Y8_N30
\anode_sel[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \anode_sel[1]~0_combout\ = anode_sel(1) $ (anode_sel(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => anode_sel(1),
	datad => anode_sel(0),
	combout => \anode_sel[1]~0_combout\);

-- Location: FF_X33_Y8_N31
\anode_sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \slow_clk~clkctrl_outclk\,
	d => \anode_sel[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => anode_sel(1));

-- Location: LCCOMB_X33_Y8_N22
\Mux7~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux7~2_combout\ = (anode_sel(1) & ((result(1)) # ((result(0))))) # (!anode_sel(1) & (((b_value(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => result(1),
	datab => result(0),
	datac => anode_sel(1),
	datad => b_value(2),
	combout => \Mux7~2_combout\);

-- Location: LCCOMB_X33_Y8_N12
\Mux7~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux7~3_combout\ = (\Mux8~2_combout\ & (((\Mux7~2_combout\)))) # (!\Mux8~2_combout\ & (!anode_sel(1) & ((a_value(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => anode_sel(1),
	datab => \Mux8~2_combout\,
	datac => \Mux7~2_combout\,
	datad => a_value(2),
	combout => \Mux7~3_combout\);

-- Location: LCCOMB_X33_Y8_N14
\Mux7~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux7~4_combout\ = (anode_sel(1) & (anode_sel(0) & (result(2) $ (\Mux7~3_combout\)))) # (!anode_sel(1) & (((\Mux7~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => anode_sel(1),
	datab => result(2),
	datac => anode_sel(0),
	datad => \Mux7~3_combout\,
	combout => \Mux7~4_combout\);

-- Location: LCCOMB_X33_Y8_N2
\Mux8~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux8~3_combout\ = (anode_sel(1) & (result(1) $ (((\Mux8~2_combout\ & result(0)))))) # (!anode_sel(1) & (((\Mux8~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => result(1),
	datab => \Mux8~2_combout\,
	datac => anode_sel(1),
	datad => result(0),
	combout => \Mux8~3_combout\);

-- Location: LCCOMB_X33_Y8_N28
\Mux8~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux8~6_combout\ = (b_value(1) & (!\Mux8~3_combout\ & ((anode_sel(0)) # (!anode_sel(1))))) # (!b_value(1) & ((anode_sel(0)) # ((!anode_sel(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(1),
	datab => anode_sel(0),
	datac => anode_sel(1),
	datad => \Mux8~3_combout\,
	combout => \Mux8~6_combout\);

-- Location: LCCOMB_X33_Y8_N8
\Mux8~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux8~5_combout\ = ((\Mux8~3_combout\ & ((anode_sel(1)))) # (!\Mux8~3_combout\ & (a_value(1) & !anode_sel(1)))) # (!\Mux8~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => a_value(1),
	datab => \Mux8~3_combout\,
	datac => anode_sel(1),
	datad => \Mux8~6_combout\,
	combout => \Mux8~5_combout\);

-- Location: LCCOMB_X32_Y11_N2
\result~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~2_combout\ = (operation(0) & ((operation(1)) # ((\Add6~2_combout\)))) # (!operation(0) & (!operation(1) & (\Add5~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => operation(0),
	datab => operation(1),
	datac => \Add5~2_combout\,
	datad => \Add6~2_combout\,
	combout => \result~2_combout\);

-- Location: LCCOMB_X32_Y11_N14
\result~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \result~3_combout\ = (a_value(1) & ((\result~2_combout\) # ((operation(1) & b_value(1))))) # (!a_value(1) & (\result~2_combout\ & ((b_value(1)) # (!operation(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => a_value(1),
	datab => operation(1),
	datac => b_value(1),
	datad => \result~2_combout\,
	combout => \result~3_combout\);

-- Location: FF_X32_Y11_N15
\result[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \result~3_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => result(1));

-- Location: LCCOMB_X33_Y8_N24
\Add8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~0_combout\ = result(3) $ (((result(0)) # ((result(1)) # (result(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => result(3),
	datab => result(0),
	datac => result(1),
	datad => result(2),
	combout => \Add8~0_combout\);

-- Location: LCCOMB_X33_Y8_N6
\Mux6~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux6~3_combout\ = (\Mux6~2_combout\ & ((\Add8~0_combout\) # ((!\Mux8~2_combout\)))) # (!\Mux6~2_combout\ & (((b_value(3) & \Mux8~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux6~2_combout\,
	datab => \Add8~0_combout\,
	datac => b_value(3),
	datad => \Mux8~2_combout\,
	combout => \Mux6~3_combout\);

-- Location: LCCOMB_X33_Y8_N4
\Mux6~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux6~4_combout\ = (\Mux6~3_combout\) # ((!anode_sel(0) & anode_sel(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => anode_sel(0),
	datac => anode_sel(1),
	datad => \Mux6~3_combout\,
	combout => \Mux6~4_combout\);

-- Location: LCCOMB_X33_Y8_N16
\Mux9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux9~0_combout\ = (anode_sel(1) & ((anode_sel(0)) # ((!\negative~q\)))) # (!anode_sel(1) & (!anode_sel(0) & ((a_value(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => anode_sel(1),
	datab => anode_sel(0),
	datac => \negative~q\,
	datad => a_value(0),
	combout => \Mux9~0_combout\);

-- Location: LCCOMB_X33_Y8_N18
\Mux9~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux9~1_combout\ = (\Mux9~0_combout\ & (((result(0)) # (!anode_sel(0))))) # (!\Mux9~0_combout\ & (b_value(0) & (anode_sel(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_value(0),
	datab => \Mux9~0_combout\,
	datac => anode_sel(0),
	datad => result(0),
	combout => \Mux9~1_combout\);

-- Location: LCCOMB_X33_Y4_N8
\Mux16~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux16~0_combout\ = (\Mux8~5_combout\ & ((\Mux7~4_combout\ $ (!\Mux6~4_combout\)) # (!\Mux9~1_combout\))) # (!\Mux8~5_combout\ & ((\Mux7~4_combout\) # ((\Mux6~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~4_combout\,
	datab => \Mux8~5_combout\,
	datac => \Mux6~4_combout\,
	datad => \Mux9~1_combout\,
	combout => \Mux16~0_combout\);

-- Location: LCCOMB_X33_Y4_N14
\Mux15~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux15~0_combout\ = (\Mux7~4_combout\ & (\Mux8~5_combout\ & (!\Mux6~4_combout\ & \Mux9~1_combout\))) # (!\Mux7~4_combout\ & ((\Mux8~5_combout\) # ((!\Mux6~4_combout\ & \Mux9~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~4_combout\,
	datab => \Mux8~5_combout\,
	datac => \Mux6~4_combout\,
	datad => \Mux9~1_combout\,
	combout => \Mux15~0_combout\);

-- Location: LCCOMB_X33_Y4_N24
\Mux14~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux14~0_combout\ = (\Mux7~4_combout\ & (!\Mux6~4_combout\ & ((\Mux9~1_combout\) # (!\Mux8~5_combout\)))) # (!\Mux7~4_combout\ & ((\Mux9~1_combout\) # ((\Mux8~5_combout\ & \Mux6~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~4_combout\,
	datab => \Mux8~5_combout\,
	datac => \Mux6~4_combout\,
	datad => \Mux9~1_combout\,
	combout => \Mux14~0_combout\);

-- Location: LCCOMB_X33_Y4_N22
\Mux13~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux13~0_combout\ = (\Mux7~4_combout\ & (!\Mux6~4_combout\ & (\Mux8~5_combout\ $ (!\Mux9~1_combout\)))) # (!\Mux7~4_combout\ & ((\Mux8~5_combout\ & (\Mux6~4_combout\)) # (!\Mux8~5_combout\ & (!\Mux6~4_combout\ & \Mux9~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~4_combout\,
	datab => \Mux8~5_combout\,
	datac => \Mux6~4_combout\,
	datad => \Mux9~1_combout\,
	combout => \Mux13~0_combout\);

-- Location: LCCOMB_X33_Y4_N0
\Mux12~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux12~0_combout\ = (\Mux7~4_combout\ & (((\Mux6~4_combout\)))) # (!\Mux7~4_combout\ & (\Mux8~5_combout\ & ((\Mux6~4_combout\) # (!\Mux9~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~4_combout\,
	datab => \Mux8~5_combout\,
	datac => \Mux6~4_combout\,
	datad => \Mux9~1_combout\,
	combout => \Mux12~0_combout\);

-- Location: LCCOMB_X33_Y4_N10
\Mux11~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux11~0_combout\ = (\Mux7~4_combout\ & ((\Mux6~4_combout\) # (\Mux8~5_combout\ $ (\Mux9~1_combout\)))) # (!\Mux7~4_combout\ & (\Mux8~5_combout\ & (\Mux6~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~4_combout\,
	datab => \Mux8~5_combout\,
	datac => \Mux6~4_combout\,
	datad => \Mux9~1_combout\,
	combout => \Mux11~0_combout\);

-- Location: LCCOMB_X33_Y4_N12
\Mux10~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux10~0_combout\ = (\Mux8~5_combout\ & (!\Mux7~4_combout\ & (\Mux6~4_combout\))) # (!\Mux8~5_combout\ & (!\Mux6~4_combout\ & (\Mux7~4_combout\ $ (\Mux9~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~4_combout\,
	datab => \Mux8~5_combout\,
	datac => \Mux6~4_combout\,
	datad => \Mux9~1_combout\,
	combout => \Mux10~0_combout\);

-- Location: LCCOMB_X29_Y3_N22
\Equal8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal8~0_combout\ = (anode_sel(0)) # (anode_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => anode_sel(0),
	datad => anode_sel(1),
	combout => \Equal8~0_combout\);

-- Location: LCCOMB_X29_Y3_N4
\Equal7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal7~0_combout\ = (anode_sel(0) & !anode_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => anode_sel(0),
	datad => anode_sel(1),
	combout => \Equal7~0_combout\);

-- Location: LCCOMB_X29_Y3_N28
\Mux8~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux8~4_combout\ = (anode_sel(0)) # (!anode_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => anode_sel(0),
	datad => anode_sel(1),
	combout => \Mux8~4_combout\);

-- Location: LCCOMB_X29_Y3_N26
\anode~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \anode~0_combout\ = (!anode_sel(1)) # (!anode_sel(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => anode_sel(0),
	datad => anode_sel(1),
	combout => \anode~0_combout\);

ww_c_out <= \c_out~output_o\;

ww_over <= \over~output_o\;

ww_oper(0) <= \oper[0]~output_o\;

ww_oper(1) <= \oper[1]~output_o\;

ww_display(0) <= \display[0]~output_o\;

ww_display(1) <= \display[1]~output_o\;

ww_display(2) <= \display[2]~output_o\;

ww_display(3) <= \display[3]~output_o\;

ww_display(4) <= \display[4]~output_o\;

ww_display(5) <= \display[5]~output_o\;

ww_display(6) <= \display[6]~output_o\;

ww_anode(0) <= \anode[0]~output_o\;

ww_anode(1) <= \anode[1]~output_o\;

ww_anode(2) <= \anode[2]~output_o\;

ww_anode(3) <= \anode[3]~output_o\;
END structure;


