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

-- DATE "06/22/2025 23:07:46"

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

ENTITY 	Exp08 IS
    PORT (
	CLK : IN std_logic;
	RESET : IN std_logic;
	A : IN std_logic;
	B : IN std_logic;
	SS : IN std_logic;
	F : OUT std_logic_vector(3 DOWNTO 0);
	c_out : OUT std_logic;
	over : OUT std_logic;
	S1 : OUT std_logic;
	S0 : OUT std_logic
	);
END Exp08;

-- Design Ports Information
-- F[0]	=>  Location: PIN_K6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- F[1]	=>  Location: PIN_K2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- F[2]	=>  Location: PIN_L2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- F[3]	=>  Location: PIN_K1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- c_out	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- over	=>  Location: PIN_L1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- S1	=>  Location: PIN_J2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- S0	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLK	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SS	=>  Location: PIN_L6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RESET	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- A	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- B	=>  Location: PIN_M16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Exp08 IS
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
SIGNAL ww_RESET : std_logic;
SIGNAL ww_A : std_logic;
SIGNAL ww_B : std_logic;
SIGNAL ww_SS : std_logic;
SIGNAL ww_F : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_c_out : std_logic;
SIGNAL ww_over : std_logic;
SIGNAL ww_S1 : std_logic;
SIGNAL ww_S0 : std_logic;
SIGNAL \op_mode[1]~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \CLK~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Add3|auto_generated|_~0_combout\ : std_logic;
SIGNAL \db_SS~q\ : std_logic;
SIGNAL \Add3|auto_generated|_~1_combout\ : std_logic;
SIGNAL \Add3|auto_generated|_~3_combout\ : std_logic;
SIGNAL \db_A~q\ : std_logic;
SIGNAL \db_B~q\ : std_logic;
SIGNAL \prev_SS~q\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL \prev_A~q\ : std_logic;
SIGNAL \process_0~2_combout\ : std_logic;
SIGNAL \prev_B~q\ : std_logic;
SIGNAL \process_0~3_combout\ : std_logic;
SIGNAL \CLK~input_o\ : std_logic;
SIGNAL \SS~input_o\ : std_logic;
SIGNAL \A~input_o\ : std_logic;
SIGNAL \B~input_o\ : std_logic;
SIGNAL \CLK~inputclkctrl_outclk\ : std_logic;
SIGNAL \prev_SS~feeder_combout\ : std_logic;
SIGNAL \F[0]~output_o\ : std_logic;
SIGNAL \F[1]~output_o\ : std_logic;
SIGNAL \F[2]~output_o\ : std_logic;
SIGNAL \F[3]~output_o\ : std_logic;
SIGNAL \c_out~output_o\ : std_logic;
SIGNAL \over~output_o\ : std_logic;
SIGNAL \S1~output_o\ : std_logic;
SIGNAL \S0~output_o\ : std_logic;
SIGNAL \reg_B[0]~4_combout\ : std_logic;
SIGNAL \RESET~input_o\ : std_logic;
SIGNAL \prev_reset~feeder_combout\ : std_logic;
SIGNAL \prev_reset~q\ : std_logic;
SIGNAL \process_0~1_combout\ : std_logic;
SIGNAL \db_reset~q\ : std_logic;
SIGNAL \op_mode~1_combout\ : std_logic;
SIGNAL \reg_A[0]~4_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \op_mode~0_combout\ : std_logic;
SIGNAL \op_mode[1]~feeder_combout\ : std_logic;
SIGNAL \op_mode[1]~clkctrl_outclk\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[0]~1_cout\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[1]~2_combout\ : std_logic;
SIGNAL \F~0_combout\ : std_logic;
SIGNAL \reg_A[0]~5\ : std_logic;
SIGNAL \reg_A[1]~6_combout\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[1]~3\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[2]~4_combout\ : std_logic;
SIGNAL \reg_B[0]~5\ : std_logic;
SIGNAL \reg_B[1]~6_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \F~1_combout\ : std_logic;
SIGNAL \reg_B[1]~7\ : std_logic;
SIGNAL \reg_B[2]~8_combout\ : std_logic;
SIGNAL \Add3|auto_generated|_~2_combout\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[2]~5\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[3]~6_combout\ : std_logic;
SIGNAL \reg_A[1]~7\ : std_logic;
SIGNAL \reg_A[2]~8_combout\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \F~2_combout\ : std_logic;
SIGNAL \reg_A[2]~9\ : std_logic;
SIGNAL \reg_A[3]~10_combout\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[3]~7\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[4]~8_combout\ : std_logic;
SIGNAL \reg_B[2]~9\ : std_logic;
SIGNAL \reg_B[3]~10_combout\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \F~3_combout\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[4]~9\ : std_logic;
SIGNAL \Add3|auto_generated|result_int[5]~10_combout\ : std_logic;
SIGNAL \c_out~0_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Mux0~1_combout\ : std_logic;
SIGNAL reg_B : std_logic_vector(3 DOWNTO 0);
SIGNAL reg_A : std_logic_vector(3 DOWNTO 0);
SIGNAL op_mode : std_logic_vector(1 DOWNTO 0);
SIGNAL logic_result : std_logic_vector(3 DOWNTO 0);
SIGNAL arith_result : std_logic_vector(4 DOWNTO 0);

BEGIN

ww_CLK <= CLK;
ww_RESET <= RESET;
ww_A <= A;
ww_B <= B;
ww_SS <= SS;
F <= ww_F;
c_out <= ww_c_out;
over <= ww_over;
S1 <= ww_S1;
S0 <= ww_S0;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\op_mode[1]~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & op_mode(1));

\CLK~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLK~input_o\);

-- Location: LCCOMB_X1_Y10_N16
\Add3|auto_generated|_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|_~0_combout\ = op_mode(0) $ (reg_B(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => op_mode(0),
	datad => reg_B(0),
	combout => \Add3|auto_generated|_~0_combout\);

-- Location: FF_X1_Y11_N31
db_SS : dffeas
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
	q => \db_SS~q\);

-- Location: LCCOMB_X1_Y10_N8
\Add3|auto_generated|_~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|_~1_combout\ = op_mode(0) $ (reg_B(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => op_mode(0),
	datad => reg_B(1),
	combout => \Add3|auto_generated|_~1_combout\);

-- Location: LCCOMB_X1_Y10_N14
\Add3|auto_generated|_~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|_~3_combout\ = op_mode(0) $ (reg_B(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => op_mode(0),
	datad => reg_B(3),
	combout => \Add3|auto_generated|_~3_combout\);

-- Location: FF_X2_Y10_N27
db_A : dffeas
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
	q => \db_A~q\);

-- Location: FF_X1_Y10_N13
db_B : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \process_0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \db_B~q\);

-- Location: FF_X1_Y11_N11
prev_SS : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \prev_SS~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \prev_SS~q\);

-- Location: LCCOMB_X1_Y11_N30
\process_0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = (!\SS~input_o\ & \prev_SS~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SS~input_o\,
	datad => \prev_SS~q\,
	combout => \process_0~0_combout\);

-- Location: FF_X3_Y10_N25
prev_A : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \A~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \prev_A~q\);

-- Location: LCCOMB_X2_Y10_N26
\process_0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_0~2_combout\ = (!\A~input_o\ & \prev_A~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \A~input_o\,
	datad => \prev_A~q\,
	combout => \process_0~2_combout\);

-- Location: FF_X3_Y10_N31
prev_B : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	asdata => \B~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \prev_B~q\);

-- Location: LCCOMB_X1_Y10_N12
\process_0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_0~3_combout\ = (!\B~input_o\ & \prev_B~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \B~input_o\,
	datad => \prev_B~q\,
	combout => \process_0~3_combout\);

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

-- Location: IOIBUF_X0_Y9_N8
\SS~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SS,
	o => \SS~input_o\);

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

-- Location: LCCOMB_X1_Y11_N10
\prev_SS~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \prev_SS~feeder_combout\ = \SS~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \SS~input_o\,
	combout => \prev_SS~feeder_combout\);

-- Location: IOOBUF_X0_Y9_N2
\F[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \F~0_combout\,
	devoe => ww_devoe,
	o => \F[0]~output_o\);

-- Location: IOOBUF_X0_Y8_N2
\F[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \F~1_combout\,
	devoe => ww_devoe,
	o => \F[1]~output_o\);

-- Location: IOOBUF_X0_Y8_N16
\F[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \F~2_combout\,
	devoe => ww_devoe,
	o => \F[2]~output_o\);

-- Location: IOOBUF_X0_Y8_N9
\F[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \F~3_combout\,
	devoe => ww_devoe,
	o => \F[3]~output_o\);

-- Location: IOOBUF_X0_Y18_N16
\c_out~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \c_out~0_combout\,
	devoe => ww_devoe,
	o => \c_out~output_o\);

-- Location: IOOBUF_X0_Y8_N23
\over~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux0~1_combout\,
	devoe => ww_devoe,
	o => \over~output_o\);

-- Location: IOOBUF_X0_Y10_N2
\S1~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => op_mode(1),
	devoe => ww_devoe,
	o => \S1~output_o\);

-- Location: IOOBUF_X0_Y10_N23
\S0~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => op_mode(0),
	devoe => ww_devoe,
	o => \S0~output_o\);

-- Location: LCCOMB_X1_Y10_N18
\reg_B[0]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_B[0]~4_combout\ = (\db_B~q\ & (reg_B(0) $ (VCC))) # (!\db_B~q\ & (reg_B(0) & VCC))
-- \reg_B[0]~5\ = CARRY((\db_B~q\ & reg_B(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \db_B~q\,
	datab => reg_B(0),
	datad => VCC,
	combout => \reg_B[0]~4_combout\,
	cout => \reg_B[0]~5\);

-- Location: IOIBUF_X0_Y10_N15
\RESET~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_RESET,
	o => \RESET~input_o\);

-- Location: LCCOMB_X3_Y10_N6
\prev_reset~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \prev_reset~feeder_combout\ = \RESET~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \RESET~input_o\,
	combout => \prev_reset~feeder_combout\);

-- Location: FF_X3_Y10_N7
prev_reset : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \prev_reset~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \prev_reset~q\);

-- Location: LCCOMB_X2_Y10_N0
\process_0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \process_0~1_combout\ = (!\RESET~input_o\ & \prev_reset~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \RESET~input_o\,
	datad => \prev_reset~q\,
	combout => \process_0~1_combout\);

-- Location: FF_X2_Y10_N1
db_reset : dffeas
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
	q => \db_reset~q\);

-- Location: FF_X1_Y10_N19
\reg_B[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_B[0]~4_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_B(0));

-- Location: LCCOMB_X1_Y10_N0
\op_mode~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \op_mode~1_combout\ = (!\db_reset~q\ & (\db_SS~q\ $ (op_mode(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \db_SS~q\,
	datab => \db_reset~q\,
	datac => op_mode(0),
	combout => \op_mode~1_combout\);

-- Location: FF_X1_Y10_N1
\op_mode[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \op_mode~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => op_mode(0));

-- Location: LCCOMB_X2_Y10_N18
\reg_A[0]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_A[0]~4_combout\ = (\db_A~q\ & (reg_A(0) $ (VCC))) # (!\db_A~q\ & (reg_A(0) & VCC))
-- \reg_A[0]~5\ = CARRY((\db_A~q\ & reg_A(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \db_A~q\,
	datab => reg_A(0),
	datad => VCC,
	combout => \reg_A[0]~4_combout\,
	cout => \reg_A[0]~5\);

-- Location: FF_X2_Y10_N19
\reg_A[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_A[0]~4_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_A(0));

-- Location: LCCOMB_X1_Y10_N26
\Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (reg_B(0) & ((op_mode(0)) # (reg_A(0)))) # (!reg_B(0) & (op_mode(0) & reg_A(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_B(0),
	datac => op_mode(0),
	datad => reg_A(0),
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X1_Y11_N26
\op_mode~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \op_mode~0_combout\ = (!\db_reset~q\ & (op_mode(1) $ (((\db_SS~q\ & op_mode(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \db_SS~q\,
	datab => op_mode(0),
	datac => op_mode(1),
	datad => \db_reset~q\,
	combout => \op_mode~0_combout\);

-- Location: LCCOMB_X1_Y11_N12
\op_mode[1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \op_mode[1]~feeder_combout\ = \op_mode~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \op_mode~0_combout\,
	combout => \op_mode[1]~feeder_combout\);

-- Location: FF_X1_Y11_N13
\op_mode[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \op_mode[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => op_mode(1));

-- Location: CLKCTRL_G1
\op_mode[1]~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \op_mode[1]~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \op_mode[1]~clkctrl_outclk\);

-- Location: LCCOMB_X1_Y10_N10
\logic_result[0]\ : cycloneive_lcell_comb
-- Equation(s):
-- logic_result(0) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Mux1~0_combout\))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & (logic_result(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => logic_result(0),
	datac => \Mux1~0_combout\,
	datad => \op_mode[1]~clkctrl_outclk\,
	combout => logic_result(0));

-- Location: LCCOMB_X2_Y10_N6
\Add3|auto_generated|result_int[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|result_int[0]~1_cout\ = CARRY(op_mode(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => op_mode(0),
	datad => VCC,
	cout => \Add3|auto_generated|result_int[0]~1_cout\);

-- Location: LCCOMB_X2_Y10_N8
\Add3|auto_generated|result_int[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|result_int[1]~2_combout\ = (\Add3|auto_generated|_~0_combout\ & ((reg_A(0) & (\Add3|auto_generated|result_int[0]~1_cout\ & VCC)) # (!reg_A(0) & (!\Add3|auto_generated|result_int[0]~1_cout\)))) # (!\Add3|auto_generated|_~0_combout\ & 
-- ((reg_A(0) & (!\Add3|auto_generated|result_int[0]~1_cout\)) # (!reg_A(0) & ((\Add3|auto_generated|result_int[0]~1_cout\) # (GND)))))
-- \Add3|auto_generated|result_int[1]~3\ = CARRY((\Add3|auto_generated|_~0_combout\ & (!reg_A(0) & !\Add3|auto_generated|result_int[0]~1_cout\)) # (!\Add3|auto_generated|_~0_combout\ & ((!\Add3|auto_generated|result_int[0]~1_cout\) # (!reg_A(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3|auto_generated|_~0_combout\,
	datab => reg_A(0),
	datad => VCC,
	cin => \Add3|auto_generated|result_int[0]~1_cout\,
	combout => \Add3|auto_generated|result_int[1]~2_combout\,
	cout => \Add3|auto_generated|result_int[1]~3\);

-- Location: LCCOMB_X3_Y10_N4
\arith_result[0]\ : cycloneive_lcell_comb
-- Equation(s):
-- arith_result(0) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & (arith_result(0))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Add3|auto_generated|result_int[1]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => arith_result(0),
	datac => \op_mode[1]~clkctrl_outclk\,
	datad => \Add3|auto_generated|result_int[1]~2_combout\,
	combout => arith_result(0));

-- Location: LCCOMB_X1_Y11_N24
\F~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \F~0_combout\ = (op_mode(1) & (logic_result(0))) # (!op_mode(1) & ((arith_result(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => logic_result(0),
	datac => arith_result(0),
	datad => op_mode(1),
	combout => \F~0_combout\);

-- Location: LCCOMB_X2_Y10_N20
\reg_A[1]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_A[1]~6_combout\ = (reg_A(1) & (!\reg_A[0]~5\)) # (!reg_A(1) & ((\reg_A[0]~5\) # (GND)))
-- \reg_A[1]~7\ = CARRY((!\reg_A[0]~5\) # (!reg_A(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => reg_A(1),
	datad => VCC,
	cin => \reg_A[0]~5\,
	combout => \reg_A[1]~6_combout\,
	cout => \reg_A[1]~7\);

-- Location: FF_X2_Y10_N21
\reg_A[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_A[1]~6_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_A(1));

-- Location: LCCOMB_X2_Y10_N10
\Add3|auto_generated|result_int[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|result_int[2]~4_combout\ = ((\Add3|auto_generated|_~1_combout\ $ (reg_A(1) $ (!\Add3|auto_generated|result_int[1]~3\)))) # (GND)
-- \Add3|auto_generated|result_int[2]~5\ = CARRY((\Add3|auto_generated|_~1_combout\ & ((reg_A(1)) # (!\Add3|auto_generated|result_int[1]~3\))) # (!\Add3|auto_generated|_~1_combout\ & (reg_A(1) & !\Add3|auto_generated|result_int[1]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3|auto_generated|_~1_combout\,
	datab => reg_A(1),
	datad => VCC,
	cin => \Add3|auto_generated|result_int[1]~3\,
	combout => \Add3|auto_generated|result_int[2]~4_combout\,
	cout => \Add3|auto_generated|result_int[2]~5\);

-- Location: LCCOMB_X2_Y10_N4
\arith_result[1]\ : cycloneive_lcell_comb
-- Equation(s):
-- arith_result(1) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & (arith_result(1))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Add3|auto_generated|result_int[2]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => arith_result(1),
	datac => \op_mode[1]~clkctrl_outclk\,
	datad => \Add3|auto_generated|result_int[2]~4_combout\,
	combout => arith_result(1));

-- Location: LCCOMB_X1_Y10_N20
\reg_B[1]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_B[1]~6_combout\ = (reg_B(1) & (!\reg_B[0]~5\)) # (!reg_B(1) & ((\reg_B[0]~5\) # (GND)))
-- \reg_B[1]~7\ = CARRY((!\reg_B[0]~5\) # (!reg_B(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => reg_B(1),
	datad => VCC,
	cin => \reg_B[0]~5\,
	combout => \reg_B[1]~6_combout\,
	cout => \reg_B[1]~7\);

-- Location: FF_X1_Y10_N21
\reg_B[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_B[1]~6_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_B(1));

-- Location: LCCOMB_X1_Y10_N2
\Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (op_mode(0) & ((reg_A(1)) # (reg_B(1)))) # (!op_mode(0) & (reg_A(1) & reg_B(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => op_mode(0),
	datac => reg_A(1),
	datad => reg_B(1),
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X1_Y10_N4
\logic_result[1]\ : cycloneive_lcell_comb
-- Equation(s):
-- logic_result(1) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Mux2~0_combout\))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & (logic_result(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => logic_result(1),
	datac => \op_mode[1]~clkctrl_outclk\,
	datad => \Mux2~0_combout\,
	combout => logic_result(1));

-- Location: LCCOMB_X1_Y11_N8
\F~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \F~1_combout\ = (op_mode(1) & ((logic_result(1)))) # (!op_mode(1) & (arith_result(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => op_mode(1),
	datac => arith_result(1),
	datad => logic_result(1),
	combout => \F~1_combout\);

-- Location: LCCOMB_X1_Y10_N22
\reg_B[2]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_B[2]~8_combout\ = (reg_B(2) & (\reg_B[1]~7\ $ (GND))) # (!reg_B(2) & (!\reg_B[1]~7\ & VCC))
-- \reg_B[2]~9\ = CARRY((reg_B(2) & !\reg_B[1]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => reg_B(2),
	datad => VCC,
	cin => \reg_B[1]~7\,
	combout => \reg_B[2]~8_combout\,
	cout => \reg_B[2]~9\);

-- Location: FF_X1_Y10_N23
\reg_B[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_B[2]~8_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_B(2));

-- Location: LCCOMB_X1_Y10_N28
\Add3|auto_generated|_~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|_~2_combout\ = reg_B(2) $ (op_mode(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => reg_B(2),
	datad => op_mode(0),
	combout => \Add3|auto_generated|_~2_combout\);

-- Location: LCCOMB_X2_Y10_N12
\Add3|auto_generated|result_int[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|result_int[3]~6_combout\ = (reg_A(2) & ((\Add3|auto_generated|_~2_combout\ & (\Add3|auto_generated|result_int[2]~5\ & VCC)) # (!\Add3|auto_generated|_~2_combout\ & (!\Add3|auto_generated|result_int[2]~5\)))) # (!reg_A(2) & 
-- ((\Add3|auto_generated|_~2_combout\ & (!\Add3|auto_generated|result_int[2]~5\)) # (!\Add3|auto_generated|_~2_combout\ & ((\Add3|auto_generated|result_int[2]~5\) # (GND)))))
-- \Add3|auto_generated|result_int[3]~7\ = CARRY((reg_A(2) & (!\Add3|auto_generated|_~2_combout\ & !\Add3|auto_generated|result_int[2]~5\)) # (!reg_A(2) & ((!\Add3|auto_generated|result_int[2]~5\) # (!\Add3|auto_generated|_~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => reg_A(2),
	datab => \Add3|auto_generated|_~2_combout\,
	datad => VCC,
	cin => \Add3|auto_generated|result_int[2]~5\,
	combout => \Add3|auto_generated|result_int[3]~6_combout\,
	cout => \Add3|auto_generated|result_int[3]~7\);

-- Location: LCCOMB_X2_Y10_N30
\arith_result[2]\ : cycloneive_lcell_comb
-- Equation(s):
-- arith_result(2) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & (arith_result(2))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Add3|auto_generated|result_int[3]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => arith_result(2),
	datac => \op_mode[1]~clkctrl_outclk\,
	datad => \Add3|auto_generated|result_int[3]~6_combout\,
	combout => arith_result(2));

-- Location: LCCOMB_X2_Y10_N22
\reg_A[2]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_A[2]~8_combout\ = (reg_A(2) & (\reg_A[1]~7\ $ (GND))) # (!reg_A(2) & (!\reg_A[1]~7\ & VCC))
-- \reg_A[2]~9\ = CARRY((reg_A(2) & !\reg_A[1]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => reg_A(2),
	datad => VCC,
	cin => \reg_A[1]~7\,
	combout => \reg_A[2]~8_combout\,
	cout => \reg_A[2]~9\);

-- Location: FF_X2_Y10_N23
\reg_A[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_A[2]~8_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_A(2));

-- Location: LCCOMB_X1_Y10_N30
\Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = (op_mode(0) & ((reg_B(2)) # (reg_A(2)))) # (!op_mode(0) & (reg_B(2) & reg_A(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => op_mode(0),
	datac => reg_B(2),
	datad => reg_A(2),
	combout => \Mux4~0_combout\);

-- Location: LCCOMB_X1_Y10_N6
\logic_result[2]\ : cycloneive_lcell_comb
-- Equation(s):
-- logic_result(2) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Mux4~0_combout\))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & (logic_result(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => logic_result(2),
	datac => \Mux4~0_combout\,
	datad => \op_mode[1]~clkctrl_outclk\,
	combout => logic_result(2));

-- Location: LCCOMB_X1_Y11_N18
\F~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \F~2_combout\ = (op_mode(1) & ((logic_result(2)))) # (!op_mode(1) & (arith_result(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => op_mode(1),
	datac => arith_result(2),
	datad => logic_result(2),
	combout => \F~2_combout\);

-- Location: LCCOMB_X2_Y10_N24
\reg_A[3]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_A[3]~10_combout\ = \reg_A[2]~9\ $ (reg_A(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => reg_A(3),
	cin => \reg_A[2]~9\,
	combout => \reg_A[3]~10_combout\);

-- Location: FF_X2_Y10_N25
\reg_A[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_A[3]~10_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_A(3));

-- Location: LCCOMB_X2_Y10_N14
\Add3|auto_generated|result_int[4]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|result_int[4]~8_combout\ = ((\Add3|auto_generated|_~3_combout\ $ (reg_A(3) $ (!\Add3|auto_generated|result_int[3]~7\)))) # (GND)
-- \Add3|auto_generated|result_int[4]~9\ = CARRY((\Add3|auto_generated|_~3_combout\ & ((reg_A(3)) # (!\Add3|auto_generated|result_int[3]~7\))) # (!\Add3|auto_generated|_~3_combout\ & (reg_A(3) & !\Add3|auto_generated|result_int[3]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add3|auto_generated|_~3_combout\,
	datab => reg_A(3),
	datad => VCC,
	cin => \Add3|auto_generated|result_int[3]~7\,
	combout => \Add3|auto_generated|result_int[4]~8_combout\,
	cout => \Add3|auto_generated|result_int[4]~9\);

-- Location: LCCOMB_X2_Y10_N28
\arith_result[3]\ : cycloneive_lcell_comb
-- Equation(s):
-- arith_result(3) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & (arith_result(3))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Add3|auto_generated|result_int[4]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => arith_result(3),
	datac => \Add3|auto_generated|result_int[4]~8_combout\,
	datad => \op_mode[1]~clkctrl_outclk\,
	combout => arith_result(3));

-- Location: LCCOMB_X1_Y10_N24
\reg_B[3]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_B[3]~10_combout\ = \reg_B[2]~9\ $ (reg_B(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => reg_B(3),
	cin => \reg_B[2]~9\,
	combout => \reg_B[3]~10_combout\);

-- Location: FF_X1_Y10_N25
\reg_B[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputclkctrl_outclk\,
	d => \reg_B[3]~10_combout\,
	sclr => \db_reset~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_B(3));

-- Location: LCCOMB_X3_Y10_N12
\Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = (reg_A(3) & ((reg_B(3)) # (op_mode(0)))) # (!reg_A(3) & (reg_B(3) & op_mode(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_A(3),
	datac => reg_B(3),
	datad => op_mode(0),
	combout => \Mux5~0_combout\);

-- Location: LCCOMB_X3_Y10_N26
\logic_result[3]\ : cycloneive_lcell_comb
-- Equation(s):
-- logic_result(3) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Mux5~0_combout\))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & (logic_result(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => logic_result(3),
	datac => \op_mode[1]~clkctrl_outclk\,
	datad => \Mux5~0_combout\,
	combout => logic_result(3));

-- Location: LCCOMB_X1_Y11_N2
\F~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \F~3_combout\ = (op_mode(1) & ((logic_result(3)))) # (!op_mode(1) & (arith_result(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => op_mode(1),
	datac => arith_result(3),
	datad => logic_result(3),
	combout => \F~3_combout\);

-- Location: LCCOMB_X2_Y10_N16
\Add3|auto_generated|result_int[5]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3|auto_generated|result_int[5]~10_combout\ = op_mode(0) $ (\Add3|auto_generated|result_int[4]~9\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => op_mode(0),
	cin => \Add3|auto_generated|result_int[4]~9\,
	combout => \Add3|auto_generated|result_int[5]~10_combout\);

-- Location: LCCOMB_X2_Y10_N2
\arith_result[4]\ : cycloneive_lcell_comb
-- Equation(s):
-- arith_result(4) = (GLOBAL(\op_mode[1]~clkctrl_outclk\) & (arith_result(4))) # (!GLOBAL(\op_mode[1]~clkctrl_outclk\) & ((\Add3|auto_generated|result_int[5]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => arith_result(4),
	datac => \op_mode[1]~clkctrl_outclk\,
	datad => \Add3|auto_generated|result_int[5]~10_combout\,
	combout => arith_result(4));

-- Location: LCCOMB_X1_Y11_N0
\c_out~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \c_out~0_combout\ = (!op_mode(1) & arith_result(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => op_mode(1),
	datad => arith_result(4),
	combout => \c_out~0_combout\);

-- Location: LCCOMB_X1_Y11_N20
\Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (arith_result(3) & (!reg_A(3) & (op_mode(0) $ (!reg_B(3))))) # (!arith_result(3) & (reg_A(3) & (op_mode(0) $ (reg_B(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010010000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => arith_result(3),
	datab => op_mode(0),
	datac => reg_B(3),
	datad => reg_A(3),
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X1_Y11_N22
\Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux0~1_combout\ = (!op_mode(1) & \Mux0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => op_mode(1),
	datad => \Mux0~0_combout\,
	combout => \Mux0~1_combout\);

ww_F(0) <= \F[0]~output_o\;

ww_F(1) <= \F[1]~output_o\;

ww_F(2) <= \F[2]~output_o\;

ww_F(3) <= \F[3]~output_o\;

ww_c_out <= \c_out~output_o\;

ww_over <= \over~output_o\;

ww_S1 <= \S1~output_o\;

ww_S0 <= \S0~output_o\;
END structure;


