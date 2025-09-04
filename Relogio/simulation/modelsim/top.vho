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

-- DATE "06/11/2025 09:48:25"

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

ENTITY 	top IS
    PORT (
	clk : IN std_logic;
	rst : IN std_logic;
	start_stop : IN std_logic;
	seg : OUT std_logic_vector(6 DOWNTO 0);
	an : OUT std_logic_vector(2 DOWNTO 0)
	);
END top;

-- Design Ports Information
-- seg[0]	=>  Location: PIN_R14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[1]	=>  Location: PIN_N16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[2]	=>  Location: PIN_P16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[3]	=>  Location: PIN_T15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[4]	=>  Location: PIN_P15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[5]	=>  Location: PIN_N12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg[6]	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- an[0]	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- an[1]	=>  Location: PIN_P9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- an[2]	=>  Location: PIN_M10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_N13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start_stop	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF top IS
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
SIGNAL ww_start_stop : std_logic;
SIGNAL ww_seg : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_an : std_logic_vector(2 DOWNTO 0);
SIGNAL \u1|clk_out~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \u1|Add0~0_combout\ : std_logic;
SIGNAL \u1|Add0~1\ : std_logic;
SIGNAL \u1|Add0~2_combout\ : std_logic;
SIGNAL \u1|Add0~3\ : std_logic;
SIGNAL \u1|Add0~4_combout\ : std_logic;
SIGNAL \u1|Add0~5\ : std_logic;
SIGNAL \u1|Add0~6_combout\ : std_logic;
SIGNAL \u1|Add0~7\ : std_logic;
SIGNAL \u1|Add0~8_combout\ : std_logic;
SIGNAL \u1|Add0~9\ : std_logic;
SIGNAL \u1|Add0~10_combout\ : std_logic;
SIGNAL \u1|Add0~11\ : std_logic;
SIGNAL \u1|Add0~12_combout\ : std_logic;
SIGNAL \u1|Add0~13\ : std_logic;
SIGNAL \u1|Add0~14_combout\ : std_logic;
SIGNAL \u1|Add0~15\ : std_logic;
SIGNAL \u1|Add0~16_combout\ : std_logic;
SIGNAL \u1|Add0~17\ : std_logic;
SIGNAL \u1|Add0~18_combout\ : std_logic;
SIGNAL \u1|Add0~19\ : std_logic;
SIGNAL \u1|Add0~20_combout\ : std_logic;
SIGNAL \u1|Add0~21\ : std_logic;
SIGNAL \u1|Add0~22_combout\ : std_logic;
SIGNAL \u1|Add0~23\ : std_logic;
SIGNAL \u1|Add0~24_combout\ : std_logic;
SIGNAL \u1|Add0~25\ : std_logic;
SIGNAL \u1|Add0~26_combout\ : std_logic;
SIGNAL \u1|Add0~27\ : std_logic;
SIGNAL \u1|Add0~28_combout\ : std_logic;
SIGNAL \u1|Add0~29\ : std_logic;
SIGNAL \u1|Add0~30_combout\ : std_logic;
SIGNAL \u1|Add0~31\ : std_logic;
SIGNAL \u1|Add0~32_combout\ : std_logic;
SIGNAL \u1|Add0~33\ : std_logic;
SIGNAL \u1|Add0~34_combout\ : std_logic;
SIGNAL \u1|Add0~35\ : std_logic;
SIGNAL \u1|Add0~36_combout\ : std_logic;
SIGNAL \u1|Add0~37\ : std_logic;
SIGNAL \u1|Add0~38_combout\ : std_logic;
SIGNAL \u1|Add0~39\ : std_logic;
SIGNAL \u1|Add0~40_combout\ : std_logic;
SIGNAL \u1|Add0~41\ : std_logic;
SIGNAL \u1|Add0~42_combout\ : std_logic;
SIGNAL \u1|Add0~43\ : std_logic;
SIGNAL \u1|Add0~44_combout\ : std_logic;
SIGNAL \u1|Add0~45\ : std_logic;
SIGNAL \u1|Add0~46_combout\ : std_logic;
SIGNAL \u1|Add0~47\ : std_logic;
SIGNAL \u1|Add0~48_combout\ : std_logic;
SIGNAL \u1|clk_out~q\ : std_logic;
SIGNAL \u1|Equal0~0_combout\ : std_logic;
SIGNAL \u1|Equal0~1_combout\ : std_logic;
SIGNAL \u1|Equal0~2_combout\ : std_logic;
SIGNAL \u1|Equal0~3_combout\ : std_logic;
SIGNAL \u1|Equal0~4_combout\ : std_logic;
SIGNAL \u1|Equal0~5_combout\ : std_logic;
SIGNAL \u1|Equal0~6_combout\ : std_logic;
SIGNAL \u1|Equal0~7_combout\ : std_logic;
SIGNAL \u1|clk_out~0_combout\ : std_logic;
SIGNAL \u1|count~0_combout\ : std_logic;
SIGNAL \u1|count~1_combout\ : std_logic;
SIGNAL \u1|count~2_combout\ : std_logic;
SIGNAL \u1|count~3_combout\ : std_logic;
SIGNAL \u1|count~4_combout\ : std_logic;
SIGNAL \u1|count~5_combout\ : std_logic;
SIGNAL \u1|count~6_combout\ : std_logic;
SIGNAL \u1|count~7_combout\ : std_logic;
SIGNAL \u1|count~8_combout\ : std_logic;
SIGNAL \u1|count~9_combout\ : std_logic;
SIGNAL \u1|count~10_combout\ : std_logic;
SIGNAL \u1|count~11_combout\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \u1|clk_out~clkctrl_outclk\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \u1|clk_out~feeder_combout\ : std_logic;
SIGNAL \seg[0]~output_o\ : std_logic;
SIGNAL \seg[1]~output_o\ : std_logic;
SIGNAL \seg[2]~output_o\ : std_logic;
SIGNAL \seg[3]~output_o\ : std_logic;
SIGNAL \seg[4]~output_o\ : std_logic;
SIGNAL \seg[5]~output_o\ : std_logic;
SIGNAL \seg[6]~output_o\ : std_logic;
SIGNAL \an[0]~output_o\ : std_logic;
SIGNAL \an[1]~output_o\ : std_logic;
SIGNAL \an[2]~output_o\ : std_logic;
SIGNAL \u2|r_min~4_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \u2|r_sec_units~2_combout\ : std_logic;
SIGNAL \start_stop~input_o\ : std_logic;
SIGNAL \u2|last_button_state~q\ : std_logic;
SIGNAL \u2|running~0_combout\ : std_logic;
SIGNAL \u2|running~q\ : std_logic;
SIGNAL \u2|r_sec_units~0_combout\ : std_logic;
SIGNAL \u2|r_sec_units~1_combout\ : std_logic;
SIGNAL \u2|r_sec_units~3_combout\ : std_logic;
SIGNAL \u2|LessThan0~0_combout\ : std_logic;
SIGNAL \u2|r_sec_tens~1_combout\ : std_logic;
SIGNAL \u2|r_min[3]~0_combout\ : std_logic;
SIGNAL \u2|r_sec_tens~0_combout\ : std_logic;
SIGNAL \u2|r_sec_tens~2_combout\ : std_logic;
SIGNAL \u2|LessThan1~0_combout\ : std_logic;
SIGNAL \u2|r_min[3]~2_combout\ : std_logic;
SIGNAL \u2|r_min~1_combout\ : std_logic;
SIGNAL \u2|r_min~3_combout\ : std_logic;
SIGNAL \u3|mux_sel[0]~1_combout\ : std_logic;
SIGNAL \u3|mux_sel[1]~0_combout\ : std_logic;
SIGNAL \u3|Mux2~0_combout\ : std_logic;
SIGNAL \u3|Mux2~1_combout\ : std_logic;
SIGNAL \u2|r_min~5_combout\ : std_logic;
SIGNAL \u3|Mux0~0_combout\ : std_logic;
SIGNAL \u3|Mux1~0_combout\ : std_logic;
SIGNAL \u3|Mux1~1_combout\ : std_logic;
SIGNAL \u3|Mux3~0_combout\ : std_logic;
SIGNAL \u3|Mux3~1_combout\ : std_logic;
SIGNAL \u3|decoder_inst|Mux6~0_combout\ : std_logic;
SIGNAL \u3|decoder_inst|Mux5~0_combout\ : std_logic;
SIGNAL \u3|decoder_inst|Mux4~0_combout\ : std_logic;
SIGNAL \u3|decoder_inst|Mux3~0_combout\ : std_logic;
SIGNAL \u3|decoder_inst|Mux2~0_combout\ : std_logic;
SIGNAL \u3|decoder_inst|Mux1~0_combout\ : std_logic;
SIGNAL \u3|decoder_inst|Mux0~0_combout\ : std_logic;
SIGNAL \u3|Mux0~1_combout\ : std_logic;
SIGNAL \u3|Mux4~0_combout\ : std_logic;
SIGNAL \u1|count\ : std_logic_vector(24 DOWNTO 0);
SIGNAL \u2|r_sec_units\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \u2|r_sec_tens\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \u2|r_min\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \u3|mux_sel\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \u3|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \u3|decoder_inst|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \u3|ALT_INV_mux_sel\ : std_logic_vector(1 DOWNTO 1);
SIGNAL \ALT_INV_rst~input_o\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst <= rst;
ww_start_stop <= start_stop;
seg <= ww_seg;
an <= ww_an;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\u1|clk_out~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \u1|clk_out~q\);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\u3|ALT_INV_Mux0~1_combout\ <= NOT \u3|Mux0~1_combout\;
\u3|decoder_inst|ALT_INV_Mux0~0_combout\ <= NOT \u3|decoder_inst|Mux0~0_combout\;
\u3|ALT_INV_mux_sel\(1) <= NOT \u3|mux_sel\(1);
\ALT_INV_rst~input_o\ <= NOT \rst~input_o\;

-- Location: LCCOMB_X32_Y13_N8
\u1|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~0_combout\ = \u1|count\(0) $ (VCC)
-- \u1|Add0~1\ = CARRY(\u1|count\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(0),
	datad => VCC,
	combout => \u1|Add0~0_combout\,
	cout => \u1|Add0~1\);

-- Location: LCCOMB_X32_Y13_N10
\u1|Add0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~2_combout\ = (\u1|count\(1) & (!\u1|Add0~1\)) # (!\u1|count\(1) & ((\u1|Add0~1\) # (GND)))
-- \u1|Add0~3\ = CARRY((!\u1|Add0~1\) # (!\u1|count\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(1),
	datad => VCC,
	cin => \u1|Add0~1\,
	combout => \u1|Add0~2_combout\,
	cout => \u1|Add0~3\);

-- Location: LCCOMB_X32_Y13_N12
\u1|Add0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~4_combout\ = (\u1|count\(2) & (\u1|Add0~3\ $ (GND))) # (!\u1|count\(2) & (!\u1|Add0~3\ & VCC))
-- \u1|Add0~5\ = CARRY((\u1|count\(2) & !\u1|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(2),
	datad => VCC,
	cin => \u1|Add0~3\,
	combout => \u1|Add0~4_combout\,
	cout => \u1|Add0~5\);

-- Location: LCCOMB_X32_Y13_N14
\u1|Add0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~6_combout\ = (\u1|count\(3) & (!\u1|Add0~5\)) # (!\u1|count\(3) & ((\u1|Add0~5\) # (GND)))
-- \u1|Add0~7\ = CARRY((!\u1|Add0~5\) # (!\u1|count\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(3),
	datad => VCC,
	cin => \u1|Add0~5\,
	combout => \u1|Add0~6_combout\,
	cout => \u1|Add0~7\);

-- Location: LCCOMB_X32_Y13_N16
\u1|Add0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~8_combout\ = (\u1|count\(4) & (\u1|Add0~7\ $ (GND))) # (!\u1|count\(4) & (!\u1|Add0~7\ & VCC))
-- \u1|Add0~9\ = CARRY((\u1|count\(4) & !\u1|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(4),
	datad => VCC,
	cin => \u1|Add0~7\,
	combout => \u1|Add0~8_combout\,
	cout => \u1|Add0~9\);

-- Location: LCCOMB_X32_Y13_N18
\u1|Add0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~10_combout\ = (\u1|count\(5) & (!\u1|Add0~9\)) # (!\u1|count\(5) & ((\u1|Add0~9\) # (GND)))
-- \u1|Add0~11\ = CARRY((!\u1|Add0~9\) # (!\u1|count\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(5),
	datad => VCC,
	cin => \u1|Add0~9\,
	combout => \u1|Add0~10_combout\,
	cout => \u1|Add0~11\);

-- Location: LCCOMB_X32_Y13_N20
\u1|Add0~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~12_combout\ = (\u1|count\(6) & (\u1|Add0~11\ $ (GND))) # (!\u1|count\(6) & (!\u1|Add0~11\ & VCC))
-- \u1|Add0~13\ = CARRY((\u1|count\(6) & !\u1|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(6),
	datad => VCC,
	cin => \u1|Add0~11\,
	combout => \u1|Add0~12_combout\,
	cout => \u1|Add0~13\);

-- Location: LCCOMB_X32_Y13_N22
\u1|Add0~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~14_combout\ = (\u1|count\(7) & (!\u1|Add0~13\)) # (!\u1|count\(7) & ((\u1|Add0~13\) # (GND)))
-- \u1|Add0~15\ = CARRY((!\u1|Add0~13\) # (!\u1|count\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(7),
	datad => VCC,
	cin => \u1|Add0~13\,
	combout => \u1|Add0~14_combout\,
	cout => \u1|Add0~15\);

-- Location: LCCOMB_X32_Y13_N24
\u1|Add0~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~16_combout\ = (\u1|count\(8) & (\u1|Add0~15\ $ (GND))) # (!\u1|count\(8) & (!\u1|Add0~15\ & VCC))
-- \u1|Add0~17\ = CARRY((\u1|count\(8) & !\u1|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(8),
	datad => VCC,
	cin => \u1|Add0~15\,
	combout => \u1|Add0~16_combout\,
	cout => \u1|Add0~17\);

-- Location: LCCOMB_X32_Y13_N26
\u1|Add0~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~18_combout\ = (\u1|count\(9) & (!\u1|Add0~17\)) # (!\u1|count\(9) & ((\u1|Add0~17\) # (GND)))
-- \u1|Add0~19\ = CARRY((!\u1|Add0~17\) # (!\u1|count\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(9),
	datad => VCC,
	cin => \u1|Add0~17\,
	combout => \u1|Add0~18_combout\,
	cout => \u1|Add0~19\);

-- Location: LCCOMB_X32_Y13_N28
\u1|Add0~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~20_combout\ = (\u1|count\(10) & (\u1|Add0~19\ $ (GND))) # (!\u1|count\(10) & (!\u1|Add0~19\ & VCC))
-- \u1|Add0~21\ = CARRY((\u1|count\(10) & !\u1|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(10),
	datad => VCC,
	cin => \u1|Add0~19\,
	combout => \u1|Add0~20_combout\,
	cout => \u1|Add0~21\);

-- Location: LCCOMB_X32_Y13_N30
\u1|Add0~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~22_combout\ = (\u1|count\(11) & (!\u1|Add0~21\)) # (!\u1|count\(11) & ((\u1|Add0~21\) # (GND)))
-- \u1|Add0~23\ = CARRY((!\u1|Add0~21\) # (!\u1|count\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(11),
	datad => VCC,
	cin => \u1|Add0~21\,
	combout => \u1|Add0~22_combout\,
	cout => \u1|Add0~23\);

-- Location: LCCOMB_X32_Y12_N0
\u1|Add0~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~24_combout\ = (\u1|count\(12) & (\u1|Add0~23\ $ (GND))) # (!\u1|count\(12) & (!\u1|Add0~23\ & VCC))
-- \u1|Add0~25\ = CARRY((\u1|count\(12) & !\u1|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(12),
	datad => VCC,
	cin => \u1|Add0~23\,
	combout => \u1|Add0~24_combout\,
	cout => \u1|Add0~25\);

-- Location: LCCOMB_X32_Y12_N2
\u1|Add0~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~26_combout\ = (\u1|count\(13) & (!\u1|Add0~25\)) # (!\u1|count\(13) & ((\u1|Add0~25\) # (GND)))
-- \u1|Add0~27\ = CARRY((!\u1|Add0~25\) # (!\u1|count\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(13),
	datad => VCC,
	cin => \u1|Add0~25\,
	combout => \u1|Add0~26_combout\,
	cout => \u1|Add0~27\);

-- Location: LCCOMB_X32_Y12_N4
\u1|Add0~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~28_combout\ = (\u1|count\(14) & (\u1|Add0~27\ $ (GND))) # (!\u1|count\(14) & (!\u1|Add0~27\ & VCC))
-- \u1|Add0~29\ = CARRY((\u1|count\(14) & !\u1|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(14),
	datad => VCC,
	cin => \u1|Add0~27\,
	combout => \u1|Add0~28_combout\,
	cout => \u1|Add0~29\);

-- Location: LCCOMB_X32_Y12_N6
\u1|Add0~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~30_combout\ = (\u1|count\(15) & (!\u1|Add0~29\)) # (!\u1|count\(15) & ((\u1|Add0~29\) # (GND)))
-- \u1|Add0~31\ = CARRY((!\u1|Add0~29\) # (!\u1|count\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(15),
	datad => VCC,
	cin => \u1|Add0~29\,
	combout => \u1|Add0~30_combout\,
	cout => \u1|Add0~31\);

-- Location: LCCOMB_X32_Y12_N8
\u1|Add0~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~32_combout\ = (\u1|count\(16) & (\u1|Add0~31\ $ (GND))) # (!\u1|count\(16) & (!\u1|Add0~31\ & VCC))
-- \u1|Add0~33\ = CARRY((\u1|count\(16) & !\u1|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(16),
	datad => VCC,
	cin => \u1|Add0~31\,
	combout => \u1|Add0~32_combout\,
	cout => \u1|Add0~33\);

-- Location: LCCOMB_X32_Y12_N10
\u1|Add0~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~34_combout\ = (\u1|count\(17) & (!\u1|Add0~33\)) # (!\u1|count\(17) & ((\u1|Add0~33\) # (GND)))
-- \u1|Add0~35\ = CARRY((!\u1|Add0~33\) # (!\u1|count\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(17),
	datad => VCC,
	cin => \u1|Add0~33\,
	combout => \u1|Add0~34_combout\,
	cout => \u1|Add0~35\);

-- Location: LCCOMB_X32_Y12_N12
\u1|Add0~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~36_combout\ = (\u1|count\(18) & (\u1|Add0~35\ $ (GND))) # (!\u1|count\(18) & (!\u1|Add0~35\ & VCC))
-- \u1|Add0~37\ = CARRY((\u1|count\(18) & !\u1|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(18),
	datad => VCC,
	cin => \u1|Add0~35\,
	combout => \u1|Add0~36_combout\,
	cout => \u1|Add0~37\);

-- Location: LCCOMB_X32_Y12_N14
\u1|Add0~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~38_combout\ = (\u1|count\(19) & (!\u1|Add0~37\)) # (!\u1|count\(19) & ((\u1|Add0~37\) # (GND)))
-- \u1|Add0~39\ = CARRY((!\u1|Add0~37\) # (!\u1|count\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(19),
	datad => VCC,
	cin => \u1|Add0~37\,
	combout => \u1|Add0~38_combout\,
	cout => \u1|Add0~39\);

-- Location: LCCOMB_X32_Y12_N16
\u1|Add0~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~40_combout\ = (\u1|count\(20) & (\u1|Add0~39\ $ (GND))) # (!\u1|count\(20) & (!\u1|Add0~39\ & VCC))
-- \u1|Add0~41\ = CARRY((\u1|count\(20) & !\u1|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(20),
	datad => VCC,
	cin => \u1|Add0~39\,
	combout => \u1|Add0~40_combout\,
	cout => \u1|Add0~41\);

-- Location: LCCOMB_X32_Y12_N18
\u1|Add0~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~42_combout\ = (\u1|count\(21) & (!\u1|Add0~41\)) # (!\u1|count\(21) & ((\u1|Add0~41\) # (GND)))
-- \u1|Add0~43\ = CARRY((!\u1|Add0~41\) # (!\u1|count\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(21),
	datad => VCC,
	cin => \u1|Add0~41\,
	combout => \u1|Add0~42_combout\,
	cout => \u1|Add0~43\);

-- Location: LCCOMB_X32_Y12_N20
\u1|Add0~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~44_combout\ = (\u1|count\(22) & (\u1|Add0~43\ $ (GND))) # (!\u1|count\(22) & (!\u1|Add0~43\ & VCC))
-- \u1|Add0~45\ = CARRY((\u1|count\(22) & !\u1|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(22),
	datad => VCC,
	cin => \u1|Add0~43\,
	combout => \u1|Add0~44_combout\,
	cout => \u1|Add0~45\);

-- Location: LCCOMB_X32_Y12_N22
\u1|Add0~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~46_combout\ = (\u1|count\(23) & (!\u1|Add0~45\)) # (!\u1|count\(23) & ((\u1|Add0~45\) # (GND)))
-- \u1|Add0~47\ = CARRY((!\u1|Add0~45\) # (!\u1|count\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \u1|count\(23),
	datad => VCC,
	cin => \u1|Add0~45\,
	combout => \u1|Add0~46_combout\,
	cout => \u1|Add0~47\);

-- Location: LCCOMB_X32_Y12_N24
\u1|Add0~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Add0~48_combout\ = \u1|Add0~47\ $ (!\u1|count\(24))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \u1|count\(24),
	cin => \u1|Add0~47\,
	combout => \u1|Add0~48_combout\);

-- Location: FF_X33_Y12_N17
\u1|clk_out\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|clk_out~feeder_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|clk_out~q\);

-- Location: FF_X33_Y12_N23
\u1|count[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(24));

-- Location: FF_X33_Y12_N3
\u1|count[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~1_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(22));

-- Location: FF_X32_Y12_N27
\u1|count[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~2_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(21));

-- Location: FF_X32_Y12_N23
\u1|count[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~46_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(23));

-- Location: LCCOMB_X33_Y12_N18
\u1|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~0_combout\ = (\u1|count\(24) & (\u1|count\(22) & (\u1|count\(21) & !\u1|count\(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(24),
	datab => \u1|count\(22),
	datac => \u1|count\(21),
	datad => \u1|count\(23),
	combout => \u1|Equal0~0_combout\);

-- Location: FF_X32_Y12_N29
\u1|count[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~3_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(20));

-- Location: FF_X33_Y12_N31
\u1|count[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~4_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(19));

-- Location: FF_X32_Y12_N31
\u1|count[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~5_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(18));

-- Location: FF_X32_Y12_N11
\u1|count[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~34_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(17));

-- Location: LCCOMB_X33_Y12_N26
\u1|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~1_combout\ = (!\u1|count\(17) & (\u1|count\(20) & (\u1|count\(19) & \u1|count\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(17),
	datab => \u1|count\(20),
	datac => \u1|count\(19),
	datad => \u1|count\(18),
	combout => \u1|Equal0~1_combout\);

-- Location: FF_X33_Y12_N5
\u1|count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~6_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(16));

-- Location: FF_X33_Y12_N7
\u1|count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~7_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(14));

-- Location: FF_X33_Y12_N9
\u1|count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~8_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(13));

-- Location: FF_X32_Y12_N7
\u1|count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~30_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(15));

-- Location: LCCOMB_X33_Y12_N14
\u1|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~2_combout\ = (\u1|count\(13) & (\u1|count\(16) & (!\u1|count\(15) & \u1|count\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(13),
	datab => \u1|count\(16),
	datac => \u1|count\(15),
	datad => \u1|count\(14),
	combout => \u1|Equal0~2_combout\);

-- Location: FF_X33_Y12_N21
\u1|count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~9_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(12));

-- Location: FF_X32_Y13_N1
\u1|count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~10_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(11));

-- Location: FF_X32_Y13_N29
\u1|count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~20_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(10));

-- Location: FF_X32_Y13_N27
\u1|count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~18_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(9));

-- Location: LCCOMB_X33_Y12_N28
\u1|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~3_combout\ = (!\u1|count\(9) & (\u1|count\(12) & (!\u1|count\(10) & \u1|count\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(9),
	datab => \u1|count\(12),
	datac => \u1|count\(10),
	datad => \u1|count\(11),
	combout => \u1|Equal0~3_combout\);

-- Location: LCCOMB_X33_Y12_N10
\u1|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~4_combout\ = (\u1|Equal0~1_combout\ & (\u1|Equal0~0_combout\ & (\u1|Equal0~2_combout\ & \u1|Equal0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|Equal0~1_combout\,
	datab => \u1|Equal0~0_combout\,
	datac => \u1|Equal0~2_combout\,
	datad => \u1|Equal0~3_combout\,
	combout => \u1|Equal0~4_combout\);

-- Location: FF_X32_Y13_N19
\u1|count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~10_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(5));

-- Location: FF_X32_Y13_N25
\u1|count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~16_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(8));

-- Location: FF_X32_Y13_N23
\u1|count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~14_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(7));

-- Location: FF_X32_Y13_N3
\u1|count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|count~11_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(6));

-- Location: LCCOMB_X32_Y13_N4
\u1|Equal0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~5_combout\ = (!\u1|count\(7) & (\u1|count\(5) & (!\u1|count\(6) & !\u1|count\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(7),
	datab => \u1|count\(5),
	datac => \u1|count\(6),
	datad => \u1|count\(8),
	combout => \u1|Equal0~5_combout\);

-- Location: FF_X32_Y13_N9
\u1|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(0));

-- Location: FF_X32_Y13_N17
\u1|count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~8_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(4));

-- Location: FF_X32_Y13_N15
\u1|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~6_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(3));

-- Location: FF_X32_Y13_N13
\u1|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~4_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(2));

-- Location: FF_X32_Y13_N11
\u1|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u1|Add0~2_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u1|count\(1));

-- Location: LCCOMB_X32_Y13_N6
\u1|Equal0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~6_combout\ = (\u1|count\(1) & (\u1|count\(4) & (\u1|count\(3) & \u1|count\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|count\(1),
	datab => \u1|count\(4),
	datac => \u1|count\(3),
	datad => \u1|count\(2),
	combout => \u1|Equal0~6_combout\);

-- Location: LCCOMB_X33_Y12_N24
\u1|Equal0~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|Equal0~7_combout\ = (\u1|Equal0~6_combout\ & (\u1|count\(0) & (\u1|Equal0~5_combout\ & \u1|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|Equal0~6_combout\,
	datab => \u1|count\(0),
	datac => \u1|Equal0~5_combout\,
	datad => \u1|Equal0~4_combout\,
	combout => \u1|Equal0~7_combout\);

-- Location: LCCOMB_X33_Y12_N12
\u1|clk_out~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|clk_out~0_combout\ = \u1|clk_out~q\ $ (\u1|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|clk_out~q\,
	datad => \u1|Equal0~7_combout\,
	combout => \u1|clk_out~0_combout\);

-- Location: LCCOMB_X33_Y12_N22
\u1|count~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~0_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~48_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~48_combout\,
	combout => \u1|count~0_combout\);

-- Location: LCCOMB_X33_Y12_N2
\u1|count~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~1_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~44_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~44_combout\,
	combout => \u1|count~1_combout\);

-- Location: LCCOMB_X32_Y12_N26
\u1|count~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~2_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~42_combout\,
	combout => \u1|count~2_combout\);

-- Location: LCCOMB_X32_Y12_N28
\u1|count~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~3_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~40_combout\,
	combout => \u1|count~3_combout\);

-- Location: LCCOMB_X33_Y12_N30
\u1|count~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~4_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~38_combout\,
	combout => \u1|count~4_combout\);

-- Location: LCCOMB_X32_Y12_N30
\u1|count~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~5_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~36_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~36_combout\,
	combout => \u1|count~5_combout\);

-- Location: LCCOMB_X33_Y12_N4
\u1|count~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~6_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~32_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~32_combout\,
	combout => \u1|count~6_combout\);

-- Location: LCCOMB_X33_Y12_N6
\u1|count~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~7_combout\ = (\u1|Add0~28_combout\ & !\u1|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u1|Add0~28_combout\,
	datad => \u1|Equal0~7_combout\,
	combout => \u1|count~7_combout\);

-- Location: LCCOMB_X33_Y12_N8
\u1|count~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~8_combout\ = (!\u1|Equal0~7_combout\ & \u1|Add0~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Equal0~7_combout\,
	datad => \u1|Add0~26_combout\,
	combout => \u1|count~8_combout\);

-- Location: LCCOMB_X33_Y12_N20
\u1|count~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~9_combout\ = (\u1|Add0~24_combout\ & !\u1|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u1|Add0~24_combout\,
	datad => \u1|Equal0~7_combout\,
	combout => \u1|count~9_combout\);

-- Location: LCCOMB_X32_Y13_N0
\u1|count~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~10_combout\ = (\u1|Add0~22_combout\ & !\u1|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|Add0~22_combout\,
	datac => \u1|Equal0~7_combout\,
	combout => \u1|count~10_combout\);

-- Location: LCCOMB_X32_Y13_N2
\u1|count~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|count~11_combout\ = (\u1|Add0~12_combout\ & !\u1|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u1|Add0~12_combout\,
	datac => \u1|Equal0~7_combout\,
	combout => \u1|count~11_combout\);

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

-- Location: CLKCTRL_G7
\u1|clk_out~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \u1|clk_out~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \u1|clk_out~clkctrl_outclk\);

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

-- Location: LCCOMB_X33_Y12_N16
\u1|clk_out~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \u1|clk_out~feeder_combout\ = \u1|clk_out~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u1|clk_out~0_combout\,
	combout => \u1|clk_out~feeder_combout\);

-- Location: IOOBUF_X30_Y0_N2
\seg[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|decoder_inst|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \seg[0]~output_o\);

-- Location: IOOBUF_X34_Y7_N23
\seg[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|decoder_inst|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \seg[1]~output_o\);

-- Location: IOOBUF_X34_Y5_N23
\seg[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|decoder_inst|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \seg[2]~output_o\);

-- Location: IOOBUF_X30_Y0_N9
\seg[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|decoder_inst|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \seg[3]~output_o\);

-- Location: IOOBUF_X34_Y4_N16
\seg[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|decoder_inst|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \seg[4]~output_o\);

-- Location: IOOBUF_X32_Y0_N2
\seg[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|decoder_inst|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \seg[5]~output_o\);

-- Location: IOOBUF_X34_Y7_N16
\seg[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|decoder_inst|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \seg[6]~output_o\);

-- Location: IOOBUF_X21_Y0_N16
\an[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|ALT_INV_Mux0~1_combout\,
	devoe => ww_devoe,
	o => \an[0]~output_o\);

-- Location: IOOBUF_X25_Y0_N2
\an[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \an[1]~output_o\);

-- Location: IOOBUF_X28_Y0_N2
\an[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \u3|ALT_INV_mux_sel\(1),
	devoe => ww_devoe,
	o => \an[2]~output_o\);

-- Location: LCCOMB_X26_Y16_N8
\u2|r_min~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_min~4_combout\ = (!\u2|r_min\(3) & (\u2|r_min\(2) $ (((\u2|r_min\(1) & \u2|r_min\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_min\(3),
	datab => \u2|r_min\(1),
	datac => \u2|r_min\(2),
	datad => \u2|r_min\(0),
	combout => \u2|r_min~4_combout\);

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

-- Location: LCCOMB_X25_Y16_N10
\u2|r_sec_units~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_sec_units~2_combout\ = (!\u2|r_sec_units\(3) & (\u2|r_sec_units\(2) $ (((\u2|r_sec_units\(0) & \u2|r_sec_units\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_units\(3),
	datab => \u2|r_sec_units\(0),
	datac => \u2|r_sec_units\(2),
	datad => \u2|r_sec_units\(1),
	combout => \u2|r_sec_units~2_combout\);

-- Location: IOIBUF_X34_Y12_N15
\start_stop~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_start_stop,
	o => \start_stop~input_o\);

-- Location: FF_X26_Y16_N23
\u2|last_button_state\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	asdata => \start_stop~input_o\,
	clrn => \ALT_INV_rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|last_button_state~q\);

-- Location: LCCOMB_X26_Y16_N20
\u2|running~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|running~0_combout\ = \u2|running~q\ $ (((\start_stop~input_o\ & !\u2|last_button_state~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \start_stop~input_o\,
	datac => \u2|running~q\,
	datad => \u2|last_button_state~q\,
	combout => \u2|running~0_combout\);

-- Location: FF_X26_Y16_N21
\u2|running\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|running~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|running~q\);

-- Location: FF_X25_Y16_N11
\u2|r_sec_units[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_sec_units~2_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|running~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_sec_units\(2));

-- Location: LCCOMB_X25_Y16_N22
\u2|r_sec_units~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_sec_units~0_combout\ = (!\u2|r_sec_units\(0) & (((!\u2|r_sec_units\(2) & !\u2|r_sec_units\(1))) # (!\u2|r_sec_units\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_units\(3),
	datab => \u2|r_sec_units\(2),
	datac => \u2|r_sec_units\(0),
	datad => \u2|r_sec_units\(1),
	combout => \u2|r_sec_units~0_combout\);

-- Location: FF_X25_Y16_N23
\u2|r_sec_units[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_sec_units~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|running~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_sec_units\(0));

-- Location: LCCOMB_X25_Y16_N8
\u2|r_sec_units~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_sec_units~1_combout\ = (!\u2|r_sec_units\(3) & (\u2|r_sec_units\(1) $ (\u2|r_sec_units\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_units\(3),
	datac => \u2|r_sec_units\(1),
	datad => \u2|r_sec_units\(0),
	combout => \u2|r_sec_units~1_combout\);

-- Location: FF_X25_Y16_N9
\u2|r_sec_units[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_sec_units~1_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|running~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_sec_units\(1));

-- Location: LCCOMB_X25_Y16_N2
\u2|r_sec_units~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_sec_units~3_combout\ = (\u2|r_sec_units\(0) & (\u2|r_sec_units\(2) & (!\u2|r_sec_units\(3) & \u2|r_sec_units\(1)))) # (!\u2|r_sec_units\(0) & (!\u2|r_sec_units\(2) & (\u2|r_sec_units\(3) & !\u2|r_sec_units\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_units\(0),
	datab => \u2|r_sec_units\(2),
	datac => \u2|r_sec_units\(3),
	datad => \u2|r_sec_units\(1),
	combout => \u2|r_sec_units~3_combout\);

-- Location: FF_X25_Y16_N3
\u2|r_sec_units[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_sec_units~3_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|running~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_sec_units\(3));

-- Location: LCCOMB_X25_Y16_N6
\u2|LessThan0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|LessThan0~0_combout\ = ((!\u2|r_sec_units\(2) & (!\u2|r_sec_units\(1) & !\u2|r_sec_units\(0)))) # (!\u2|r_sec_units\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_units\(2),
	datab => \u2|r_sec_units\(1),
	datac => \u2|r_sec_units\(0),
	datad => \u2|r_sec_units\(3),
	combout => \u2|LessThan0~0_combout\);

-- Location: LCCOMB_X25_Y16_N30
\u2|r_sec_tens~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_sec_tens~1_combout\ = (!\u2|r_sec_tens\(2) & (\u2|r_sec_tens\(1) $ (\u2|r_sec_tens\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_tens\(2),
	datac => \u2|r_sec_tens\(1),
	datad => \u2|r_sec_tens\(0),
	combout => \u2|r_sec_tens~1_combout\);

-- Location: LCCOMB_X25_Y16_N0
\u2|r_min[3]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_min[3]~0_combout\ = (\u2|running~q\ & !\u2|LessThan0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|running~q\,
	datad => \u2|LessThan0~0_combout\,
	combout => \u2|r_min[3]~0_combout\);

-- Location: FF_X25_Y16_N31
\u2|r_sec_tens[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_sec_tens~1_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|r_min[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_sec_tens\(1));

-- Location: LCCOMB_X25_Y16_N4
\u2|r_sec_tens~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_sec_tens~0_combout\ = (!\u2|r_sec_tens\(0) & ((!\u2|r_sec_tens\(1)) # (!\u2|r_sec_tens\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_tens\(2),
	datac => \u2|r_sec_tens\(0),
	datad => \u2|r_sec_tens\(1),
	combout => \u2|r_sec_tens~0_combout\);

-- Location: FF_X25_Y16_N5
\u2|r_sec_tens[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_sec_tens~0_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|r_min[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_sec_tens\(0));

-- Location: LCCOMB_X25_Y16_N28
\u2|r_sec_tens~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_sec_tens~2_combout\ = (\u2|r_sec_tens\(1) & (!\u2|r_sec_tens\(2) & \u2|r_sec_tens\(0))) # (!\u2|r_sec_tens\(1) & (\u2|r_sec_tens\(2) & !\u2|r_sec_tens\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u2|r_sec_tens\(1),
	datac => \u2|r_sec_tens\(2),
	datad => \u2|r_sec_tens\(0),
	combout => \u2|r_sec_tens~2_combout\);

-- Location: FF_X25_Y16_N29
\u2|r_sec_tens[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_sec_tens~2_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|r_min[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_sec_tens\(2));

-- Location: LCCOMB_X25_Y16_N14
\u2|LessThan1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|LessThan1~0_combout\ = ((!\u2|r_sec_tens\(0) & !\u2|r_sec_tens\(1))) # (!\u2|r_sec_tens\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u2|r_sec_tens\(0),
	datac => \u2|r_sec_tens\(1),
	datad => \u2|r_sec_tens\(2),
	combout => \u2|LessThan1~0_combout\);

-- Location: LCCOMB_X26_Y16_N22
\u2|r_min[3]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_min[3]~2_combout\ = (\u2|running~q\ & (!\u2|LessThan0~0_combout\ & !\u2|LessThan1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|running~q\,
	datab => \u2|LessThan0~0_combout\,
	datad => \u2|LessThan1~0_combout\,
	combout => \u2|r_min[3]~2_combout\);

-- Location: FF_X26_Y16_N9
\u2|r_min[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_min~4_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|r_min[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_min\(2));

-- Location: LCCOMB_X26_Y16_N0
\u2|r_min~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_min~1_combout\ = (!\u2|r_min\(0) & (((!\u2|r_min\(2) & !\u2|r_min\(1))) # (!\u2|r_min\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_min\(3),
	datab => \u2|r_min\(2),
	datac => \u2|r_min\(0),
	datad => \u2|r_min\(1),
	combout => \u2|r_min~1_combout\);

-- Location: FF_X26_Y16_N1
\u2|r_min[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_min~1_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|r_min[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_min\(0));

-- Location: LCCOMB_X26_Y16_N24
\u2|r_min~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_min~3_combout\ = (!\u2|r_min\(3) & (\u2|r_min\(1) $ (\u2|r_min\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_min\(3),
	datac => \u2|r_min\(1),
	datad => \u2|r_min\(0),
	combout => \u2|r_min~3_combout\);

-- Location: FF_X26_Y16_N25
\u2|r_min[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_min~3_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|r_min[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_min\(1));

-- Location: LCCOMB_X28_Y13_N28
\u3|mux_sel[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|mux_sel[0]~1_combout\ = !\u3|mux_sel\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u3|mux_sel\(0),
	combout => \u3|mux_sel[0]~1_combout\);

-- Location: FF_X28_Y13_N29
\u3|mux_sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u3|mux_sel[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u3|mux_sel\(0));

-- Location: LCCOMB_X28_Y13_N18
\u3|mux_sel[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|mux_sel[1]~0_combout\ = \u3|mux_sel\(1) $ (\u3|mux_sel\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u3|mux_sel\(1),
	datad => \u3|mux_sel\(0),
	combout => \u3|mux_sel[1]~0_combout\);

-- Location: FF_X28_Y13_N19
\u3|mux_sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \u3|mux_sel[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u3|mux_sel\(1));

-- Location: LCCOMB_X25_Y16_N26
\u3|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux2~0_combout\ = (!\u3|mux_sel\(1) & ((\u3|mux_sel\(0) & (\u2|r_sec_tens\(1))) # (!\u3|mux_sel\(0) & ((\u2|r_sec_units\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|mux_sel\(0),
	datab => \u3|mux_sel\(1),
	datac => \u2|r_sec_tens\(1),
	datad => \u2|r_sec_units\(1),
	combout => \u3|Mux2~0_combout\);

-- Location: LCCOMB_X26_Y16_N30
\u3|Mux2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux2~1_combout\ = (\u3|Mux2~0_combout\) # ((\u2|r_min\(1) & \u3|mux_sel\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u2|r_min\(1),
	datac => \u3|Mux2~0_combout\,
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux2~1_combout\);

-- Location: LCCOMB_X26_Y16_N12
\u2|r_min~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \u2|r_min~5_combout\ = (\u2|r_min\(1) & (\u2|r_min\(2) & (!\u2|r_min\(3) & \u2|r_min\(0)))) # (!\u2|r_min\(1) & (!\u2|r_min\(2) & (\u2|r_min\(3) & !\u2|r_min\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_min\(1),
	datab => \u2|r_min\(2),
	datac => \u2|r_min\(3),
	datad => \u2|r_min\(0),
	combout => \u2|r_min~5_combout\);

-- Location: FF_X26_Y16_N13
\u2|r_min[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \u1|clk_out~clkctrl_outclk\,
	d => \u2|r_min~5_combout\,
	clrn => \ALT_INV_rst~input_o\,
	ena => \u2|r_min[3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \u2|r_min\(3));

-- Location: LCCOMB_X25_Y16_N24
\u3|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux0~0_combout\ = (\u3|mux_sel\(1) & (((\u2|r_min\(3))))) # (!\u3|mux_sel\(1) & (\u2|r_sec_units\(3) & (!\u3|mux_sel\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_units\(3),
	datab => \u3|mux_sel\(0),
	datac => \u2|r_min\(3),
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux0~0_combout\);

-- Location: LCCOMB_X25_Y16_N20
\u3|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux1~0_combout\ = (!\u3|mux_sel\(1) & ((\u3|mux_sel\(0) & (\u2|r_sec_tens\(2))) # (!\u3|mux_sel\(0) & ((\u2|r_sec_units\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u2|r_sec_tens\(2),
	datab => \u3|mux_sel\(0),
	datac => \u2|r_sec_units\(2),
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux1~0_combout\);

-- Location: LCCOMB_X26_Y16_N26
\u3|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux1~1_combout\ = (\u3|Mux1~0_combout\) # ((\u2|r_min\(2) & \u3|mux_sel\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u2|r_min\(2),
	datac => \u3|Mux1~0_combout\,
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux1~1_combout\);

-- Location: LCCOMB_X25_Y16_N16
\u3|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux3~0_combout\ = (!\u3|mux_sel\(1) & ((\u3|mux_sel\(0) & ((\u2|r_sec_tens\(0)))) # (!\u3|mux_sel\(0) & (\u2|r_sec_units\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|mux_sel\(0),
	datab => \u2|r_sec_units\(0),
	datac => \u2|r_sec_tens\(0),
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux3~0_combout\);

-- Location: LCCOMB_X26_Y16_N18
\u3|Mux3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux3~1_combout\ = (\u3|Mux3~0_combout\) # ((\u2|r_min\(0) & \u3|mux_sel\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \u2|r_min\(0),
	datac => \u3|Mux3~0_combout\,
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux3~1_combout\);

-- Location: LCCOMB_X26_Y16_N14
\u3|decoder_inst|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|decoder_inst|Mux6~0_combout\ = (\u3|Mux2~1_combout\ & (\u3|Mux0~0_combout\)) # (!\u3|Mux2~1_combout\ & (\u3|Mux1~1_combout\ $ (((!\u3|Mux0~0_combout\ & \u3|Mux3~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|Mux2~1_combout\,
	datab => \u3|Mux0~0_combout\,
	datac => \u3|Mux1~1_combout\,
	datad => \u3|Mux3~1_combout\,
	combout => \u3|decoder_inst|Mux6~0_combout\);

-- Location: LCCOMB_X26_Y16_N28
\u3|decoder_inst|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|decoder_inst|Mux5~0_combout\ = (\u3|Mux0~0_combout\ & ((\u3|Mux2~1_combout\) # ((\u3|Mux1~1_combout\)))) # (!\u3|Mux0~0_combout\ & (\u3|Mux1~1_combout\ & (\u3|Mux2~1_combout\ $ (\u3|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|Mux2~1_combout\,
	datab => \u3|Mux0~0_combout\,
	datac => \u3|Mux1~1_combout\,
	datad => \u3|Mux3~1_combout\,
	combout => \u3|decoder_inst|Mux5~0_combout\);

-- Location: LCCOMB_X26_Y16_N6
\u3|decoder_inst|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|decoder_inst|Mux4~0_combout\ = (\u3|Mux1~1_combout\ & (((\u3|Mux0~0_combout\)))) # (!\u3|Mux1~1_combout\ & (\u3|Mux2~1_combout\ & ((\u3|Mux0~0_combout\) # (!\u3|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|Mux2~1_combout\,
	datab => \u3|Mux0~0_combout\,
	datac => \u3|Mux1~1_combout\,
	datad => \u3|Mux3~1_combout\,
	combout => \u3|decoder_inst|Mux4~0_combout\);

-- Location: LCCOMB_X26_Y16_N4
\u3|decoder_inst|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|decoder_inst|Mux3~0_combout\ = (\u3|Mux2~1_combout\ & ((\u3|Mux0~0_combout\) # ((\u3|Mux1~1_combout\ & \u3|Mux3~1_combout\)))) # (!\u3|Mux2~1_combout\ & (\u3|Mux1~1_combout\ $ (((!\u3|Mux0~0_combout\ & \u3|Mux3~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|Mux2~1_combout\,
	datab => \u3|Mux0~0_combout\,
	datac => \u3|Mux1~1_combout\,
	datad => \u3|Mux3~1_combout\,
	combout => \u3|decoder_inst|Mux3~0_combout\);

-- Location: LCCOMB_X26_Y16_N2
\u3|decoder_inst|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|decoder_inst|Mux2~0_combout\ = (\u3|Mux3~1_combout\) # ((\u3|Mux2~1_combout\ & (\u3|Mux0~0_combout\)) # (!\u3|Mux2~1_combout\ & ((\u3|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|Mux2~1_combout\,
	datab => \u3|Mux0~0_combout\,
	datac => \u3|Mux1~1_combout\,
	datad => \u3|Mux3~1_combout\,
	combout => \u3|decoder_inst|Mux2~0_combout\);

-- Location: LCCOMB_X26_Y16_N16
\u3|decoder_inst|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|decoder_inst|Mux1~0_combout\ = (\u3|Mux1~1_combout\ & ((\u3|Mux0~0_combout\) # ((\u3|Mux2~1_combout\ & \u3|Mux3~1_combout\)))) # (!\u3|Mux1~1_combout\ & ((\u3|Mux2~1_combout\) # ((!\u3|Mux0~0_combout\ & \u3|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|Mux2~1_combout\,
	datab => \u3|Mux0~0_combout\,
	datac => \u3|Mux1~1_combout\,
	datad => \u3|Mux3~1_combout\,
	combout => \u3|decoder_inst|Mux1~0_combout\);

-- Location: LCCOMB_X26_Y16_N10
\u3|decoder_inst|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|decoder_inst|Mux0~0_combout\ = (\u3|Mux2~1_combout\ & (!\u3|Mux0~0_combout\ & ((!\u3|Mux3~1_combout\) # (!\u3|Mux1~1_combout\)))) # (!\u3|Mux2~1_combout\ & (\u3|Mux0~0_combout\ $ ((\u3|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011000110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \u3|Mux2~1_combout\,
	datab => \u3|Mux0~0_combout\,
	datac => \u3|Mux1~1_combout\,
	datad => \u3|Mux3~1_combout\,
	combout => \u3|decoder_inst|Mux0~0_combout\);

-- Location: LCCOMB_X28_Y13_N8
\u3|Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux0~1_combout\ = (!\u3|mux_sel\(0) & !\u3|mux_sel\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u3|mux_sel\(0),
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux0~1_combout\);

-- Location: LCCOMB_X28_Y13_N14
\u3|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \u3|Mux4~0_combout\ = (\u3|mux_sel\(1)) # (!\u3|mux_sel\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \u3|mux_sel\(0),
	datad => \u3|mux_sel\(1),
	combout => \u3|Mux4~0_combout\);

ww_seg(0) <= \seg[0]~output_o\;

ww_seg(1) <= \seg[1]~output_o\;

ww_seg(2) <= \seg[2]~output_o\;

ww_seg(3) <= \seg[3]~output_o\;

ww_seg(4) <= \seg[4]~output_o\;

ww_seg(5) <= \seg[5]~output_o\;

ww_seg(6) <= \seg[6]~output_o\;

ww_an(0) <= \an[0]~output_o\;

ww_an(1) <= \an[1]~output_o\;

ww_an(2) <= \an[2]~output_o\;
END structure;


