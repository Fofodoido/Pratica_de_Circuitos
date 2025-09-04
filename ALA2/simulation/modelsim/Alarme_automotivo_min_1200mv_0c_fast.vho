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

-- DATE "06/11/2025 09:16:51"

-- 
-- Device: Altera EP4CE6F17C8 Package FBGA256
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	Alarme_automotivo IS
    PORT (
	F : IN std_logic;
	I : IN std_logic;
	P : IN std_logic;
	A : OUT std_logic
	);
END Alarme_automotivo;

-- Design Ports Information
-- A	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- F	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- P	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- I	=>  Location: PIN_M16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Alarme_automotivo IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_F : std_logic;
SIGNAL ww_I : std_logic;
SIGNAL ww_P : std_logic;
SIGNAL ww_A : std_logic;
SIGNAL \A~output_o\ : std_logic;
SIGNAL \P~input_o\ : std_logic;
SIGNAL \F~input_o\ : std_logic;
SIGNAL \I~input_o\ : std_logic;
SIGNAL \A~0_combout\ : std_logic;

BEGIN

ww_F <= F;
ww_I <= I;
ww_P <= P;
A <= ww_A;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

-- Location: IOOBUF_X23_Y24_N2
\A~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \A~0_combout\,
	devoe => ww_devoe,
	o => \A~output_o\);

-- Location: IOIBUF_X34_Y12_N8
\P~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_P,
	o => \P~input_o\);

-- Location: IOIBUF_X34_Y12_N15
\F~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_F,
	o => \F~input_o\);

-- Location: IOIBUF_X34_Y12_N22
\I~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_I,
	o => \I~input_o\);

-- Location: LCCOMB_X33_Y12_N8
\A~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \A~0_combout\ = (\I~input_o\ & ((\F~input_o\))) # (!\I~input_o\ & (\P~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \P~input_o\,
	datab => \F~input_o\,
	datad => \I~input_o\,
	combout => \A~0_combout\);

ww_A <= \A~output_o\;
END structure;


