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
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "03/18/2026 11:33:04"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	micro IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	sensor : IN std_logic;
	alarma : OUT std_logic;
	exito : OUT std_logic;
	t_base : OUT std_logic_vector(13 DOWNTO 0);
	t_extra : OUT std_logic_vector(13 DOWNTO 0)
	);
END micro;

-- Design Ports Information
-- alarma	=>  Location: PIN_B1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- exito	=>  Location: PIN_B2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[0]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[1]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[2]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[3]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[4]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[5]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[6]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[7]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[8]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[9]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[10]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[11]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[12]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_base[13]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[0]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[1]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[2]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[3]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[5]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[6]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[7]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[8]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[9]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[10]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[11]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[12]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- t_extra[13]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sensor	=>  Location: PIN_H5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF micro IS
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
SIGNAL ww_reset : std_logic;
SIGNAL ww_sensor : std_logic;
SIGNAL ww_alarma : std_logic;
SIGNAL ww_exito : std_logic;
SIGNAL ww_t_base : std_logic_vector(13 DOWNTO 0);
SIGNAL ww_t_extra : std_logic_vector(13 DOWNTO 0);
SIGNAL \reloj_lento|div[25]~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \alarma~output_o\ : std_logic;
SIGNAL \exito~output_o\ : std_logic;
SIGNAL \t_base[0]~output_o\ : std_logic;
SIGNAL \t_base[1]~output_o\ : std_logic;
SIGNAL \t_base[2]~output_o\ : std_logic;
SIGNAL \t_base[3]~output_o\ : std_logic;
SIGNAL \t_base[4]~output_o\ : std_logic;
SIGNAL \t_base[5]~output_o\ : std_logic;
SIGNAL \t_base[6]~output_o\ : std_logic;
SIGNAL \t_base[7]~output_o\ : std_logic;
SIGNAL \t_base[8]~output_o\ : std_logic;
SIGNAL \t_base[9]~output_o\ : std_logic;
SIGNAL \t_base[10]~output_o\ : std_logic;
SIGNAL \t_base[11]~output_o\ : std_logic;
SIGNAL \t_base[12]~output_o\ : std_logic;
SIGNAL \t_base[13]~output_o\ : std_logic;
SIGNAL \t_extra[0]~output_o\ : std_logic;
SIGNAL \t_extra[1]~output_o\ : std_logic;
SIGNAL \t_extra[2]~output_o\ : std_logic;
SIGNAL \t_extra[3]~output_o\ : std_logic;
SIGNAL \t_extra[4]~output_o\ : std_logic;
SIGNAL \t_extra[5]~output_o\ : std_logic;
SIGNAL \t_extra[6]~output_o\ : std_logic;
SIGNAL \t_extra[7]~output_o\ : std_logic;
SIGNAL \t_extra[8]~output_o\ : std_logic;
SIGNAL \t_extra[9]~output_o\ : std_logic;
SIGNAL \t_extra[10]~output_o\ : std_logic;
SIGNAL \t_extra[11]~output_o\ : std_logic;
SIGNAL \t_extra[12]~output_o\ : std_logic;
SIGNAL \t_extra[13]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \reloj_lento|div[0]~75_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \reloj_lento|div[1]~25_combout\ : std_logic;
SIGNAL \reloj_lento|div[1]~26\ : std_logic;
SIGNAL \reloj_lento|div[2]~27_combout\ : std_logic;
SIGNAL \reloj_lento|div[2]~28\ : std_logic;
SIGNAL \reloj_lento|div[3]~29_combout\ : std_logic;
SIGNAL \reloj_lento|div[3]~30\ : std_logic;
SIGNAL \reloj_lento|div[4]~31_combout\ : std_logic;
SIGNAL \reloj_lento|div[4]~32\ : std_logic;
SIGNAL \reloj_lento|div[5]~33_combout\ : std_logic;
SIGNAL \reloj_lento|div[5]~34\ : std_logic;
SIGNAL \reloj_lento|div[6]~35_combout\ : std_logic;
SIGNAL \reloj_lento|div[6]~36\ : std_logic;
SIGNAL \reloj_lento|div[7]~37_combout\ : std_logic;
SIGNAL \reloj_lento|div[7]~38\ : std_logic;
SIGNAL \reloj_lento|div[8]~39_combout\ : std_logic;
SIGNAL \reloj_lento|div[8]~40\ : std_logic;
SIGNAL \reloj_lento|div[9]~41_combout\ : std_logic;
SIGNAL \reloj_lento|div[9]~42\ : std_logic;
SIGNAL \reloj_lento|div[10]~43_combout\ : std_logic;
SIGNAL \reloj_lento|div[10]~44\ : std_logic;
SIGNAL \reloj_lento|div[11]~45_combout\ : std_logic;
SIGNAL \reloj_lento|div[11]~46\ : std_logic;
SIGNAL \reloj_lento|div[12]~47_combout\ : std_logic;
SIGNAL \reloj_lento|div[12]~48\ : std_logic;
SIGNAL \reloj_lento|div[13]~49_combout\ : std_logic;
SIGNAL \reloj_lento|div[13]~50\ : std_logic;
SIGNAL \reloj_lento|div[14]~51_combout\ : std_logic;
SIGNAL \reloj_lento|div[14]~52\ : std_logic;
SIGNAL \reloj_lento|div[15]~53_combout\ : std_logic;
SIGNAL \reloj_lento|div[15]~54\ : std_logic;
SIGNAL \reloj_lento|div[16]~55_combout\ : std_logic;
SIGNAL \reloj_lento|div[16]~56\ : std_logic;
SIGNAL \reloj_lento|div[17]~57_combout\ : std_logic;
SIGNAL \reloj_lento|div[17]~58\ : std_logic;
SIGNAL \reloj_lento|div[18]~59_combout\ : std_logic;
SIGNAL \reloj_lento|div[18]~60\ : std_logic;
SIGNAL \reloj_lento|div[19]~61_combout\ : std_logic;
SIGNAL \reloj_lento|div[19]~62\ : std_logic;
SIGNAL \reloj_lento|div[20]~63_combout\ : std_logic;
SIGNAL \reloj_lento|div[20]~64\ : std_logic;
SIGNAL \reloj_lento|div[21]~65_combout\ : std_logic;
SIGNAL \reloj_lento|div[21]~66\ : std_logic;
SIGNAL \reloj_lento|div[22]~67_combout\ : std_logic;
SIGNAL \reloj_lento|div[22]~68\ : std_logic;
SIGNAL \reloj_lento|div[23]~69_combout\ : std_logic;
SIGNAL \reloj_lento|div[23]~70\ : std_logic;
SIGNAL \reloj_lento|div[24]~71_combout\ : std_logic;
SIGNAL \reloj_lento|div[24]~72\ : std_logic;
SIGNAL \reloj_lento|div[25]~73_combout\ : std_logic;
SIGNAL \reloj_lento|div[25]~clkctrl_outclk\ : std_logic;
SIGNAL \sensor~input_o\ : std_logic;
SIGNAL \b_dec[0]~0_combout\ : std_logic;
SIGNAL \b_dec~1_combout\ : std_logic;
SIGNAL \b_dec~2_combout\ : std_logic;
SIGNAL \Add2~0_combout\ : std_logic;
SIGNAL \b_dec~3_combout\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL \b_unid[0]~0_combout\ : std_logic;
SIGNAL \Add3~0_combout\ : std_logic;
SIGNAL \b_unid~3_combout\ : std_logic;
SIGNAL \b_unid~4_combout\ : std_logic;
SIGNAL \Equal4~0_combout\ : std_logic;
SIGNAL \b_unid[3]~1_combout\ : std_logic;
SIGNAL \b_unid[1]~2_combout\ : std_logic;
SIGNAL \process_0~1_combout\ : std_logic;
SIGNAL \alarma~0_combout\ : std_logic;
SIGNAL \alarma~reg0_q\ : std_logic;
SIGNAL \process_0~3_combout\ : std_logic;
SIGNAL \Mux8~0_combout\ : std_logic;
SIGNAL \process_0~2_combout\ : std_logic;
SIGNAL \exito~0_combout\ : std_logic;
SIGNAL \exito~reg0_q\ : std_logic;
SIGNAL \Mux6~0_combout\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Mux13~0_combout\ : std_logic;
SIGNAL \Mux9~0_combout\ : std_logic;
SIGNAL \Mux11~0_combout\ : std_logic;
SIGNAL \Mux9~1_combout\ : std_logic;
SIGNAL \Mux7~0_combout\ : std_logic;
SIGNAL \e_unid~0_combout\ : std_logic;
SIGNAL \e_unid[3]~1_combout\ : std_logic;
SIGNAL \e_unid~3_combout\ : std_logic;
SIGNAL \Add1~0_combout\ : std_logic;
SIGNAL \e_unid~4_combout\ : std_logic;
SIGNAL \e_unid[3]~2_combout\ : std_logic;
SIGNAL \Add1~1_combout\ : std_logic;
SIGNAL \e_unid~5_combout\ : std_logic;
SIGNAL \Mux20~0_combout\ : std_logic;
SIGNAL \Mux19~0_combout\ : std_logic;
SIGNAL \Mux18~0_combout\ : std_logic;
SIGNAL \Mux17~0_combout\ : std_logic;
SIGNAL \Mux16~0_combout\ : std_logic;
SIGNAL \Mux15~0_combout\ : std_logic;
SIGNAL \Mux14~0_combout\ : std_logic;
SIGNAL \e_dec~0_combout\ : std_logic;
SIGNAL \e_dec[3]~1_combout\ : std_logic;
SIGNAL \e_dec~3_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \e_dec~4_combout\ : std_logic;
SIGNAL \e_dec[3]~2_combout\ : std_logic;
SIGNAL \Add0~1_combout\ : std_logic;
SIGNAL \e_dec~5_combout\ : std_logic;
SIGNAL \Mux27~0_combout\ : std_logic;
SIGNAL \Mux26~0_combout\ : std_logic;
SIGNAL \Mux25~0_combout\ : std_logic;
SIGNAL \Mux24~0_combout\ : std_logic;
SIGNAL \Mux23~0_combout\ : std_logic;
SIGNAL \Mux22~0_combout\ : std_logic;
SIGNAL \Mux21~0_combout\ : std_logic;
SIGNAL e_unid : std_logic_vector(3 DOWNTO 0);
SIGNAL e_dec : std_logic_vector(3 DOWNTO 0);
SIGNAL b_unid : std_logic_vector(3 DOWNTO 0);
SIGNAL b_dec : std_logic_vector(3 DOWNTO 0);
SIGNAL \reloj_lento|div\ : std_logic_vector(25 DOWNTO 0);
SIGNAL \ALT_INV_b_unid[3]~1_combout\ : std_logic;
SIGNAL \ALT_INV_Mux21~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux14~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux7~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux8~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux9~1_combout\ : std_logic;
SIGNAL \ALT_INV_Mux9~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \ALT_INV_reset~input_o\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_sensor <= sensor;
alarma <= ww_alarma;
exito <= ww_exito;
t_base <= ww_t_base;
t_extra <= ww_t_extra;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\reloj_lento|div[25]~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reloj_lento|div\(25));

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\ALT_INV_b_unid[3]~1_combout\ <= NOT \b_unid[3]~1_combout\;
\ALT_INV_Mux21~0_combout\ <= NOT \Mux21~0_combout\;
\ALT_INV_Mux14~0_combout\ <= NOT \Mux14~0_combout\;
\ALT_INV_Mux7~0_combout\ <= NOT \Mux7~0_combout\;
\ALT_INV_Mux8~0_combout\ <= NOT \Mux8~0_combout\;
\ALT_INV_Mux9~1_combout\ <= NOT \Mux9~1_combout\;
\ALT_INV_Mux9~0_combout\ <= NOT \Mux9~0_combout\;
\ALT_INV_Mux0~0_combout\ <= NOT \Mux0~0_combout\;
\ALT_INV_reset~input_o\ <= NOT \reset~input_o\;

-- Location: IOOBUF_X0_Y27_N16
\alarma~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \alarma~reg0_q\,
	devoe => ww_devoe,
	o => \alarma~output_o\);

-- Location: IOOBUF_X0_Y27_N9
\exito~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \exito~reg0_q\,
	devoe => ww_devoe,
	o => \exito~output_o\);

-- Location: IOOBUF_X21_Y29_N23
\t_base[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux6~0_combout\,
	devoe => ww_devoe,
	o => \t_base[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N30
\t_base[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux5~0_combout\,
	devoe => ww_devoe,
	o => \t_base[1]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\t_base[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux4~0_combout\,
	devoe => ww_devoe,
	o => \t_base[2]~output_o\);

-- Location: IOOBUF_X28_Y29_N30
\t_base[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux3~0_combout\,
	devoe => ww_devoe,
	o => \t_base[3]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\t_base[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux2~0_combout\,
	devoe => ww_devoe,
	o => \t_base[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N23
\t_base[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux1~0_combout\,
	devoe => ww_devoe,
	o => \t_base[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\t_base[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \t_base[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N2
\t_base[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux13~0_combout\,
	devoe => ww_devoe,
	o => \t_base[7]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\t_base[8]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux9~0_combout\,
	devoe => ww_devoe,
	o => \t_base[8]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\t_base[9]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux11~0_combout\,
	devoe => ww_devoe,
	o => \t_base[9]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\t_base[10]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux13~0_combout\,
	devoe => ww_devoe,
	o => \t_base[10]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\t_base[11]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux9~1_combout\,
	devoe => ww_devoe,
	o => \t_base[11]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\t_base[12]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux8~0_combout\,
	devoe => ww_devoe,
	o => \t_base[12]~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\t_base[13]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux7~0_combout\,
	devoe => ww_devoe,
	o => \t_base[13]~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\t_extra[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux20~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[0]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\t_extra[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux19~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[1]~output_o\);

-- Location: IOOBUF_X28_Y29_N2
\t_extra[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux18~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[2]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\t_extra[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux17~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N16
\t_extra[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux16~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[4]~output_o\);

-- Location: IOOBUF_X30_Y29_N23
\t_extra[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux15~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[5]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\t_extra[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux14~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N23
\t_extra[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux27~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[7]~output_o\);

-- Location: IOOBUF_X39_Y29_N16
\t_extra[8]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux26~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[8]~output_o\);

-- Location: IOOBUF_X32_Y29_N9
\t_extra[9]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux25~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[9]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\t_extra[10]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux24~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[10]~output_o\);

-- Location: IOOBUF_X37_Y29_N23
\t_extra[11]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux23~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[11]~output_o\);

-- Location: IOOBUF_X37_Y29_N30
\t_extra[12]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux22~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[12]~output_o\);

-- Location: IOOBUF_X39_Y29_N30
\t_extra[13]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux21~0_combout\,
	devoe => ww_devoe,
	o => \t_extra[13]~output_o\);

-- Location: IOIBUF_X41_Y15_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G9
\clk~inputclkctrl\ : cycloneiii_clkctrl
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

-- Location: LCCOMB_X1_Y14_N4
\reloj_lento|div[0]~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[0]~75_combout\ = !\reloj_lento|div\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reloj_lento|div\(0),
	combout => \reloj_lento|div[0]~75_combout\);

-- Location: IOIBUF_X0_Y24_N1
\reset~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: FF_X1_Y14_N5
\reloj_lento|div[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[0]~75_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(0));

-- Location: LCCOMB_X1_Y14_N8
\reloj_lento|div[1]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[1]~25_combout\ = (\reloj_lento|div\(1) & (\reloj_lento|div\(0) $ (VCC))) # (!\reloj_lento|div\(1) & (\reloj_lento|div\(0) & VCC))
-- \reloj_lento|div[1]~26\ = CARRY((\reloj_lento|div\(1) & \reloj_lento|div\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(1),
	datab => \reloj_lento|div\(0),
	datad => VCC,
	combout => \reloj_lento|div[1]~25_combout\,
	cout => \reloj_lento|div[1]~26\);

-- Location: FF_X1_Y14_N9
\reloj_lento|div[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[1]~25_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(1));

-- Location: LCCOMB_X1_Y14_N10
\reloj_lento|div[2]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[2]~27_combout\ = (\reloj_lento|div\(2) & (!\reloj_lento|div[1]~26\)) # (!\reloj_lento|div\(2) & ((\reloj_lento|div[1]~26\) # (GND)))
-- \reloj_lento|div[2]~28\ = CARRY((!\reloj_lento|div[1]~26\) # (!\reloj_lento|div\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(2),
	datad => VCC,
	cin => \reloj_lento|div[1]~26\,
	combout => \reloj_lento|div[2]~27_combout\,
	cout => \reloj_lento|div[2]~28\);

-- Location: FF_X1_Y14_N11
\reloj_lento|div[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[2]~27_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(2));

-- Location: LCCOMB_X1_Y14_N12
\reloj_lento|div[3]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[3]~29_combout\ = (\reloj_lento|div\(3) & (\reloj_lento|div[2]~28\ $ (GND))) # (!\reloj_lento|div\(3) & (!\reloj_lento|div[2]~28\ & VCC))
-- \reloj_lento|div[3]~30\ = CARRY((\reloj_lento|div\(3) & !\reloj_lento|div[2]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(3),
	datad => VCC,
	cin => \reloj_lento|div[2]~28\,
	combout => \reloj_lento|div[3]~29_combout\,
	cout => \reloj_lento|div[3]~30\);

-- Location: FF_X1_Y14_N13
\reloj_lento|div[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[3]~29_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(3));

-- Location: LCCOMB_X1_Y14_N14
\reloj_lento|div[4]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[4]~31_combout\ = (\reloj_lento|div\(4) & (!\reloj_lento|div[3]~30\)) # (!\reloj_lento|div\(4) & ((\reloj_lento|div[3]~30\) # (GND)))
-- \reloj_lento|div[4]~32\ = CARRY((!\reloj_lento|div[3]~30\) # (!\reloj_lento|div\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(4),
	datad => VCC,
	cin => \reloj_lento|div[3]~30\,
	combout => \reloj_lento|div[4]~31_combout\,
	cout => \reloj_lento|div[4]~32\);

-- Location: FF_X1_Y14_N15
\reloj_lento|div[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[4]~31_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(4));

-- Location: LCCOMB_X1_Y14_N16
\reloj_lento|div[5]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[5]~33_combout\ = (\reloj_lento|div\(5) & (\reloj_lento|div[4]~32\ $ (GND))) # (!\reloj_lento|div\(5) & (!\reloj_lento|div[4]~32\ & VCC))
-- \reloj_lento|div[5]~34\ = CARRY((\reloj_lento|div\(5) & !\reloj_lento|div[4]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(5),
	datad => VCC,
	cin => \reloj_lento|div[4]~32\,
	combout => \reloj_lento|div[5]~33_combout\,
	cout => \reloj_lento|div[5]~34\);

-- Location: FF_X1_Y14_N17
\reloj_lento|div[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[5]~33_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(5));

-- Location: LCCOMB_X1_Y14_N18
\reloj_lento|div[6]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[6]~35_combout\ = (\reloj_lento|div\(6) & (!\reloj_lento|div[5]~34\)) # (!\reloj_lento|div\(6) & ((\reloj_lento|div[5]~34\) # (GND)))
-- \reloj_lento|div[6]~36\ = CARRY((!\reloj_lento|div[5]~34\) # (!\reloj_lento|div\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(6),
	datad => VCC,
	cin => \reloj_lento|div[5]~34\,
	combout => \reloj_lento|div[6]~35_combout\,
	cout => \reloj_lento|div[6]~36\);

-- Location: FF_X1_Y14_N19
\reloj_lento|div[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[6]~35_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(6));

-- Location: LCCOMB_X1_Y14_N20
\reloj_lento|div[7]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[7]~37_combout\ = (\reloj_lento|div\(7) & (\reloj_lento|div[6]~36\ $ (GND))) # (!\reloj_lento|div\(7) & (!\reloj_lento|div[6]~36\ & VCC))
-- \reloj_lento|div[7]~38\ = CARRY((\reloj_lento|div\(7) & !\reloj_lento|div[6]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(7),
	datad => VCC,
	cin => \reloj_lento|div[6]~36\,
	combout => \reloj_lento|div[7]~37_combout\,
	cout => \reloj_lento|div[7]~38\);

-- Location: FF_X1_Y14_N21
\reloj_lento|div[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[7]~37_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(7));

-- Location: LCCOMB_X1_Y14_N22
\reloj_lento|div[8]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[8]~39_combout\ = (\reloj_lento|div\(8) & (!\reloj_lento|div[7]~38\)) # (!\reloj_lento|div\(8) & ((\reloj_lento|div[7]~38\) # (GND)))
-- \reloj_lento|div[8]~40\ = CARRY((!\reloj_lento|div[7]~38\) # (!\reloj_lento|div\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(8),
	datad => VCC,
	cin => \reloj_lento|div[7]~38\,
	combout => \reloj_lento|div[8]~39_combout\,
	cout => \reloj_lento|div[8]~40\);

-- Location: FF_X1_Y14_N23
\reloj_lento|div[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[8]~39_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(8));

-- Location: LCCOMB_X1_Y14_N24
\reloj_lento|div[9]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[9]~41_combout\ = (\reloj_lento|div\(9) & (\reloj_lento|div[8]~40\ $ (GND))) # (!\reloj_lento|div\(9) & (!\reloj_lento|div[8]~40\ & VCC))
-- \reloj_lento|div[9]~42\ = CARRY((\reloj_lento|div\(9) & !\reloj_lento|div[8]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(9),
	datad => VCC,
	cin => \reloj_lento|div[8]~40\,
	combout => \reloj_lento|div[9]~41_combout\,
	cout => \reloj_lento|div[9]~42\);

-- Location: FF_X1_Y14_N25
\reloj_lento|div[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[9]~41_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(9));

-- Location: LCCOMB_X1_Y14_N26
\reloj_lento|div[10]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[10]~43_combout\ = (\reloj_lento|div\(10) & (!\reloj_lento|div[9]~42\)) # (!\reloj_lento|div\(10) & ((\reloj_lento|div[9]~42\) # (GND)))
-- \reloj_lento|div[10]~44\ = CARRY((!\reloj_lento|div[9]~42\) # (!\reloj_lento|div\(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(10),
	datad => VCC,
	cin => \reloj_lento|div[9]~42\,
	combout => \reloj_lento|div[10]~43_combout\,
	cout => \reloj_lento|div[10]~44\);

-- Location: FF_X1_Y14_N27
\reloj_lento|div[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[10]~43_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(10));

-- Location: LCCOMB_X1_Y14_N28
\reloj_lento|div[11]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[11]~45_combout\ = (\reloj_lento|div\(11) & (\reloj_lento|div[10]~44\ $ (GND))) # (!\reloj_lento|div\(11) & (!\reloj_lento|div[10]~44\ & VCC))
-- \reloj_lento|div[11]~46\ = CARRY((\reloj_lento|div\(11) & !\reloj_lento|div[10]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(11),
	datad => VCC,
	cin => \reloj_lento|div[10]~44\,
	combout => \reloj_lento|div[11]~45_combout\,
	cout => \reloj_lento|div[11]~46\);

-- Location: FF_X1_Y14_N29
\reloj_lento|div[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[11]~45_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(11));

-- Location: LCCOMB_X1_Y14_N30
\reloj_lento|div[12]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[12]~47_combout\ = (\reloj_lento|div\(12) & (!\reloj_lento|div[11]~46\)) # (!\reloj_lento|div\(12) & ((\reloj_lento|div[11]~46\) # (GND)))
-- \reloj_lento|div[12]~48\ = CARRY((!\reloj_lento|div[11]~46\) # (!\reloj_lento|div\(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(12),
	datad => VCC,
	cin => \reloj_lento|div[11]~46\,
	combout => \reloj_lento|div[12]~47_combout\,
	cout => \reloj_lento|div[12]~48\);

-- Location: FF_X1_Y14_N31
\reloj_lento|div[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[12]~47_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(12));

-- Location: LCCOMB_X1_Y13_N0
\reloj_lento|div[13]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[13]~49_combout\ = (\reloj_lento|div\(13) & (\reloj_lento|div[12]~48\ $ (GND))) # (!\reloj_lento|div\(13) & (!\reloj_lento|div[12]~48\ & VCC))
-- \reloj_lento|div[13]~50\ = CARRY((\reloj_lento|div\(13) & !\reloj_lento|div[12]~48\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(13),
	datad => VCC,
	cin => \reloj_lento|div[12]~48\,
	combout => \reloj_lento|div[13]~49_combout\,
	cout => \reloj_lento|div[13]~50\);

-- Location: FF_X1_Y13_N1
\reloj_lento|div[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[13]~49_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(13));

-- Location: LCCOMB_X1_Y13_N2
\reloj_lento|div[14]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[14]~51_combout\ = (\reloj_lento|div\(14) & (!\reloj_lento|div[13]~50\)) # (!\reloj_lento|div\(14) & ((\reloj_lento|div[13]~50\) # (GND)))
-- \reloj_lento|div[14]~52\ = CARRY((!\reloj_lento|div[13]~50\) # (!\reloj_lento|div\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(14),
	datad => VCC,
	cin => \reloj_lento|div[13]~50\,
	combout => \reloj_lento|div[14]~51_combout\,
	cout => \reloj_lento|div[14]~52\);

-- Location: FF_X1_Y13_N3
\reloj_lento|div[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[14]~51_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(14));

-- Location: LCCOMB_X1_Y13_N4
\reloj_lento|div[15]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[15]~53_combout\ = (\reloj_lento|div\(15) & (\reloj_lento|div[14]~52\ $ (GND))) # (!\reloj_lento|div\(15) & (!\reloj_lento|div[14]~52\ & VCC))
-- \reloj_lento|div[15]~54\ = CARRY((\reloj_lento|div\(15) & !\reloj_lento|div[14]~52\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(15),
	datad => VCC,
	cin => \reloj_lento|div[14]~52\,
	combout => \reloj_lento|div[15]~53_combout\,
	cout => \reloj_lento|div[15]~54\);

-- Location: FF_X1_Y13_N5
\reloj_lento|div[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[15]~53_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(15));

-- Location: LCCOMB_X1_Y13_N6
\reloj_lento|div[16]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[16]~55_combout\ = (\reloj_lento|div\(16) & (!\reloj_lento|div[15]~54\)) # (!\reloj_lento|div\(16) & ((\reloj_lento|div[15]~54\) # (GND)))
-- \reloj_lento|div[16]~56\ = CARRY((!\reloj_lento|div[15]~54\) # (!\reloj_lento|div\(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(16),
	datad => VCC,
	cin => \reloj_lento|div[15]~54\,
	combout => \reloj_lento|div[16]~55_combout\,
	cout => \reloj_lento|div[16]~56\);

-- Location: FF_X1_Y13_N7
\reloj_lento|div[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[16]~55_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(16));

-- Location: LCCOMB_X1_Y13_N8
\reloj_lento|div[17]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[17]~57_combout\ = (\reloj_lento|div\(17) & (\reloj_lento|div[16]~56\ $ (GND))) # (!\reloj_lento|div\(17) & (!\reloj_lento|div[16]~56\ & VCC))
-- \reloj_lento|div[17]~58\ = CARRY((\reloj_lento|div\(17) & !\reloj_lento|div[16]~56\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(17),
	datad => VCC,
	cin => \reloj_lento|div[16]~56\,
	combout => \reloj_lento|div[17]~57_combout\,
	cout => \reloj_lento|div[17]~58\);

-- Location: FF_X1_Y13_N9
\reloj_lento|div[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[17]~57_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(17));

-- Location: LCCOMB_X1_Y13_N10
\reloj_lento|div[18]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[18]~59_combout\ = (\reloj_lento|div\(18) & (!\reloj_lento|div[17]~58\)) # (!\reloj_lento|div\(18) & ((\reloj_lento|div[17]~58\) # (GND)))
-- \reloj_lento|div[18]~60\ = CARRY((!\reloj_lento|div[17]~58\) # (!\reloj_lento|div\(18)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(18),
	datad => VCC,
	cin => \reloj_lento|div[17]~58\,
	combout => \reloj_lento|div[18]~59_combout\,
	cout => \reloj_lento|div[18]~60\);

-- Location: FF_X1_Y13_N11
\reloj_lento|div[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[18]~59_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(18));

-- Location: LCCOMB_X1_Y13_N12
\reloj_lento|div[19]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[19]~61_combout\ = (\reloj_lento|div\(19) & (\reloj_lento|div[18]~60\ $ (GND))) # (!\reloj_lento|div\(19) & (!\reloj_lento|div[18]~60\ & VCC))
-- \reloj_lento|div[19]~62\ = CARRY((\reloj_lento|div\(19) & !\reloj_lento|div[18]~60\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(19),
	datad => VCC,
	cin => \reloj_lento|div[18]~60\,
	combout => \reloj_lento|div[19]~61_combout\,
	cout => \reloj_lento|div[19]~62\);

-- Location: FF_X1_Y13_N13
\reloj_lento|div[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[19]~61_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(19));

-- Location: LCCOMB_X1_Y13_N14
\reloj_lento|div[20]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[20]~63_combout\ = (\reloj_lento|div\(20) & (!\reloj_lento|div[19]~62\)) # (!\reloj_lento|div\(20) & ((\reloj_lento|div[19]~62\) # (GND)))
-- \reloj_lento|div[20]~64\ = CARRY((!\reloj_lento|div[19]~62\) # (!\reloj_lento|div\(20)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(20),
	datad => VCC,
	cin => \reloj_lento|div[19]~62\,
	combout => \reloj_lento|div[20]~63_combout\,
	cout => \reloj_lento|div[20]~64\);

-- Location: FF_X1_Y13_N15
\reloj_lento|div[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[20]~63_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(20));

-- Location: LCCOMB_X1_Y13_N16
\reloj_lento|div[21]~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[21]~65_combout\ = (\reloj_lento|div\(21) & (\reloj_lento|div[20]~64\ $ (GND))) # (!\reloj_lento|div\(21) & (!\reloj_lento|div[20]~64\ & VCC))
-- \reloj_lento|div[21]~66\ = CARRY((\reloj_lento|div\(21) & !\reloj_lento|div[20]~64\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(21),
	datad => VCC,
	cin => \reloj_lento|div[20]~64\,
	combout => \reloj_lento|div[21]~65_combout\,
	cout => \reloj_lento|div[21]~66\);

-- Location: FF_X1_Y13_N17
\reloj_lento|div[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[21]~65_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(21));

-- Location: LCCOMB_X1_Y13_N18
\reloj_lento|div[22]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[22]~67_combout\ = (\reloj_lento|div\(22) & (!\reloj_lento|div[21]~66\)) # (!\reloj_lento|div\(22) & ((\reloj_lento|div[21]~66\) # (GND)))
-- \reloj_lento|div[22]~68\ = CARRY((!\reloj_lento|div[21]~66\) # (!\reloj_lento|div\(22)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(22),
	datad => VCC,
	cin => \reloj_lento|div[21]~66\,
	combout => \reloj_lento|div[22]~67_combout\,
	cout => \reloj_lento|div[22]~68\);

-- Location: FF_X1_Y13_N19
\reloj_lento|div[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[22]~67_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(22));

-- Location: LCCOMB_X1_Y13_N20
\reloj_lento|div[23]~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[23]~69_combout\ = (\reloj_lento|div\(23) & (\reloj_lento|div[22]~68\ $ (GND))) # (!\reloj_lento|div\(23) & (!\reloj_lento|div[22]~68\ & VCC))
-- \reloj_lento|div[23]~70\ = CARRY((\reloj_lento|div\(23) & !\reloj_lento|div[22]~68\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(23),
	datad => VCC,
	cin => \reloj_lento|div[22]~68\,
	combout => \reloj_lento|div[23]~69_combout\,
	cout => \reloj_lento|div[23]~70\);

-- Location: FF_X1_Y13_N21
\reloj_lento|div[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[23]~69_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(23));

-- Location: LCCOMB_X1_Y13_N22
\reloj_lento|div[24]~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[24]~71_combout\ = (\reloj_lento|div\(24) & (!\reloj_lento|div[23]~70\)) # (!\reloj_lento|div\(24) & ((\reloj_lento|div[23]~70\) # (GND)))
-- \reloj_lento|div[24]~72\ = CARRY((!\reloj_lento|div[23]~70\) # (!\reloj_lento|div\(24)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(24),
	datad => VCC,
	cin => \reloj_lento|div[23]~70\,
	combout => \reloj_lento|div[24]~71_combout\,
	cout => \reloj_lento|div[24]~72\);

-- Location: FF_X1_Y13_N23
\reloj_lento|div[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[24]~71_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(24));

-- Location: LCCOMB_X1_Y13_N24
\reloj_lento|div[25]~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[25]~73_combout\ = \reloj_lento|div\(25) $ (!\reloj_lento|div[24]~72\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reloj_lento|div\(25),
	cin => \reloj_lento|div[24]~72\,
	combout => \reloj_lento|div[25]~73_combout\);

-- Location: FF_X1_Y13_N25
\reloj_lento|div[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[25]~73_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(25));

-- Location: CLKCTRL_G1
\reloj_lento|div[25]~clkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \reloj_lento|div[25]~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \reloj_lento|div[25]~clkctrl_outclk\);

-- Location: IOIBUF_X0_Y27_N1
\sensor~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sensor,
	o => \sensor~input_o\);

-- Location: LCCOMB_X28_Y28_N18
\b_dec[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_dec[0]~0_combout\ = (\sensor~input_o\ & (b_dec(0) $ (!\Equal4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datac => b_dec(0),
	datad => \Equal4~0_combout\,
	combout => \b_dec[0]~0_combout\);

-- Location: FF_X28_Y28_N19
\b_dec[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_dec[0]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_dec(0));

-- Location: LCCOMB_X29_Y28_N0
\b_dec~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_dec~1_combout\ = (\sensor~input_o\ & (b_dec(1) $ (b_dec(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datac => b_dec(1),
	datad => b_dec(0),
	combout => \b_dec~1_combout\);

-- Location: FF_X29_Y28_N1
\b_dec[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_dec~1_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \ALT_INV_b_unid[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_dec(1));

-- Location: LCCOMB_X29_Y28_N26
\b_dec~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_dec~2_combout\ = (\sensor~input_o\ & (b_dec(2) $ (((b_dec(1) & b_dec(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(1),
	datab => b_dec(0),
	datac => b_dec(2),
	datad => \sensor~input_o\,
	combout => \b_dec~2_combout\);

-- Location: FF_X29_Y28_N27
\b_dec[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_dec~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \ALT_INV_b_unid[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_dec(2));

-- Location: LCCOMB_X29_Y28_N18
\Add2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add2~0_combout\ = b_dec(3) $ (((b_dec(1) & (b_dec(2) & b_dec(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(1),
	datab => b_dec(3),
	datac => b_dec(2),
	datad => b_dec(0),
	combout => \Add2~0_combout\);

-- Location: LCCOMB_X29_Y28_N8
\b_dec~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_dec~3_combout\ = (\sensor~input_o\ & \Add2~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \sensor~input_o\,
	datad => \Add2~0_combout\,
	combout => \b_dec~3_combout\);

-- Location: FF_X29_Y28_N9
\b_dec[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_dec~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \ALT_INV_b_unid[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_dec(3));

-- Location: LCCOMB_X29_Y28_N24
\process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = (b_dec(2)) # (((b_dec(3)) # (!b_unid(2))) # (!b_dec(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(2),
	datab => b_dec(1),
	datac => b_dec(3),
	datad => b_unid(2),
	combout => \process_0~0_combout\);

-- Location: LCCOMB_X28_Y28_N0
\b_unid[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_unid[0]~0_combout\ = (\sensor~input_o\ & (((!\process_0~1_combout\ & !\process_0~0_combout\)) # (!b_unid(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datab => \process_0~1_combout\,
	datac => b_unid(0),
	datad => \process_0~0_combout\,
	combout => \b_unid[0]~0_combout\);

-- Location: FF_X28_Y28_N1
\b_unid[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_unid[0]~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_unid(0));

-- Location: LCCOMB_X28_Y28_N22
\Add3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add3~0_combout\ = (b_unid(0) & b_unid(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => b_unid(0),
	datad => b_unid(1),
	combout => \Add3~0_combout\);

-- Location: LCCOMB_X28_Y28_N28
\b_unid~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_unid~3_combout\ = (\Equal4~0_combout\ & (\sensor~input_o\ & (b_unid(2) $ (\Add3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal4~0_combout\,
	datab => \sensor~input_o\,
	datac => b_unid(2),
	datad => \Add3~0_combout\,
	combout => \b_unid~3_combout\);

-- Location: FF_X28_Y28_N29
\b_unid[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_unid~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_unid(2));

-- Location: LCCOMB_X28_Y28_N14
\b_unid~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_unid~4_combout\ = (\b_unid[3]~1_combout\ & (b_unid(3) $ (((b_unid(2) & \Add3~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_unid[3]~1_combout\,
	datab => b_unid(2),
	datac => b_unid(3),
	datad => \Add3~0_combout\,
	combout => \b_unid~4_combout\);

-- Location: FF_X28_Y28_N15
\b_unid[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_unid~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_unid(3));

-- Location: LCCOMB_X28_Y28_N6
\Equal4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Equal4~0_combout\ = (b_unid(1)) # ((b_unid(2)) # ((!b_unid(3)) # (!b_unid(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(1),
	datab => b_unid(2),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \Equal4~0_combout\);

-- Location: LCCOMB_X28_Y28_N12
\b_unid[3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_unid[3]~1_combout\ = (\sensor~input_o\ & \Equal4~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \sensor~input_o\,
	datad => \Equal4~0_combout\,
	combout => \b_unid[3]~1_combout\);

-- Location: LCCOMB_X28_Y28_N26
\b_unid[1]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \b_unid[1]~2_combout\ = (\b_unid[3]~1_combout\ & (!\alarma~0_combout\ & (b_unid(0) $ (b_unid(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_unid[3]~1_combout\,
	datab => b_unid(0),
	datac => b_unid(1),
	datad => \alarma~0_combout\,
	combout => \b_unid[1]~2_combout\);

-- Location: FF_X28_Y28_N27
\b_unid[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \b_unid[1]~2_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => b_unid(1));

-- Location: LCCOMB_X28_Y28_N16
\process_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~1_combout\ = (b_unid(1)) # (((b_unid(3)) # (!b_dec(0))) # (!b_unid(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(1),
	datab => b_unid(0),
	datac => b_unid(3),
	datad => b_dec(0),
	combout => \process_0~1_combout\);

-- Location: LCCOMB_X28_Y28_N20
\alarma~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \alarma~0_combout\ = (!\process_0~1_combout\ & (\sensor~input_o\ & !\process_0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \process_0~1_combout\,
	datac => \sensor~input_o\,
	datad => \process_0~0_combout\,
	combout => \alarma~0_combout\);

-- Location: FF_X28_Y28_N21
\alarma~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \alarma~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \alarma~reg0_q\);

-- Location: LCCOMB_X28_Y28_N24
\process_0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~3_combout\ = (b_unid(1)) # ((b_unid(2)) # ((b_unid(0)) # (b_unid(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(1),
	datab => b_unid(2),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \process_0~3_combout\);

-- Location: LCCOMB_X28_Y28_N30
\Mux8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux8~0_combout\ = (!b_dec(0) & (!b_dec(3) & (!b_dec(1) & !b_dec(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(0),
	datab => b_dec(3),
	datac => b_dec(1),
	datad => b_dec(2),
	combout => \Mux8~0_combout\);

-- Location: LCCOMB_X28_Y28_N2
\process_0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~2_combout\ = (\process_0~1_combout\) # (\process_0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \process_0~1_combout\,
	datad => \process_0~0_combout\,
	combout => \process_0~2_combout\);

-- Location: LCCOMB_X28_Y28_N10
\exito~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \exito~0_combout\ = (!\sensor~input_o\ & (\process_0~2_combout\ & ((\process_0~3_combout\) # (!\Mux8~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datab => \process_0~3_combout\,
	datac => \Mux8~0_combout\,
	datad => \process_0~2_combout\,
	combout => \exito~0_combout\);

-- Location: FF_X28_Y28_N11
\exito~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \exito~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \exito~reg0_q\);

-- Location: LCCOMB_X26_Y28_N0
\Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux6~0_combout\ = (b_unid(1) & (((b_unid(3))))) # (!b_unid(1) & (b_unid(2) $ (((b_unid(0) & !b_unid(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(2),
	datab => b_unid(1),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \Mux6~0_combout\);

-- Location: LCCOMB_X26_Y28_N30
\Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = (b_unid(2) & ((b_unid(3)) # (b_unid(1) $ (b_unid(0))))) # (!b_unid(2) & (b_unid(1) & ((b_unid(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(2),
	datab => b_unid(1),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \Mux5~0_combout\);

-- Location: LCCOMB_X26_Y28_N12
\Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = (b_unid(2) & (((b_unid(3))))) # (!b_unid(2) & (b_unid(1) & ((b_unid(3)) # (!b_unid(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(2),
	datab => b_unid(1),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \Mux4~0_combout\);

-- Location: LCCOMB_X28_Y28_N4
\Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = (b_unid(1) & ((b_unid(3)) # ((b_unid(0) & b_unid(2))))) # (!b_unid(1) & (b_unid(2) $ (((b_unid(0) & !b_unid(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(1),
	datab => b_unid(0),
	datac => b_unid(3),
	datad => b_unid(2),
	combout => \Mux3~0_combout\);

-- Location: LCCOMB_X26_Y28_N2
\Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (b_unid(0)) # ((b_unid(1) & ((b_unid(3)))) # (!b_unid(1) & (b_unid(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(2),
	datab => b_unid(1),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X26_Y28_N8
\Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (b_unid(2) & ((b_unid(3)) # ((b_unid(1) & b_unid(0))))) # (!b_unid(2) & ((b_unid(1)) # ((b_unid(0) & !b_unid(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(2),
	datab => b_unid(1),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X26_Y28_N6
\Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (b_unid(2) & (!b_unid(3) & ((!b_unid(0)) # (!b_unid(1))))) # (!b_unid(2) & (b_unid(1) $ (((b_unid(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_unid(2),
	datab => b_unid(1),
	datac => b_unid(0),
	datad => b_unid(3),
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X29_Y28_N14
\Mux13~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux13~0_combout\ = (b_dec(3)) # ((b_dec(2)) # ((!b_dec(1) & b_dec(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(3),
	datab => b_dec(1),
	datac => b_dec(2),
	datad => b_dec(0),
	combout => \Mux13~0_combout\);

-- Location: LCCOMB_X29_Y28_N20
\Mux9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux9~0_combout\ = (!b_dec(3) & !b_dec(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => b_dec(3),
	datac => b_dec(2),
	combout => \Mux9~0_combout\);

-- Location: LCCOMB_X28_Y28_N8
\Mux11~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux11~0_combout\ = (b_dec(3)) # ((b_dec(2)) # ((!b_dec(0) & b_dec(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(0),
	datab => b_dec(3),
	datac => b_dec(1),
	datad => b_dec(2),
	combout => \Mux11~0_combout\);

-- Location: LCCOMB_X29_Y28_N22
\Mux9~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux9~1_combout\ = (!b_dec(2) & (!b_dec(3) & !b_dec(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(2),
	datac => b_dec(3),
	datad => b_dec(0),
	combout => \Mux9~1_combout\);

-- Location: LCCOMB_X29_Y28_N16
\Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux7~0_combout\ = (b_dec(1) & (!b_dec(2) & !b_dec(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => b_dec(1),
	datab => b_dec(2),
	datad => b_dec(3),
	combout => \Mux7~0_combout\);

-- Location: LCCOMB_X30_Y28_N10
\e_unid~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_unid~0_combout\ = (\sensor~input_o\ & !e_unid(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datad => e_unid(0),
	combout => \e_unid~0_combout\);

-- Location: LCCOMB_X29_Y28_N12
\e_unid[3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_unid[3]~1_combout\ = ((!\process_0~1_combout\ & !\process_0~0_combout\)) # (!\sensor~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datac => \process_0~1_combout\,
	datad => \process_0~0_combout\,
	combout => \e_unid[3]~1_combout\);

-- Location: FF_X29_Y28_N17
\e_unid[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	asdata => \e_unid~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	sload => VCC,
	ena => \e_unid[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_unid(0));

-- Location: LCCOMB_X29_Y28_N2
\e_unid~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_unid~3_combout\ = (!\e_unid[3]~2_combout\ & (\sensor~input_o\ & (e_unid(1) $ (e_unid(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \e_unid[3]~2_combout\,
	datab => \sensor~input_o\,
	datac => e_unid(1),
	datad => e_unid(0),
	combout => \e_unid~3_combout\);

-- Location: FF_X29_Y28_N3
\e_unid[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \e_unid~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \e_unid[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_unid(1));

-- Location: LCCOMB_X30_Y28_N16
\Add1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add1~0_combout\ = e_unid(2) $ (((e_unid(0) & e_unid(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Add1~0_combout\);

-- Location: LCCOMB_X29_Y28_N4
\e_unid~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_unid~4_combout\ = (!\e_unid[3]~2_combout\ & (\sensor~input_o\ & \Add1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \e_unid[3]~2_combout\,
	datac => \sensor~input_o\,
	datad => \Add1~0_combout\,
	combout => \e_unid~4_combout\);

-- Location: FF_X29_Y28_N5
\e_unid[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \e_unid~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \e_unid[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_unid(2));

-- Location: LCCOMB_X29_Y28_N10
\e_unid[3]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_unid[3]~2_combout\ = (!e_unid(1) & (!e_unid(2) & (e_unid(3) & e_unid(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(1),
	datab => e_unid(2),
	datac => e_unid(3),
	datad => e_unid(0),
	combout => \e_unid[3]~2_combout\);

-- Location: LCCOMB_X29_Y28_N28
\Add1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add1~1_combout\ = e_unid(3) $ (((e_unid(1) & (e_unid(0) & e_unid(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(1),
	datab => e_unid(0),
	datac => e_unid(2),
	datad => e_unid(3),
	combout => \Add1~1_combout\);

-- Location: LCCOMB_X29_Y28_N30
\e_unid~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_unid~5_combout\ = (!\e_unid[3]~2_combout\ & (\sensor~input_o\ & \Add1~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \e_unid[3]~2_combout\,
	datac => \sensor~input_o\,
	datad => \Add1~1_combout\,
	combout => \e_unid~5_combout\);

-- Location: FF_X29_Y28_N31
\e_unid[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \e_unid~5_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \e_unid[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_unid(3));

-- Location: LCCOMB_X30_Y28_N8
\Mux20~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux20~0_combout\ = (e_unid(1) & (((e_unid(3))))) # (!e_unid(1) & (e_unid(2) $ (((e_unid(0) & !e_unid(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datab => e_unid(3),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Mux20~0_combout\);

-- Location: LCCOMB_X30_Y28_N22
\Mux19~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux19~0_combout\ = (e_unid(3) & (((e_unid(2)) # (e_unid(1))))) # (!e_unid(3) & (e_unid(2) & (e_unid(0) $ (e_unid(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datab => e_unid(3),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Mux19~0_combout\);

-- Location: LCCOMB_X30_Y28_N0
\Mux18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux18~0_combout\ = (e_unid(2) & (((e_unid(3))))) # (!e_unid(2) & (e_unid(1) & ((e_unid(3)) # (!e_unid(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datab => e_unid(3),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Mux18~0_combout\);

-- Location: LCCOMB_X30_Y28_N14
\Mux17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux17~0_combout\ = (e_unid(1) & ((e_unid(3)) # ((e_unid(0) & e_unid(2))))) # (!e_unid(1) & (e_unid(2) $ (((e_unid(0) & !e_unid(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datab => e_unid(3),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Mux17~0_combout\);

-- Location: LCCOMB_X30_Y28_N4
\Mux16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux16~0_combout\ = (e_unid(0)) # ((e_unid(1) & (e_unid(3))) # (!e_unid(1) & ((e_unid(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datab => e_unid(3),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Mux16~0_combout\);

-- Location: LCCOMB_X30_Y28_N2
\Mux15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux15~0_combout\ = (e_unid(0) & ((e_unid(1)) # (e_unid(3) $ (!e_unid(2))))) # (!e_unid(0) & ((e_unid(2) & (e_unid(3))) # (!e_unid(2) & ((e_unid(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datab => e_unid(3),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Mux15~0_combout\);

-- Location: LCCOMB_X30_Y28_N12
\Mux14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux14~0_combout\ = (e_unid(2) & (!e_unid(3) & ((!e_unid(1)) # (!e_unid(0))))) # (!e_unid(2) & ((e_unid(3) $ (e_unid(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_unid(0),
	datab => e_unid(3),
	datac => e_unid(2),
	datad => e_unid(1),
	combout => \Mux14~0_combout\);

-- Location: LCCOMB_X30_Y28_N26
\e_dec~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_dec~0_combout\ = (\sensor~input_o\ & !e_dec(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datac => e_dec(0),
	combout => \e_dec~0_combout\);

-- Location: LCCOMB_X29_Y28_N6
\e_dec[3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_dec[3]~1_combout\ = ((!\process_0~0_combout\ & (!\process_0~1_combout\ & \e_unid[3]~2_combout\))) # (!\sensor~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor~input_o\,
	datab => \process_0~0_combout\,
	datac => \process_0~1_combout\,
	datad => \e_unid[3]~2_combout\,
	combout => \e_dec[3]~1_combout\);

-- Location: FF_X30_Y28_N27
\e_dec[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \e_dec~0_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \e_dec[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_dec(0));

-- Location: LCCOMB_X30_Y28_N24
\e_dec~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_dec~3_combout\ = (\e_dec[3]~2_combout\ & (\sensor~input_o\ & (e_dec(0) $ (e_dec(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \e_dec[3]~2_combout\,
	datab => e_dec(0),
	datac => e_dec(1),
	datad => \sensor~input_o\,
	combout => \e_dec~3_combout\);

-- Location: FF_X30_Y28_N25
\e_dec[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \e_dec~3_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \e_dec[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_dec(1));

-- Location: LCCOMB_X30_Y28_N20
\Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = e_dec(2) $ (((e_dec(0) & e_dec(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(2),
	datac => e_dec(0),
	datad => e_dec(1),
	combout => \Add0~0_combout\);

-- Location: LCCOMB_X30_Y28_N6
\e_dec~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_dec~4_combout\ = (\e_dec[3]~2_combout\ & (\sensor~input_o\ & \Add0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \e_dec[3]~2_combout\,
	datac => \sensor~input_o\,
	datad => \Add0~0_combout\,
	combout => \e_dec~4_combout\);

-- Location: FF_X30_Y28_N7
\e_dec[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \e_dec~4_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \e_dec[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_dec(2));

-- Location: LCCOMB_X30_Y28_N30
\e_dec[3]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_dec[3]~2_combout\ = (e_dec(2)) # (((e_dec(1)) # (!e_dec(0))) # (!e_dec(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(2),
	datab => e_dec(3),
	datac => e_dec(0),
	datad => e_dec(1),
	combout => \e_dec[3]~2_combout\);

-- Location: LCCOMB_X30_Y28_N18
\Add0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~1_combout\ = e_dec(3) $ (((e_dec(2) & (e_dec(0) & e_dec(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(2),
	datab => e_dec(3),
	datac => e_dec(0),
	datad => e_dec(1),
	combout => \Add0~1_combout\);

-- Location: LCCOMB_X30_Y28_N28
\e_dec~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \e_dec~5_combout\ = (\e_dec[3]~2_combout\ & (\sensor~input_o\ & \Add0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \e_dec[3]~2_combout\,
	datac => \sensor~input_o\,
	datad => \Add0~1_combout\,
	combout => \e_dec~5_combout\);

-- Location: FF_X30_Y28_N29
\e_dec[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \e_dec~5_combout\,
	clrn => \ALT_INV_reset~input_o\,
	ena => \e_dec[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => e_dec(3));

-- Location: LCCOMB_X31_Y28_N0
\Mux27~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux27~0_combout\ = (e_dec(1) & (((e_dec(3))))) # (!e_dec(1) & (e_dec(2) $ (((e_dec(0) & !e_dec(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(0),
	datab => e_dec(3),
	datac => e_dec(2),
	datad => e_dec(1),
	combout => \Mux27~0_combout\);

-- Location: LCCOMB_X31_Y28_N6
\Mux26~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux26~0_combout\ = (e_dec(3) & (((e_dec(2)) # (e_dec(1))))) # (!e_dec(3) & (e_dec(2) & (e_dec(0) $ (e_dec(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(0),
	datab => e_dec(3),
	datac => e_dec(2),
	datad => e_dec(1),
	combout => \Mux26~0_combout\);

-- Location: LCCOMB_X31_Y28_N12
\Mux25~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux25~0_combout\ = (e_dec(2) & (((e_dec(3))))) # (!e_dec(2) & (e_dec(1) & ((e_dec(3)) # (!e_dec(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(0),
	datab => e_dec(3),
	datac => e_dec(2),
	datad => e_dec(1),
	combout => \Mux25~0_combout\);

-- Location: LCCOMB_X31_Y28_N26
\Mux24~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux24~0_combout\ = (e_dec(1) & ((e_dec(3)) # ((e_dec(0) & e_dec(2))))) # (!e_dec(1) & (e_dec(2) $ (((e_dec(0) & !e_dec(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(0),
	datab => e_dec(3),
	datac => e_dec(2),
	datad => e_dec(1),
	combout => \Mux24~0_combout\);

-- Location: LCCOMB_X31_Y28_N20
\Mux23~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux23~0_combout\ = (e_dec(0)) # ((e_dec(1) & (e_dec(3))) # (!e_dec(1) & ((e_dec(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(0),
	datab => e_dec(3),
	datac => e_dec(2),
	datad => e_dec(1),
	combout => \Mux23~0_combout\);

-- Location: LCCOMB_X31_Y28_N10
\Mux22~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux22~0_combout\ = (e_dec(0) & ((e_dec(1)) # (e_dec(3) $ (!e_dec(2))))) # (!e_dec(0) & ((e_dec(2) & (e_dec(3))) # (!e_dec(2) & ((e_dec(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(0),
	datab => e_dec(3),
	datac => e_dec(2),
	datad => e_dec(1),
	combout => \Mux22~0_combout\);

-- Location: LCCOMB_X31_Y28_N4
\Mux21~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux21~0_combout\ = (e_dec(2) & (!e_dec(3) & ((!e_dec(1)) # (!e_dec(0))))) # (!e_dec(2) & ((e_dec(3) $ (e_dec(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => e_dec(0),
	datab => e_dec(3),
	datac => e_dec(2),
	datad => e_dec(1),
	combout => \Mux21~0_combout\);

ww_alarma <= \alarma~output_o\;

ww_exito <= \exito~output_o\;

ww_t_base(0) <= \t_base[0]~output_o\;

ww_t_base(1) <= \t_base[1]~output_o\;

ww_t_base(2) <= \t_base[2]~output_o\;

ww_t_base(3) <= \t_base[3]~output_o\;

ww_t_base(4) <= \t_base[4]~output_o\;

ww_t_base(5) <= \t_base[5]~output_o\;

ww_t_base(6) <= \t_base[6]~output_o\;

ww_t_base(7) <= \t_base[7]~output_o\;

ww_t_base(8) <= \t_base[8]~output_o\;

ww_t_base(9) <= \t_base[9]~output_o\;

ww_t_base(10) <= \t_base[10]~output_o\;

ww_t_base(11) <= \t_base[11]~output_o\;

ww_t_base(12) <= \t_base[12]~output_o\;

ww_t_base(13) <= \t_base[13]~output_o\;

ww_t_extra(0) <= \t_extra[0]~output_o\;

ww_t_extra(1) <= \t_extra[1]~output_o\;

ww_t_extra(2) <= \t_extra[2]~output_o\;

ww_t_extra(3) <= \t_extra[3]~output_o\;

ww_t_extra(4) <= \t_extra[4]~output_o\;

ww_t_extra(5) <= \t_extra[5]~output_o\;

ww_t_extra(6) <= \t_extra[6]~output_o\;

ww_t_extra(7) <= \t_extra[7]~output_o\;

ww_t_extra(8) <= \t_extra[8]~output_o\;

ww_t_extra(9) <= \t_extra[9]~output_o\;

ww_t_extra(10) <= \t_extra[10]~output_o\;

ww_t_extra(11) <= \t_extra[11]~output_o\;

ww_t_extra(12) <= \t_extra[12]~output_o\;

ww_t_extra(13) <= \t_extra[13]~output_o\;
END structure;


