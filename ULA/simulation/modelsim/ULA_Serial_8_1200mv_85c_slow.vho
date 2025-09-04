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

-- DATE "06/23/2025 14:18:15"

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

ENTITY 	ULA_Serial IS
    PORT (
	CLK : IN std_logic;
	KEY0 : IN std_logic;
	KEY1 : IN std_logic;
	KEY2 : IN std_logic;
	KEY3 : IN std_logic;
	LED0 : OUT std_logic;
	LED1 : OUT std_logic;
	LED2 : OUT std_logic;
	LED3 : OUT std_logic;
	HEX0 : OUT std_logic_vector(3 DOWNTO 0)
	);
END ULA_Serial;

-- Design Ports Information
-- LED0	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED1	=>  Location: PIN_E9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED2	=>  Location: PIN_F10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED3	=>  Location: PIN_F9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_D9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLK	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY0	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY2	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY1	=>  Location: PIN_C9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY3	=>  Location: PIN_B10,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ULA_Serial IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLK : std_logic;
SIGNAL ww_KEY0 : std_logic;
SIGNAL ww_KEY1 : std_logic;
SIGNAL ww_KEY2 : std_logic;
SIGNAL ww_KEY3 : std_logic;
SIGNAL ww_LED0 : std_logic;
SIGNAL ww_LED1 : std_logic;
SIGNAL ww_LED2 : std_logic;
SIGNAL ww_LED3 : std_logic;
SIGNAL ww_HEX0 : std_logic_vector(3 DOWNTO 0);
SIGNAL \CLK~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Add1~4_combout\ : std_logic;
SIGNAL \Add2~0_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \KEY2_pulse~q\ : std_logic;
SIGNAL \state~16_combout\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL \bit_counter[0]~1_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \LED0~output_o\ : std_logic;
SIGNAL \LED1~output_o\ : std_logic;
SIGNAL \LED2~output_o\ : std_logic;
SIGNAL \LED3~output_o\ : std_logic;
SIGNAL \HEX0[0]~output_o\ : std_logic;
SIGNAL \HEX0[1]~output_o\ : std_logic;
SIGNAL \HEX0[2]~output_o\ : std_logic;
SIGNAL \HEX0[3]~output_o\ : std_logic;
SIGNAL \KEY2~input_o\ : std_logic;
SIGNAL \KEY2_sync~0_combout\ : std_logic;
SIGNAL \KEY2_sync~q\ : std_logic;
SIGNAL \KEY2_prev~q\ : std_logic;
SIGNAL \KEY0~input_o\ : std_logic;
SIGNAL \state~29_combout\ : std_logic;
SIGNAL \state.COMPLETE~q\ : std_logic;
SIGNAL \KEY1~input_o\ : std_logic;
SIGNAL \KEY1_sync~0_combout\ : std_logic;
SIGNAL \KEY1_sync~feeder_combout\ : std_logic;
SIGNAL \KEY1_sync~q\ : std_logic;
SIGNAL \KEY1_prev~q\ : std_logic;
SIGNAL \process_0~1_combout\ : std_logic;
SIGNAL \KEY1_pulse~q\ : std_logic;
SIGNAL \KEY3~input_o\ : std_logic;
SIGNAL \KEY3_sync~0_combout\ : std_logic;
SIGNAL \KEY3_sync~feeder_combout\ : std_logic;
SIGNAL \KEY3_sync~q\ : std_logic;
SIGNAL \KEY3_prev~feeder_combout\ : std_logic;
SIGNAL \KEY3_prev~q\ : std_logic;
SIGNAL \process_0~2_combout\ : std_logic;
SIGNAL \KEY3_pulse~q\ : std_logic;
SIGNAL \state~18_combout\ : std_logic;
SIGNAL \state~28_combout\ : std_logic;
SIGNAL \state.IDLE~q\ : std_logic;
SIGNAL \state~19_combout\ : std_logic;
SIGNAL \state~20_combout\ : std_logic;
SIGNAL \state~21_combout\ : std_logic;
SIGNAL \state~22_combout\ : std_logic;
SIGNAL \state~27_combout\ : std_logic;
SIGNAL \state.INPUT_SS~q\ : std_logic;
SIGNAL \Selector0~2_combout\ : std_logic;
SIGNAL \state~25_combout\ : std_logic;
SIGNAL \state~26_combout\ : std_logic;
SIGNAL \state.INPUT_A~q\ : std_logic;
SIGNAL \A_reg[2]~3_combout\ : std_logic;
SIGNAL \bit_counter[0]~0_combout\ : std_logic;
SIGNAL \SS_reg~1_combout\ : std_logic;
SIGNAL \bit_counter[0]~2_combout\ : std_logic;
SIGNAL \bit_counter[0]~3_combout\ : std_logic;
SIGNAL \B_reg[2]~3_combout\ : std_logic;
SIGNAL \bit_counter[0]~4_combout\ : std_logic;
SIGNAL \bit_counter[0]~5_combout\ : std_logic;
SIGNAL \bit_counter[0]~8_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \state~17_combout\ : std_logic;
SIGNAL \bit_counter[2]~6_combout\ : std_logic;
SIGNAL \bit_counter[2]~9_combout\ : std_logic;
SIGNAL \bit_counter[1]~7_combout\ : std_logic;
SIGNAL \state~30_combout\ : std_logic;
SIGNAL \state~23_combout\ : std_logic;
SIGNAL \state~24_combout\ : std_logic;
SIGNAL \state.INPUT_B~q\ : std_logic;
SIGNAL \B_reg~0_combout\ : std_logic;
SIGNAL \B_reg~1_combout\ : std_logic;
SIGNAL \B_reg~2_combout\ : std_logic;
SIGNAL \B_reg[2]~4_combout\ : std_logic;
SIGNAL \A_reg~0_combout\ : std_logic;
SIGNAL \A_reg~1_combout\ : std_logic;
SIGNAL \A_reg~2_combout\ : std_logic;
SIGNAL \A_reg[2]~4_combout\ : std_logic;
SIGNAL \A_reg~5_combout\ : std_logic;
SIGNAL \B_reg~5_combout\ : std_logic;
SIGNAL \B_reg~6_combout\ : std_logic;
SIGNAL \Add1~1\ : std_logic;
SIGNAL \Add1~3\ : std_logic;
SIGNAL \Add1~5\ : std_logic;
SIGNAL \Add1~7\ : std_logic;
SIGNAL \Add1~8_combout\ : std_logic;
SIGNAL \SS_reg~3_combout\ : std_logic;
SIGNAL \SS_reg~2_combout\ : std_logic;
SIGNAL \SS_reg~0_combout\ : std_logic;
SIGNAL \Add2~1\ : std_logic;
SIGNAL \Add2~3\ : std_logic;
SIGNAL \Add2~5\ : std_logic;
SIGNAL \Add2~7\ : std_logic;
SIGNAL \Add2~8_combout\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \Add1~6_combout\ : std_logic;
SIGNAL \Add2~6_combout\ : std_logic;
SIGNAL \Mux0~1_combout\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \Mux5~1_combout\ : std_logic;
SIGNAL \CLK~input_o\ : std_logic;
SIGNAL \CLK~inputclkctrl_outclk\ : std_logic;
SIGNAL \Selector0~3_combout\ : std_logic;
SIGNAL \LED2~reg0_q\ : std_logic;
SIGNAL \Selector1~1_combout\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \Selector1~2_combout\ : std_logic;
SIGNAL \LED3~reg0_q\ : std_logic;
SIGNAL \Add1~0_combout\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \A_reg~6_combout\ : std_logic;
SIGNAL \Mux3~1_combout\ : std_logic;
SIGNAL \Add1~2_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Add2~2_combout\ : std_logic;
SIGNAL \Mux2~1_combout\ : std_logic;
SIGNAL \Add2~4_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux1~1_combout\ : std_logic;
SIGNAL bit_counter : std_logic_vector(2 DOWNTO 0);
SIGNAL SS_reg : std_logic_vector(1 DOWNTO 0);
SIGNAL B_reg : std_logic_vector(3 DOWNTO 0);
SIGNAL A_reg : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_KEY0~input_o\ : std_logic;
SIGNAL \ALT_INV_state.INPUT_SS~q\ : std_logic;

BEGIN

ww_CLK <= CLK;
ww_KEY0 <= KEY0;
ww_KEY1 <= KEY1;
ww_KEY2 <= KEY2;
ww_KEY3 <= KEY3;
LED0 <= ww_LED0;
LED1 <= ww_LED1;
LED2 <= ww_LED2;
LED3 <= ww_LED3;
HEX0 <= ww_HEX0;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\CLK~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLK~input_o\);
\ALT_INV_KEY0~input_o\ <= NOT \KEY0~input_o\;
\ALT_INV_state.INPUT_SS~q\ <= NOT \state.INPUT_SS~q\;

-- Location: LCCOMB_X22_Y22_N10
\Add1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add1~4_combout\ = ((A_reg(2) $ (B_reg(2) $ (!\Add1~3\)))) # (GND)
-- \Add1~5\ = CARRY((A_reg(2) & ((B_reg(2)) # (!\Add1~3\))) # (!A_reg(2) & (B_reg(2) & !\Add1~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(2),
	datab => B_reg(2),
	datad => VCC,
	cin => \Add1~3\,
	combout => \Add1~4_combout\,
	cout => \Add1~5\);

-- Location: LCCOMB_X22_Y22_N16
\Add2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~0_combout\ = (A_reg(0) & ((GND) # (!B_reg(0)))) # (!A_reg(0) & (B_reg(0) $ (GND)))
-- \Add2~1\ = CARRY((A_reg(0)) # (!B_reg(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(0),
	datab => B_reg(0),
	datad => VCC,
	combout => \Add2~0_combout\,
	cout => \Add2~1\);

-- Location: LCCOMB_X21_Y22_N12
\Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (SS_reg(1) & ((B_reg(3) & ((SS_reg(0)) # (A_reg(3)))) # (!B_reg(3) & (SS_reg(0) & A_reg(3))))) # (!SS_reg(1) & (((SS_reg(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => SS_reg(1),
	datab => B_reg(3),
	datac => SS_reg(0),
	datad => A_reg(3),
	combout => \Mux0~0_combout\);

-- Location: FF_X22_Y22_N31
KEY2_pulse : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY2_pulse~q\);

-- Location: LCCOMB_X21_Y21_N14
\state~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~16_combout\ = (!\state.IDLE~q\ & \KEY1_pulse~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \state.IDLE~q\,
	datad => \KEY1_pulse~q\,
	combout => \state~16_combout\);

-- Location: LCCOMB_X22_Y22_N30
\process_0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = (\KEY2_sync~q\ & !\KEY2_prev~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY2_sync~q\,
	datad => \KEY2_prev~q\,
	combout => \process_0~0_combout\);

-- Location: LCCOMB_X23_Y21_N26
\bit_counter[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[0]~1_combout\ = (!\state.INPUT_A~q\ & (\KEY0~input_o\ & ((\state.IDLE~q\) # (!\KEY1_pulse~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.IDLE~q\,
	datab => \KEY1_pulse~q\,
	datac => \state.INPUT_A~q\,
	datad => \KEY0~input_o\,
	combout => \bit_counter[0]~1_combout\);

-- Location: LCCOMB_X23_Y21_N10
\Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = bit_counter(2) $ (((bit_counter(0) & bit_counter(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bit_counter(0),
	datac => bit_counter(2),
	datad => bit_counter(1),
	combout => \Add0~0_combout\);

-- Location: IOOBUF_X23_Y24_N2
\LED0~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux4~0_combout\,
	devoe => ww_devoe,
	o => \LED0~output_o\);

-- Location: IOOBUF_X18_Y24_N23
\LED1~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux5~1_combout\,
	devoe => ww_devoe,
	o => \LED1~output_o\);

-- Location: IOOBUF_X23_Y24_N9
\LED2~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \LED2~reg0_q\,
	devoe => ww_devoe,
	o => \LED2~output_o\);

-- Location: IOOBUF_X23_Y24_N16
\LED3~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \LED3~reg0_q\,
	devoe => ww_devoe,
	o => \LED3~output_o\);

-- Location: IOOBUF_X23_Y24_N23
\HEX0[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux3~1_combout\,
	devoe => ww_devoe,
	o => \HEX0[0]~output_o\);

-- Location: IOOBUF_X21_Y24_N2
\HEX0[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux2~1_combout\,
	devoe => ww_devoe,
	o => \HEX0[1]~output_o\);

-- Location: IOOBUF_X21_Y24_N9
\HEX0[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux1~1_combout\,
	devoe => ww_devoe,
	o => \HEX0[2]~output_o\);

-- Location: IOOBUF_X18_Y24_N16
\HEX0[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux0~1_combout\,
	devoe => ww_devoe,
	o => \HEX0[3]~output_o\);

-- Location: IOIBUF_X34_Y12_N1
\KEY2~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY2,
	o => \KEY2~input_o\);

-- Location: LCCOMB_X33_Y14_N12
\KEY2_sync~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \KEY2_sync~0_combout\ = !\KEY2~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY2~input_o\,
	combout => \KEY2_sync~0_combout\);

-- Location: FF_X22_Y22_N5
KEY2_sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \KEY2_sync~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY2_sync~q\);

-- Location: FF_X22_Y22_N1
KEY2_prev : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \KEY2_sync~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY2_prev~q\);

-- Location: IOIBUF_X34_Y12_N8
\KEY0~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY0,
	o => \KEY0~input_o\);

-- Location: LCCOMB_X22_Y21_N20
\state~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~29_combout\ = (\KEY0~input_o\ & ((\state~25_combout\ & (\Selector0~2_combout\)) # (!\state~25_combout\ & ((\state.COMPLETE~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~2_combout\,
	datab => \KEY0~input_o\,
	datac => \state.COMPLETE~q\,
	datad => \state~25_combout\,
	combout => \state~29_combout\);

-- Location: FF_X22_Y21_N21
\state.COMPLETE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \state~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.COMPLETE~q\);

-- Location: IOIBUF_X18_Y24_N8
\KEY1~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY1,
	o => \KEY1~input_o\);

-- Location: LCCOMB_X21_Y22_N22
\KEY1_sync~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \KEY1_sync~0_combout\ = !\KEY1~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY1~input_o\,
	combout => \KEY1_sync~0_combout\);

-- Location: LCCOMB_X21_Y21_N22
\KEY1_sync~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \KEY1_sync~feeder_combout\ = \KEY1_sync~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY1_sync~0_combout\,
	combout => \KEY1_sync~feeder_combout\);

-- Location: FF_X21_Y21_N23
KEY1_sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \KEY1_sync~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY1_sync~q\);

-- Location: FF_X21_Y21_N29
KEY1_prev : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \KEY1_sync~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY1_prev~q\);

-- Location: LCCOMB_X21_Y21_N6
\process_0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_0~1_combout\ = (\KEY1_sync~q\ & !\KEY1_prev~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY1_sync~q\,
	datad => \KEY1_prev~q\,
	combout => \process_0~1_combout\);

-- Location: FF_X21_Y21_N7
KEY1_pulse : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \process_0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY1_pulse~q\);

-- Location: IOIBUF_X21_Y24_N15
\KEY3~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY3,
	o => \KEY3~input_o\);

-- Location: LCCOMB_X21_Y21_N28
\KEY3_sync~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \KEY3_sync~0_combout\ = !\KEY3~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY3~input_o\,
	combout => \KEY3_sync~0_combout\);

-- Location: LCCOMB_X21_Y21_N20
\KEY3_sync~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \KEY3_sync~feeder_combout\ = \KEY3_sync~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY3_sync~0_combout\,
	combout => \KEY3_sync~feeder_combout\);

-- Location: FF_X21_Y21_N21
KEY3_sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \KEY3_sync~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY3_sync~q\);

-- Location: LCCOMB_X21_Y21_N30
\KEY3_prev~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \KEY3_prev~feeder_combout\ = \KEY3_sync~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \KEY3_sync~q\,
	combout => \KEY3_prev~feeder_combout\);

-- Location: FF_X21_Y21_N31
KEY3_prev : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \KEY3_prev~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY3_prev~q\);

-- Location: LCCOMB_X21_Y21_N12
\process_0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_0~2_combout\ = (!\KEY3_prev~q\ & \KEY3_sync~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY3_prev~q\,
	datad => \KEY3_sync~q\,
	combout => \process_0~2_combout\);

-- Location: FF_X21_Y21_N13
KEY3_pulse : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \process_0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \KEY3_pulse~q\);

-- Location: LCCOMB_X22_Y21_N30
\state~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~18_combout\ = (\state.COMPLETE~q\ & ((\KEY2_pulse~q\) # ((\KEY1_pulse~q\) # (\KEY3_pulse~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY2_pulse~q\,
	datab => \state.COMPLETE~q\,
	datac => \KEY1_pulse~q\,
	datad => \KEY3_pulse~q\,
	combout => \state~18_combout\);

-- Location: LCCOMB_X22_Y21_N14
\state~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~28_combout\ = (\KEY0~input_o\ & ((\state~25_combout\ & (!\state~18_combout\)) # (!\state~25_combout\ & ((\state.IDLE~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state~18_combout\,
	datab => \KEY0~input_o\,
	datac => \state.IDLE~q\,
	datad => \state~25_combout\,
	combout => \state~28_combout\);

-- Location: FF_X22_Y21_N15
\state.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \state~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.IDLE~q\);

-- Location: LCCOMB_X23_Y21_N18
\state~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~19_combout\ = (bit_counter(1) & (!bit_counter(2) & (!bit_counter(0) & \state.IDLE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bit_counter(1),
	datab => bit_counter(2),
	datac => bit_counter(0),
	datad => \state.IDLE~q\,
	combout => \state~19_combout\);

-- Location: LCCOMB_X22_Y21_N24
\state~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~20_combout\ = (\state.COMPLETE~q\ & (\state.IDLE~q\ & (\state~18_combout\))) # (!\state.COMPLETE~q\ & ((\state~19_combout\) # ((\state.IDLE~q\ & \state~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.COMPLETE~q\,
	datab => \state.IDLE~q\,
	datac => \state~18_combout\,
	datad => \state~19_combout\,
	combout => \state~20_combout\);

-- Location: LCCOMB_X22_Y21_N10
\state~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~21_combout\ = (\state~17_combout\ & ((\state~20_combout\) # ((\KEY1_pulse~q\ & !\state.IDLE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state~17_combout\,
	datab => \KEY1_pulse~q\,
	datac => \state.IDLE~q\,
	datad => \state~20_combout\,
	combout => \state~21_combout\);

-- Location: LCCOMB_X22_Y21_N16
\state~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~22_combout\ = (\Equal0~0_combout\ & (\KEY0~input_o\ & ((\state~30_combout\) # (\state~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \KEY0~input_o\,
	datac => \state~30_combout\,
	datad => \state~21_combout\,
	combout => \state~22_combout\);

-- Location: LCCOMB_X22_Y21_N8
\state~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~27_combout\ = (\state.INPUT_B~q\ & ((\state~22_combout\) # ((!\state~23_combout\ & \state.INPUT_SS~q\)))) # (!\state.INPUT_B~q\ & (!\state~23_combout\ & (\state.INPUT_SS~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.INPUT_B~q\,
	datab => \state~23_combout\,
	datac => \state.INPUT_SS~q\,
	datad => \state~22_combout\,
	combout => \state~27_combout\);

-- Location: FF_X22_Y21_N9
\state.INPUT_SS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \state~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.INPUT_SS~q\);

-- Location: LCCOMB_X23_Y21_N6
\Selector0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Selector0~2_combout\ = (bit_counter(1) & (!bit_counter(2) & (!bit_counter(0) & \state.INPUT_SS~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bit_counter(1),
	datab => bit_counter(2),
	datac => bit_counter(0),
	datad => \state.INPUT_SS~q\,
	combout => \Selector0~2_combout\);

-- Location: LCCOMB_X22_Y21_N12
\state~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~25_combout\ = (\state~16_combout\) # ((\state~18_combout\) # ((\state~30_combout\) # (\Selector0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state~16_combout\,
	datab => \state~18_combout\,
	datac => \state~30_combout\,
	datad => \Selector0~2_combout\,
	combout => \state~25_combout\);

-- Location: LCCOMB_X22_Y21_N6
\state~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~26_combout\ = (\KEY0~input_o\ & ((\state~25_combout\ & (\state~16_combout\)) # (!\state~25_combout\ & ((\state.INPUT_A~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state~16_combout\,
	datab => \KEY0~input_o\,
	datac => \state.INPUT_A~q\,
	datad => \state~25_combout\,
	combout => \state~26_combout\);

-- Location: FF_X22_Y21_N7
\state.INPUT_A\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \state~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.INPUT_A~q\);

-- Location: LCCOMB_X21_Y21_N8
\A_reg[2]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_reg[2]~3_combout\ = (!\KEY1_pulse~q\ & ((\KEY1_sync~q\) # (!\KEY1_prev~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY1_sync~q\,
	datab => \KEY1_prev~q\,
	datad => \KEY1_pulse~q\,
	combout => \A_reg[2]~3_combout\);

-- Location: LCCOMB_X23_Y21_N8
\bit_counter[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[0]~0_combout\ = (\KEY0~input_o\ & (!\Equal0~0_combout\ & (\state.INPUT_A~q\ & \A_reg[2]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY0~input_o\,
	datab => \Equal0~0_combout\,
	datac => \state.INPUT_A~q\,
	datad => \A_reg[2]~3_combout\,
	combout => \bit_counter[0]~0_combout\);

-- Location: LCCOMB_X21_Y21_N10
\SS_reg~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \SS_reg~1_combout\ = (\KEY3_prev~q\ & !\KEY3_sync~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY3_prev~q\,
	datad => \KEY3_sync~q\,
	combout => \SS_reg~1_combout\);

-- Location: LCCOMB_X23_Y21_N0
\bit_counter[0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[0]~2_combout\ = (\state.INPUT_SS~q\ & ((bit_counter(1)) # ((bit_counter(0)) # (!bit_counter(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bit_counter(1),
	datab => bit_counter(2),
	datac => bit_counter(0),
	datad => \state.INPUT_SS~q\,
	combout => \bit_counter[0]~2_combout\);

-- Location: LCCOMB_X23_Y21_N14
\bit_counter[0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[0]~3_combout\ = (!\KEY3_pulse~q\ & (!\SS_reg~1_combout\ & ((\bit_counter[0]~2_combout\) # (!\state.INPUT_B~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.INPUT_B~q\,
	datab => \KEY3_pulse~q\,
	datac => \SS_reg~1_combout\,
	datad => \bit_counter[0]~2_combout\,
	combout => \bit_counter[0]~3_combout\);

-- Location: LCCOMB_X22_Y22_N4
\B_reg[2]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg[2]~3_combout\ = (!\KEY2_pulse~q\ & ((\KEY2_sync~q\) # (!\KEY2_prev~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY2_pulse~q\,
	datac => \KEY2_sync~q\,
	datad => \KEY2_prev~q\,
	combout => \B_reg[2]~3_combout\);

-- Location: LCCOMB_X23_Y21_N28
\bit_counter[0]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[0]~4_combout\ = (!\state.INPUT_SS~q\ & (((!\Equal0~0_combout\ & \B_reg[2]~3_combout\)) # (!\state.INPUT_B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.INPUT_SS~q\,
	datab => \Equal0~0_combout\,
	datac => \state.INPUT_B~q\,
	datad => \B_reg[2]~3_combout\,
	combout => \bit_counter[0]~4_combout\);

-- Location: LCCOMB_X23_Y21_N2
\bit_counter[0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[0]~5_combout\ = (\bit_counter[0]~0_combout\) # ((\bit_counter[0]~1_combout\ & ((\bit_counter[0]~3_combout\) # (\bit_counter[0]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bit_counter[0]~1_combout\,
	datab => \bit_counter[0]~0_combout\,
	datac => \bit_counter[0]~3_combout\,
	datad => \bit_counter[0]~4_combout\,
	combout => \bit_counter[0]~5_combout\);

-- Location: LCCOMB_X23_Y21_N22
\bit_counter[0]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[0]~8_combout\ = (bit_counter(0) & ((\bit_counter[0]~5_combout\))) # (!bit_counter(0) & (\bit_counter[2]~6_combout\ & !\bit_counter[0]~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bit_counter[2]~6_combout\,
	datac => bit_counter(0),
	datad => \bit_counter[0]~5_combout\,
	combout => \bit_counter[0]~8_combout\);

-- Location: FF_X23_Y21_N23
\bit_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \bit_counter[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => bit_counter(0));

-- Location: LCCOMB_X23_Y21_N24
\Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (!bit_counter(1) & (!bit_counter(0) & bit_counter(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bit_counter(1),
	datac => bit_counter(0),
	datad => bit_counter(2),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X22_Y21_N4
\state~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~17_combout\ = (!\state.INPUT_A~q\ & !\state.INPUT_B~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.INPUT_A~q\,
	datad => \state.INPUT_B~q\,
	combout => \state~17_combout\);

-- Location: LCCOMB_X23_Y21_N20
\bit_counter[2]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[2]~6_combout\ = (\KEY0~input_o\ & ((\state.INPUT_SS~q\) # ((!\Equal0~0_combout\ & !\state~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY0~input_o\,
	datab => \Equal0~0_combout\,
	datac => \state~17_combout\,
	datad => \state.INPUT_SS~q\,
	combout => \bit_counter[2]~6_combout\);

-- Location: LCCOMB_X23_Y21_N4
\bit_counter[2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[2]~9_combout\ = (\bit_counter[0]~5_combout\ & (((bit_counter(2))))) # (!\bit_counter[0]~5_combout\ & (\Add0~0_combout\ & (\bit_counter[2]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add0~0_combout\,
	datab => \bit_counter[2]~6_combout\,
	datac => bit_counter(2),
	datad => \bit_counter[0]~5_combout\,
	combout => \bit_counter[2]~9_combout\);

-- Location: FF_X23_Y21_N5
\bit_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \bit_counter[2]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => bit_counter(2));

-- Location: LCCOMB_X23_Y21_N12
\bit_counter[1]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \bit_counter[1]~7_combout\ = (\bit_counter[0]~5_combout\ & (((bit_counter(1))))) # (!\bit_counter[0]~5_combout\ & (\bit_counter[2]~6_combout\ & (bit_counter(0) $ (bit_counter(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bit_counter(0),
	datab => \bit_counter[2]~6_combout\,
	datac => bit_counter(1),
	datad => \bit_counter[0]~5_combout\,
	combout => \bit_counter[1]~7_combout\);

-- Location: FF_X23_Y21_N13
\bit_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \bit_counter[1]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => bit_counter(1));

-- Location: LCCOMB_X22_Y21_N26
\state~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~30_combout\ = (!bit_counter(0) & (bit_counter(2) & (!\state~17_combout\ & !bit_counter(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bit_counter(0),
	datab => bit_counter(2),
	datac => \state~17_combout\,
	datad => bit_counter(1),
	combout => \state~30_combout\);

-- Location: LCCOMB_X22_Y21_N18
\state~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~23_combout\ = ((\state~30_combout\) # (\state~21_combout\)) # (!\KEY0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \KEY0~input_o\,
	datac => \state~30_combout\,
	datad => \state~21_combout\,
	combout => \state~23_combout\);

-- Location: LCCOMB_X22_Y21_N0
\state~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \state~24_combout\ = (\state.INPUT_A~q\ & ((\state~22_combout\) # ((!\state~23_combout\ & \state.INPUT_B~q\)))) # (!\state.INPUT_A~q\ & (!\state~23_combout\ & (\state.INPUT_B~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.INPUT_A~q\,
	datab => \state~23_combout\,
	datac => \state.INPUT_B~q\,
	datad => \state~22_combout\,
	combout => \state~24_combout\);

-- Location: FF_X22_Y21_N1
\state.INPUT_B\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \state~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.INPUT_B~q\);

-- Location: LCCOMB_X21_Y22_N4
\B_reg~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg~0_combout\ = (B_reg(3) & ((\KEY2_sync~q\) # ((!\state.INPUT_B~q\) # (!\KEY2_prev~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY2_sync~q\,
	datab => B_reg(3),
	datac => \KEY2_prev~q\,
	datad => \state.INPUT_B~q\,
	combout => \B_reg~0_combout\);

-- Location: LCCOMB_X21_Y22_N28
\B_reg~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg~1_combout\ = (\B_reg~0_combout\) # ((\KEY2_pulse~q\ & \state.INPUT_B~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY2_pulse~q\,
	datac => \B_reg~0_combout\,
	datad => \state.INPUT_B~q\,
	combout => \B_reg~1_combout\);

-- Location: FF_X21_Y22_N29
\B_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \B_reg~1_combout\,
	sclr => \ALT_INV_KEY0~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B_reg(3));

-- Location: LCCOMB_X21_Y22_N16
\B_reg~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg~2_combout\ = (\KEY0~input_o\ & B_reg(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY0~input_o\,
	datad => B_reg(3),
	combout => \B_reg~2_combout\);

-- Location: LCCOMB_X22_Y22_N0
\B_reg[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg[2]~4_combout\ = ((!\B_reg[2]~3_combout\ & \state.INPUT_B~q\)) # (!\KEY0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \B_reg[2]~3_combout\,
	datab => \KEY0~input_o\,
	datad => \state.INPUT_B~q\,
	combout => \B_reg[2]~4_combout\);

-- Location: FF_X22_Y22_N29
\B_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \B_reg~2_combout\,
	sload => VCC,
	ena => \B_reg[2]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B_reg(2));

-- Location: LCCOMB_X21_Y22_N2
\A_reg~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_reg~0_combout\ = (A_reg(3) & (((\KEY1_sync~q\) # (!\KEY1_prev~q\)) # (!\state.INPUT_A~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(3),
	datab => \state.INPUT_A~q\,
	datac => \KEY1_sync~q\,
	datad => \KEY1_prev~q\,
	combout => \A_reg~0_combout\);

-- Location: LCCOMB_X21_Y22_N30
\A_reg~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_reg~1_combout\ = (\A_reg~0_combout\) # ((\state.INPUT_A~q\ & \KEY1_pulse~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \state.INPUT_A~q\,
	datac => \KEY1_pulse~q\,
	datad => \A_reg~0_combout\,
	combout => \A_reg~1_combout\);

-- Location: FF_X21_Y22_N31
\A_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \A_reg~1_combout\,
	sclr => \ALT_INV_KEY0~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A_reg(3));

-- Location: LCCOMB_X21_Y21_N4
\A_reg~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_reg~2_combout\ = (A_reg(3) & \KEY0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => A_reg(3),
	datad => \KEY0~input_o\,
	combout => \A_reg~2_combout\);

-- Location: LCCOMB_X21_Y21_N26
\A_reg[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_reg[2]~4_combout\ = ((!\A_reg[2]~3_combout\ & \state.INPUT_A~q\)) # (!\KEY0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY0~input_o\,
	datac => \A_reg[2]~3_combout\,
	datad => \state.INPUT_A~q\,
	combout => \A_reg[2]~4_combout\);

-- Location: FF_X21_Y21_N5
\A_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \A_reg~2_combout\,
	ena => \A_reg[2]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A_reg(2));

-- Location: LCCOMB_X21_Y21_N18
\A_reg~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_reg~5_combout\ = (A_reg(2) & \KEY0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => A_reg(2),
	datad => \KEY0~input_o\,
	combout => \A_reg~5_combout\);

-- Location: FF_X21_Y21_N19
\A_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \A_reg~5_combout\,
	ena => \A_reg[2]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A_reg(1));

-- Location: LCCOMB_X23_Y22_N10
\B_reg~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg~5_combout\ = (\KEY0~input_o\ & B_reg(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY0~input_o\,
	datad => B_reg(2),
	combout => \B_reg~5_combout\);

-- Location: FF_X22_Y22_N11
\B_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \B_reg~5_combout\,
	sload => VCC,
	ena => \B_reg[2]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B_reg(1));

-- Location: LCCOMB_X22_Y22_N2
\B_reg~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \B_reg~6_combout\ = (\KEY0~input_o\ & B_reg(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY0~input_o\,
	datad => B_reg(1),
	combout => \B_reg~6_combout\);

-- Location: FF_X22_Y22_N3
\B_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \B_reg~6_combout\,
	ena => \B_reg[2]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B_reg(0));

-- Location: LCCOMB_X22_Y22_N6
\Add1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add1~0_combout\ = (A_reg(0) & (B_reg(0) $ (VCC))) # (!A_reg(0) & (B_reg(0) & VCC))
-- \Add1~1\ = CARRY((A_reg(0) & B_reg(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(0),
	datab => B_reg(0),
	datad => VCC,
	combout => \Add1~0_combout\,
	cout => \Add1~1\);

-- Location: LCCOMB_X22_Y22_N8
\Add1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add1~2_combout\ = (B_reg(1) & ((A_reg(1) & (\Add1~1\ & VCC)) # (!A_reg(1) & (!\Add1~1\)))) # (!B_reg(1) & ((A_reg(1) & (!\Add1~1\)) # (!A_reg(1) & ((\Add1~1\) # (GND)))))
-- \Add1~3\ = CARRY((B_reg(1) & (!A_reg(1) & !\Add1~1\)) # (!B_reg(1) & ((!\Add1~1\) # (!A_reg(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => B_reg(1),
	datab => A_reg(1),
	datad => VCC,
	cin => \Add1~1\,
	combout => \Add1~2_combout\,
	cout => \Add1~3\);

-- Location: LCCOMB_X22_Y22_N12
\Add1~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add1~6_combout\ = (A_reg(3) & ((B_reg(3) & (\Add1~5\ & VCC)) # (!B_reg(3) & (!\Add1~5\)))) # (!A_reg(3) & ((B_reg(3) & (!\Add1~5\)) # (!B_reg(3) & ((\Add1~5\) # (GND)))))
-- \Add1~7\ = CARRY((A_reg(3) & (!B_reg(3) & !\Add1~5\)) # (!A_reg(3) & ((!\Add1~5\) # (!B_reg(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(3),
	datab => B_reg(3),
	datad => VCC,
	cin => \Add1~5\,
	combout => \Add1~6_combout\,
	cout => \Add1~7\);

-- Location: LCCOMB_X22_Y22_N14
\Add1~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add1~8_combout\ = !\Add1~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add1~7\,
	combout => \Add1~8_combout\);

-- Location: LCCOMB_X22_Y21_N22
\SS_reg~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \SS_reg~3_combout\ = (\KEY0~input_o\ & \KEY3_pulse~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \KEY0~input_o\,
	datad => \KEY3_pulse~q\,
	combout => \SS_reg~3_combout\);

-- Location: LCCOMB_X21_Y21_N16
\SS_reg~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \SS_reg~2_combout\ = ((\state.INPUT_SS~q\ & ((\KEY3_pulse~q\) # (\SS_reg~1_combout\)))) # (!\KEY0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY0~input_o\,
	datab => \KEY3_pulse~q\,
	datac => \state.INPUT_SS~q\,
	datad => \SS_reg~1_combout\,
	combout => \SS_reg~2_combout\);

-- Location: FF_X22_Y21_N23
\SS_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \SS_reg~3_combout\,
	sclr => \ALT_INV_state.INPUT_SS~q\,
	ena => \SS_reg~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SS_reg(1));

-- Location: LCCOMB_X22_Y21_N28
\SS_reg~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \SS_reg~0_combout\ = (\KEY0~input_o\ & SS_reg(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \KEY0~input_o\,
	datac => SS_reg(1),
	combout => \SS_reg~0_combout\);

-- Location: FF_X22_Y21_N29
\SS_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \SS_reg~0_combout\,
	sclr => \ALT_INV_state.INPUT_SS~q\,
	ena => \SS_reg~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SS_reg(0));

-- Location: LCCOMB_X22_Y22_N18
\Add2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~2_combout\ = (B_reg(1) & ((A_reg(1) & (!\Add2~1\)) # (!A_reg(1) & ((\Add2~1\) # (GND))))) # (!B_reg(1) & ((A_reg(1) & (\Add2~1\ & VCC)) # (!A_reg(1) & (!\Add2~1\))))
-- \Add2~3\ = CARRY((B_reg(1) & ((!\Add2~1\) # (!A_reg(1)))) # (!B_reg(1) & (!A_reg(1) & !\Add2~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => B_reg(1),
	datab => A_reg(1),
	datad => VCC,
	cin => \Add2~1\,
	combout => \Add2~2_combout\,
	cout => \Add2~3\);

-- Location: LCCOMB_X22_Y22_N20
\Add2~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~4_combout\ = ((A_reg(2) $ (B_reg(2) $ (\Add2~3\)))) # (GND)
-- \Add2~5\ = CARRY((A_reg(2) & ((!\Add2~3\) # (!B_reg(2)))) # (!A_reg(2) & (!B_reg(2) & !\Add2~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(2),
	datab => B_reg(2),
	datad => VCC,
	cin => \Add2~3\,
	combout => \Add2~4_combout\,
	cout => \Add2~5\);

-- Location: LCCOMB_X22_Y22_N22
\Add2~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~6_combout\ = (A_reg(3) & ((B_reg(3) & (!\Add2~5\)) # (!B_reg(3) & (\Add2~5\ & VCC)))) # (!A_reg(3) & ((B_reg(3) & ((\Add2~5\) # (GND))) # (!B_reg(3) & (!\Add2~5\))))
-- \Add2~7\ = CARRY((A_reg(3) & (B_reg(3) & !\Add2~5\)) # (!A_reg(3) & ((B_reg(3)) # (!\Add2~5\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(3),
	datab => B_reg(3),
	datad => VCC,
	cin => \Add2~5\,
	combout => \Add2~6_combout\,
	cout => \Add2~7\);

-- Location: LCCOMB_X22_Y22_N24
\Add2~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add2~8_combout\ = !\Add2~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add2~7\,
	combout => \Add2~8_combout\);

-- Location: LCCOMB_X23_Y22_N8
\Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = (!SS_reg(1) & ((SS_reg(0) & ((!\Add2~8_combout\))) # (!SS_reg(0) & (\Add1~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~8_combout\,
	datab => SS_reg(0),
	datac => \Add2~8_combout\,
	datad => SS_reg(1),
	combout => \Mux4~0_combout\);

-- Location: LCCOMB_X21_Y22_N10
\Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux0~1_combout\ = (\Mux0~0_combout\ & (((SS_reg(1)) # (\Add2~6_combout\)))) # (!\Mux0~0_combout\ & (\Add1~6_combout\ & (!SS_reg(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux0~0_combout\,
	datab => \Add1~6_combout\,
	datac => SS_reg(1),
	datad => \Add2~6_combout\,
	combout => \Mux0~1_combout\);

-- Location: LCCOMB_X21_Y22_N24
\Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = (A_reg(3) & (!\Mux0~1_combout\ & (B_reg(3) $ (SS_reg(0))))) # (!A_reg(3) & (\Mux0~1_combout\ & (B_reg(3) $ (!SS_reg(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000100101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A_reg(3),
	datab => B_reg(3),
	datac => SS_reg(0),
	datad => \Mux0~1_combout\,
	combout => \Mux5~0_combout\);

-- Location: LCCOMB_X21_Y22_N26
\Mux5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux5~1_combout\ = (\Mux5~0_combout\ & !SS_reg(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mux5~0_combout\,
	datac => SS_reg(1),
	combout => \Mux5~1_combout\);

-- Location: IOIBUF_X0_Y11_N8
\CLK~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLK,
	o => \CLK~input_o\);

-- Location: CLKCTRL_G2
\CLK~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \CLK~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \CLK~inputclkctrl_outclk\);

-- Location: LCCOMB_X23_Y21_N16
\Selector0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Selector0~3_combout\ = (\state.IDLE~q\ & (!\Selector0~2_combout\ & ((\LED2~reg0_q\)))) # (!\state.IDLE~q\ & (((\KEY1_pulse~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~2_combout\,
	datab => \KEY1_pulse~q\,
	datac => \LED2~reg0_q\,
	datad => \state.IDLE~q\,
	combout => \Selector0~3_combout\);

-- Location: FF_X23_Y21_N17
\LED2~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector0~3_combout\,
	sclr => \ALT_INV_KEY0~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LED2~reg0_q\);

-- Location: LCCOMB_X21_Y21_N24
\Selector1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Selector1~1_combout\ = (\state.INPUT_A~q\) # ((\state.INPUT_SS~q\) # (\state.INPUT_B~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \state.INPUT_A~q\,
	datab => \state.INPUT_SS~q\,
	datac => \state.INPUT_B~q\,
	combout => \Selector1~1_combout\);

-- Location: LCCOMB_X22_Y21_N2
\Selector1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = (!\KEY2_pulse~q\ & (\state.COMPLETE~q\ & (!\KEY1_pulse~q\ & !\KEY3_pulse~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY2_pulse~q\,
	datab => \state.COMPLETE~q\,
	datac => \KEY1_pulse~q\,
	datad => \KEY3_pulse~q\,
	combout => \Selector1~0_combout\);

-- Location: LCCOMB_X23_Y21_N30
\Selector1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Selector1~2_combout\ = (\Selector0~2_combout\) # ((\LED3~reg0_q\ & ((\Selector1~1_combout\) # (\Selector1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~2_combout\,
	datab => \Selector1~1_combout\,
	datac => \LED3~reg0_q\,
	datad => \Selector1~0_combout\,
	combout => \Selector1~2_combout\);

-- Location: FF_X23_Y21_N31
\LED3~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \Selector1~2_combout\,
	sclr => \ALT_INV_KEY0~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \LED3~reg0_q\);

-- Location: LCCOMB_X23_Y22_N22
\Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = (SS_reg(1) & (((SS_reg(0))))) # (!SS_reg(1) & ((SS_reg(0) & (\Add2~0_combout\)) # (!SS_reg(0) & ((\Add1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add2~0_combout\,
	datab => SS_reg(1),
	datac => \Add1~0_combout\,
	datad => SS_reg(0),
	combout => \Mux3~0_combout\);

-- Location: LCCOMB_X21_Y21_N0
\A_reg~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \A_reg~6_combout\ = (A_reg(1) & \KEY0~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => A_reg(1),
	datad => \KEY0~input_o\,
	combout => \A_reg~6_combout\);

-- Location: FF_X21_Y21_N1
\A_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \A_reg~6_combout\,
	ena => \A_reg[2]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A_reg(0));

-- Location: LCCOMB_X23_Y22_N12
\Mux3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux3~1_combout\ = (B_reg(0) & ((\Mux3~0_combout\) # ((SS_reg(1) & A_reg(0))))) # (!B_reg(0) & (\Mux3~0_combout\ & ((A_reg(0)) # (!SS_reg(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B_reg(0),
	datab => SS_reg(1),
	datac => \Mux3~0_combout\,
	datad => A_reg(0),
	combout => \Mux3~1_combout\);

-- Location: LCCOMB_X22_Y22_N26
\Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (B_reg(1) & ((SS_reg(0)) # ((SS_reg(1) & A_reg(1))))) # (!B_reg(1) & (SS_reg(0) & ((A_reg(1)) # (!SS_reg(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B_reg(1),
	datab => SS_reg(0),
	datac => SS_reg(1),
	datad => A_reg(1),
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X23_Y22_N2
\Mux2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux2~1_combout\ = (SS_reg(1) & (((\Mux2~0_combout\)))) # (!SS_reg(1) & ((\Mux2~0_combout\ & ((\Add2~2_combout\))) # (!\Mux2~0_combout\ & (\Add1~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~2_combout\,
	datab => SS_reg(1),
	datac => \Mux2~0_combout\,
	datad => \Add2~2_combout\,
	combout => \Mux2~1_combout\);

-- Location: LCCOMB_X23_Y22_N28
\Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (SS_reg(0) & (((\Add2~4_combout\) # (SS_reg(1))))) # (!SS_reg(0) & (\Add1~4_combout\ & ((!SS_reg(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add1~4_combout\,
	datab => SS_reg(0),
	datac => \Add2~4_combout\,
	datad => SS_reg(1),
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X22_Y22_N28
\Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux1~1_combout\ = (SS_reg(1) & ((\Mux1~0_combout\ & ((B_reg(2)) # (A_reg(2)))) # (!\Mux1~0_combout\ & (B_reg(2) & A_reg(2))))) # (!SS_reg(1) & (\Mux1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => SS_reg(1),
	datab => \Mux1~0_combout\,
	datac => B_reg(2),
	datad => A_reg(2),
	combout => \Mux1~1_combout\);

ww_LED0 <= \LED0~output_o\;

ww_LED1 <= \LED1~output_o\;

ww_LED2 <= \LED2~output_o\;

ww_LED3 <= \LED3~output_o\;

ww_HEX0(0) <= \HEX0[0]~output_o\;

ww_HEX0(1) <= \HEX0[1]~output_o\;

ww_HEX0(2) <= \HEX0[2]~output_o\;

ww_HEX0(3) <= \HEX0[3]~output_o\;
END structure;


