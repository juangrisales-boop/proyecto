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

-- DATE "03/18/2026 11:38:18"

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

ENTITY 	uvo IS
    PORT (
	clk : IN std_logic;
	btn : IN std_logic;
	min : BUFFER std_logic_vector(6 DOWNTO 0);
	dec : BUFFER std_logic_vector(6 DOWNTO 0);
	uni : BUFFER std_logic_vector(6 DOWNTO 0);
	dp : BUFFER std_logic
	);
END uvo;

-- Design Ports Information
-- min[0]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- min[1]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- min[2]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- min[3]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- min[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- min[5]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- min[6]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dec[0]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dec[1]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dec[2]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dec[3]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dec[4]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dec[5]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dec[6]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- uni[0]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- uni[1]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- uni[2]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- uni[3]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- uni[4]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- uni[5]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- uni[6]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dp	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- btn	=>  Location: PIN_H2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF uvo IS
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
SIGNAL ww_btn : std_logic;
SIGNAL ww_min : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_dec : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_uni : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_dp : std_logic;
SIGNAL \reloj_lento|div[25]~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \min[0]~output_o\ : std_logic;
SIGNAL \min[1]~output_o\ : std_logic;
SIGNAL \min[2]~output_o\ : std_logic;
SIGNAL \min[3]~output_o\ : std_logic;
SIGNAL \min[4]~output_o\ : std_logic;
SIGNAL \min[5]~output_o\ : std_logic;
SIGNAL \min[6]~output_o\ : std_logic;
SIGNAL \dec[0]~output_o\ : std_logic;
SIGNAL \dec[1]~output_o\ : std_logic;
SIGNAL \dec[2]~output_o\ : std_logic;
SIGNAL \dec[3]~output_o\ : std_logic;
SIGNAL \dec[4]~output_o\ : std_logic;
SIGNAL \dec[5]~output_o\ : std_logic;
SIGNAL \dec[6]~output_o\ : std_logic;
SIGNAL \uni[0]~output_o\ : std_logic;
SIGNAL \uni[1]~output_o\ : std_logic;
SIGNAL \uni[2]~output_o\ : std_logic;
SIGNAL \uni[3]~output_o\ : std_logic;
SIGNAL \uni[4]~output_o\ : std_logic;
SIGNAL \uni[5]~output_o\ : std_logic;
SIGNAL \uni[6]~output_o\ : std_logic;
SIGNAL \dp~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \reloj_lento|div[0]~75_combout\ : std_logic;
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
SIGNAL \m_uni[0]~5_combout\ : std_logic;
SIGNAL \cuenta_2s[0]~27_combout\ : std_logic;
SIGNAL \btn~input_o\ : std_logic;
SIGNAL \cuenta_2s[0]~28\ : std_logic;
SIGNAL \cuenta_2s[1]~29_combout\ : std_logic;
SIGNAL \cuenta_2s[1]~30\ : std_logic;
SIGNAL \cuenta_2s[2]~31_combout\ : std_logic;
SIGNAL \cuenta_2s[2]~32\ : std_logic;
SIGNAL \cuenta_2s[3]~33_combout\ : std_logic;
SIGNAL \cuenta_2s[3]~34\ : std_logic;
SIGNAL \cuenta_2s[4]~35_combout\ : std_logic;
SIGNAL \cuenta_2s[4]~36\ : std_logic;
SIGNAL \cuenta_2s[5]~37_combout\ : std_logic;
SIGNAL \cuenta_2s[5]~38\ : std_logic;
SIGNAL \cuenta_2s[6]~39_combout\ : std_logic;
SIGNAL \cuenta_2s[6]~40\ : std_logic;
SIGNAL \cuenta_2s[7]~41_combout\ : std_logic;
SIGNAL \cuenta_2s[7]~42\ : std_logic;
SIGNAL \cuenta_2s[8]~43_combout\ : std_logic;
SIGNAL \cuenta_2s[8]~44\ : std_logic;
SIGNAL \cuenta_2s[9]~45_combout\ : std_logic;
SIGNAL \cuenta_2s[9]~46\ : std_logic;
SIGNAL \cuenta_2s[10]~47_combout\ : std_logic;
SIGNAL \cuenta_2s[10]~48\ : std_logic;
SIGNAL \cuenta_2s[11]~49_combout\ : std_logic;
SIGNAL \cuenta_2s[11]~50\ : std_logic;
SIGNAL \cuenta_2s[12]~51_combout\ : std_logic;
SIGNAL \cuenta_2s[12]~52\ : std_logic;
SIGNAL \cuenta_2s[13]~53_combout\ : std_logic;
SIGNAL \cuenta_2s[13]~54\ : std_logic;
SIGNAL \cuenta_2s[14]~55_combout\ : std_logic;
SIGNAL \cuenta_2s[14]~56\ : std_logic;
SIGNAL \cuenta_2s[15]~57_combout\ : std_logic;
SIGNAL \cuenta_2s[15]~58\ : std_logic;
SIGNAL \cuenta_2s[16]~59_combout\ : std_logic;
SIGNAL \cuenta_2s[16]~60\ : std_logic;
SIGNAL \cuenta_2s[17]~61_combout\ : std_logic;
SIGNAL \cuenta_2s[17]~62\ : std_logic;
SIGNAL \cuenta_2s[18]~63_combout\ : std_logic;
SIGNAL \cuenta_2s[18]~64\ : std_logic;
SIGNAL \cuenta_2s[19]~65_combout\ : std_logic;
SIGNAL \cuenta_2s[19]~66\ : std_logic;
SIGNAL \cuenta_2s[20]~67_combout\ : std_logic;
SIGNAL \cuenta_2s[20]~68\ : std_logic;
SIGNAL \cuenta_2s[21]~69_combout\ : std_logic;
SIGNAL \cuenta_2s[21]~70\ : std_logic;
SIGNAL \cuenta_2s[22]~71_combout\ : std_logic;
SIGNAL \cuenta_2s[22]~72\ : std_logic;
SIGNAL \cuenta_2s[23]~73_combout\ : std_logic;
SIGNAL \cuenta_2s[23]~74\ : std_logic;
SIGNAL \cuenta_2s[24]~75_combout\ : std_logic;
SIGNAL \cuenta_2s[24]~76\ : std_logic;
SIGNAL \cuenta_2s[25]~77_combout\ : std_logic;
SIGNAL \cuenta_2s[25]~78\ : std_logic;
SIGNAL \cuenta_2s[26]~79_combout\ : std_logic;
SIGNAL \LessThan0~2_combout\ : std_logic;
SIGNAL \LessThan0~3_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \LessThan0~1_combout\ : std_logic;
SIGNAL \LessThan0~4_combout\ : std_logic;
SIGNAL \LessThan0~5_combout\ : std_logic;
SIGNAL \running~0_combout\ : std_logic;
SIGNAL \reset_interno~0_combout\ : std_logic;
SIGNAL \reset_interno~q\ : std_logic;
SIGNAL \s_dec[0]~4_combout\ : std_logic;
SIGNAL \btn_ant~0_combout\ : std_logic;
SIGNAL \btn_ant~q\ : std_logic;
SIGNAL \running~1_combout\ : std_logic;
SIGNAL \running~2_combout\ : std_logic;
SIGNAL \running~q\ : std_logic;
SIGNAL \s_uni[0]~3_combout\ : std_logic;
SIGNAL \s_uni[2]~1_combout\ : std_logic;
SIGNAL \s_uni~2_combout\ : std_logic;
SIGNAL \s_uni~0_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \m_uni[3]~4_combout\ : std_logic;
SIGNAL \s_dec~1_combout\ : std_logic;
SIGNAL \s_dec[3]~2_combout\ : std_logic;
SIGNAL \s_dec[3]~3_combout\ : std_logic;
SIGNAL \s_dec~0_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \m_uni[3]~0_combout\ : std_logic;
SIGNAL \m_uni[2]~2_combout\ : std_logic;
SIGNAL \m_uni~1_combout\ : std_logic;
SIGNAL \m_uni~3_combout\ : std_logic;
SIGNAL \Mux6~0_combout\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Mux13~0_combout\ : std_logic;
SIGNAL \Mux12~0_combout\ : std_logic;
SIGNAL \Mux11~0_combout\ : std_logic;
SIGNAL \Mux9~0_combout\ : std_logic;
SIGNAL \Mux8~0_combout\ : std_logic;
SIGNAL \Mux7~0_combout\ : std_logic;
SIGNAL \Mux20~0_combout\ : std_logic;
SIGNAL \Mux19~0_combout\ : std_logic;
SIGNAL \Mux18~0_combout\ : std_logic;
SIGNAL \Mux17~0_combout\ : std_logic;
SIGNAL \Mux16~0_combout\ : std_logic;
SIGNAL \Mux15~0_combout\ : std_logic;
SIGNAL \Mux14~0_combout\ : std_logic;
SIGNAL s_uni : std_logic_vector(3 DOWNTO 0);
SIGNAL s_dec : std_logic_vector(3 DOWNTO 0);
SIGNAL m_uni : std_logic_vector(3 DOWNTO 0);
SIGNAL cuenta_2s : std_logic_vector(26 DOWNTO 0);
SIGNAL \reloj_lento|div\ : std_logic_vector(25 DOWNTO 0);
SIGNAL \ALT_INV_reset_interno~0_combout\ : std_logic;
SIGNAL \ALT_INV_reset_interno~q\ : std_logic;
SIGNAL \ALT_INV_Mux14~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux9~0_combout\ : std_logic;
SIGNAL \ALT_INV_Mux0~0_combout\ : std_logic;

BEGIN

ww_clk <= clk;
ww_btn <= btn;
min <= ww_min;
dec <= ww_dec;
uni <= ww_uni;
dp <= ww_dp;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\reloj_lento|div[25]~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reloj_lento|div\(25));

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\ALT_INV_reset_interno~0_combout\ <= NOT \reset_interno~0_combout\;
\ALT_INV_reset_interno~q\ <= NOT \reset_interno~q\;
\ALT_INV_Mux14~0_combout\ <= NOT \Mux14~0_combout\;
\ALT_INV_Mux9~0_combout\ <= NOT \Mux9~0_combout\;
\ALT_INV_Mux0~0_combout\ <= NOT \Mux0~0_combout\;

-- Location: IOOBUF_X32_Y29_N30
\min[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux6~0_combout\,
	devoe => ww_devoe,
	o => \min[0]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\min[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux5~0_combout\,
	devoe => ww_devoe,
	o => \min[1]~output_o\);

-- Location: IOOBUF_X28_Y29_N2
\min[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux4~0_combout\,
	devoe => ww_devoe,
	o => \min[2]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\min[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux3~0_combout\,
	devoe => ww_devoe,
	o => \min[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N16
\min[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux2~0_combout\,
	devoe => ww_devoe,
	o => \min[4]~output_o\);

-- Location: IOOBUF_X30_Y29_N23
\min[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux1~0_combout\,
	devoe => ww_devoe,
	o => \min[5]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\min[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \min[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N2
\dec[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux13~0_combout\,
	devoe => ww_devoe,
	o => \dec[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\dec[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux12~0_combout\,
	devoe => ww_devoe,
	o => \dec[1]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\dec[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux11~0_combout\,
	devoe => ww_devoe,
	o => \dec[2]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\dec[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux13~0_combout\,
	devoe => ww_devoe,
	o => \dec[3]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\dec[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux9~0_combout\,
	devoe => ww_devoe,
	o => \dec[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\dec[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux8~0_combout\,
	devoe => ww_devoe,
	o => \dec[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\dec[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux7~0_combout\,
	devoe => ww_devoe,
	o => \dec[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N23
\uni[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux20~0_combout\,
	devoe => ww_devoe,
	o => \uni[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N30
\uni[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux19~0_combout\,
	devoe => ww_devoe,
	o => \uni[1]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\uni[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux18~0_combout\,
	devoe => ww_devoe,
	o => \uni[2]~output_o\);

-- Location: IOOBUF_X28_Y29_N30
\uni[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux17~0_combout\,
	devoe => ww_devoe,
	o => \uni[3]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\uni[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux16~0_combout\,
	devoe => ww_devoe,
	o => \uni[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N23
\uni[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux15~0_combout\,
	devoe => ww_devoe,
	o => \uni[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\uni[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Mux14~0_combout\,
	devoe => ww_devoe,
	o => \uni[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N16
\dp~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dp~output_o\);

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

-- Location: LCCOMB_X40_Y16_N4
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

-- Location: FF_X40_Y16_N5
\reloj_lento|div[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[0]~75_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(0));

-- Location: LCCOMB_X40_Y16_N8
\reloj_lento|div[1]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reloj_lento|div[1]~25_combout\ = (\reloj_lento|div\(0) & (\reloj_lento|div\(1) $ (VCC))) # (!\reloj_lento|div\(0) & (\reloj_lento|div\(1) & VCC))
-- \reloj_lento|div[1]~26\ = CARRY((\reloj_lento|div\(0) & \reloj_lento|div\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reloj_lento|div\(0),
	datab => \reloj_lento|div\(1),
	datad => VCC,
	combout => \reloj_lento|div[1]~25_combout\,
	cout => \reloj_lento|div[1]~26\);

-- Location: FF_X40_Y16_N9
\reloj_lento|div[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[1]~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(1));

-- Location: LCCOMB_X40_Y16_N10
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

-- Location: FF_X40_Y16_N11
\reloj_lento|div[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[2]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(2));

-- Location: LCCOMB_X40_Y16_N12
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

-- Location: FF_X40_Y16_N13
\reloj_lento|div[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[3]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(3));

-- Location: LCCOMB_X40_Y16_N14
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

-- Location: FF_X40_Y16_N15
\reloj_lento|div[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[4]~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(4));

-- Location: LCCOMB_X40_Y16_N16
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

-- Location: FF_X40_Y16_N17
\reloj_lento|div[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[5]~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(5));

-- Location: LCCOMB_X40_Y16_N18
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

-- Location: FF_X40_Y16_N19
\reloj_lento|div[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[6]~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(6));

-- Location: LCCOMB_X40_Y16_N20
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

-- Location: FF_X40_Y16_N21
\reloj_lento|div[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[7]~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(7));

-- Location: LCCOMB_X40_Y16_N22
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

-- Location: FF_X40_Y16_N23
\reloj_lento|div[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[8]~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(8));

-- Location: LCCOMB_X40_Y16_N24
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

-- Location: FF_X40_Y16_N25
\reloj_lento|div[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[9]~41_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(9));

-- Location: LCCOMB_X40_Y16_N26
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

-- Location: FF_X40_Y16_N27
\reloj_lento|div[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[10]~43_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(10));

-- Location: LCCOMB_X40_Y16_N28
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

-- Location: FF_X40_Y16_N29
\reloj_lento|div[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[11]~45_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(11));

-- Location: LCCOMB_X40_Y16_N30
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

-- Location: FF_X40_Y16_N31
\reloj_lento|div[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[12]~47_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(12));

-- Location: LCCOMB_X40_Y15_N0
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

-- Location: FF_X40_Y15_N1
\reloj_lento|div[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[13]~49_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(13));

-- Location: LCCOMB_X40_Y15_N2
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

-- Location: FF_X40_Y15_N3
\reloj_lento|div[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[14]~51_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(14));

-- Location: LCCOMB_X40_Y15_N4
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

-- Location: FF_X40_Y15_N5
\reloj_lento|div[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[15]~53_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(15));

-- Location: LCCOMB_X40_Y15_N6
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

-- Location: FF_X40_Y15_N7
\reloj_lento|div[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[16]~55_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(16));

-- Location: LCCOMB_X40_Y15_N8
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

-- Location: FF_X40_Y15_N9
\reloj_lento|div[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[17]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(17));

-- Location: LCCOMB_X40_Y15_N10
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

-- Location: FF_X40_Y15_N11
\reloj_lento|div[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[18]~59_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(18));

-- Location: LCCOMB_X40_Y15_N12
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

-- Location: FF_X40_Y15_N13
\reloj_lento|div[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[19]~61_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(19));

-- Location: LCCOMB_X40_Y15_N14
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

-- Location: FF_X40_Y15_N15
\reloj_lento|div[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[20]~63_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(20));

-- Location: LCCOMB_X40_Y15_N16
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

-- Location: FF_X40_Y15_N17
\reloj_lento|div[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[21]~65_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(21));

-- Location: LCCOMB_X40_Y15_N18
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

-- Location: FF_X40_Y15_N19
\reloj_lento|div[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[22]~67_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(22));

-- Location: LCCOMB_X40_Y15_N20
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

-- Location: FF_X40_Y15_N21
\reloj_lento|div[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[23]~69_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(23));

-- Location: LCCOMB_X40_Y15_N22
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

-- Location: FF_X40_Y15_N23
\reloj_lento|div[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[24]~71_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(24));

-- Location: LCCOMB_X40_Y15_N24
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

-- Location: FF_X40_Y15_N25
\reloj_lento|div[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reloj_lento|div[25]~73_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reloj_lento|div\(25));

-- Location: CLKCTRL_G5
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

-- Location: LCCOMB_X27_Y28_N24
\m_uni[0]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \m_uni[0]~5_combout\ = !m_uni(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => m_uni(0),
	combout => \m_uni[0]~5_combout\);

-- Location: LCCOMB_X22_Y28_N6
\cuenta_2s[0]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[0]~27_combout\ = cuenta_2s(0) $ (VCC)
-- \cuenta_2s[0]~28\ = CARRY(cuenta_2s(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(0),
	datad => VCC,
	combout => \cuenta_2s[0]~27_combout\,
	cout => \cuenta_2s[0]~28\);

-- Location: IOIBUF_X0_Y21_N8
\btn~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_btn,
	o => \btn~input_o\);

-- Location: FF_X22_Y28_N7
\cuenta_2s[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[0]~27_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(0));

-- Location: LCCOMB_X22_Y28_N8
\cuenta_2s[1]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[1]~29_combout\ = (cuenta_2s(1) & (!\cuenta_2s[0]~28\)) # (!cuenta_2s(1) & ((\cuenta_2s[0]~28\) # (GND)))
-- \cuenta_2s[1]~30\ = CARRY((!\cuenta_2s[0]~28\) # (!cuenta_2s(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(1),
	datad => VCC,
	cin => \cuenta_2s[0]~28\,
	combout => \cuenta_2s[1]~29_combout\,
	cout => \cuenta_2s[1]~30\);

-- Location: FF_X22_Y28_N9
\cuenta_2s[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[1]~29_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(1));

-- Location: LCCOMB_X22_Y28_N10
\cuenta_2s[2]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[2]~31_combout\ = (cuenta_2s(2) & (\cuenta_2s[1]~30\ $ (GND))) # (!cuenta_2s(2) & (!\cuenta_2s[1]~30\ & VCC))
-- \cuenta_2s[2]~32\ = CARRY((cuenta_2s(2) & !\cuenta_2s[1]~30\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(2),
	datad => VCC,
	cin => \cuenta_2s[1]~30\,
	combout => \cuenta_2s[2]~31_combout\,
	cout => \cuenta_2s[2]~32\);

-- Location: FF_X22_Y28_N11
\cuenta_2s[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[2]~31_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(2));

-- Location: LCCOMB_X22_Y28_N12
\cuenta_2s[3]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[3]~33_combout\ = (cuenta_2s(3) & (!\cuenta_2s[2]~32\)) # (!cuenta_2s(3) & ((\cuenta_2s[2]~32\) # (GND)))
-- \cuenta_2s[3]~34\ = CARRY((!\cuenta_2s[2]~32\) # (!cuenta_2s(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(3),
	datad => VCC,
	cin => \cuenta_2s[2]~32\,
	combout => \cuenta_2s[3]~33_combout\,
	cout => \cuenta_2s[3]~34\);

-- Location: FF_X22_Y28_N13
\cuenta_2s[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[3]~33_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(3));

-- Location: LCCOMB_X22_Y28_N14
\cuenta_2s[4]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[4]~35_combout\ = (cuenta_2s(4) & (\cuenta_2s[3]~34\ $ (GND))) # (!cuenta_2s(4) & (!\cuenta_2s[3]~34\ & VCC))
-- \cuenta_2s[4]~36\ = CARRY((cuenta_2s(4) & !\cuenta_2s[3]~34\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(4),
	datad => VCC,
	cin => \cuenta_2s[3]~34\,
	combout => \cuenta_2s[4]~35_combout\,
	cout => \cuenta_2s[4]~36\);

-- Location: FF_X22_Y28_N15
\cuenta_2s[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[4]~35_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(4));

-- Location: LCCOMB_X22_Y28_N16
\cuenta_2s[5]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[5]~37_combout\ = (cuenta_2s(5) & (!\cuenta_2s[4]~36\)) # (!cuenta_2s(5) & ((\cuenta_2s[4]~36\) # (GND)))
-- \cuenta_2s[5]~38\ = CARRY((!\cuenta_2s[4]~36\) # (!cuenta_2s(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(5),
	datad => VCC,
	cin => \cuenta_2s[4]~36\,
	combout => \cuenta_2s[5]~37_combout\,
	cout => \cuenta_2s[5]~38\);

-- Location: FF_X22_Y28_N17
\cuenta_2s[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[5]~37_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(5));

-- Location: LCCOMB_X22_Y28_N18
\cuenta_2s[6]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[6]~39_combout\ = (cuenta_2s(6) & (\cuenta_2s[5]~38\ $ (GND))) # (!cuenta_2s(6) & (!\cuenta_2s[5]~38\ & VCC))
-- \cuenta_2s[6]~40\ = CARRY((cuenta_2s(6) & !\cuenta_2s[5]~38\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(6),
	datad => VCC,
	cin => \cuenta_2s[5]~38\,
	combout => \cuenta_2s[6]~39_combout\,
	cout => \cuenta_2s[6]~40\);

-- Location: FF_X22_Y28_N19
\cuenta_2s[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[6]~39_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(6));

-- Location: LCCOMB_X22_Y28_N20
\cuenta_2s[7]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[7]~41_combout\ = (cuenta_2s(7) & (!\cuenta_2s[6]~40\)) # (!cuenta_2s(7) & ((\cuenta_2s[6]~40\) # (GND)))
-- \cuenta_2s[7]~42\ = CARRY((!\cuenta_2s[6]~40\) # (!cuenta_2s(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(7),
	datad => VCC,
	cin => \cuenta_2s[6]~40\,
	combout => \cuenta_2s[7]~41_combout\,
	cout => \cuenta_2s[7]~42\);

-- Location: FF_X22_Y28_N21
\cuenta_2s[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[7]~41_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(7));

-- Location: LCCOMB_X22_Y28_N22
\cuenta_2s[8]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[8]~43_combout\ = (cuenta_2s(8) & (\cuenta_2s[7]~42\ $ (GND))) # (!cuenta_2s(8) & (!\cuenta_2s[7]~42\ & VCC))
-- \cuenta_2s[8]~44\ = CARRY((cuenta_2s(8) & !\cuenta_2s[7]~42\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(8),
	datad => VCC,
	cin => \cuenta_2s[7]~42\,
	combout => \cuenta_2s[8]~43_combout\,
	cout => \cuenta_2s[8]~44\);

-- Location: FF_X22_Y28_N23
\cuenta_2s[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[8]~43_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(8));

-- Location: LCCOMB_X22_Y28_N24
\cuenta_2s[9]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[9]~45_combout\ = (cuenta_2s(9) & (!\cuenta_2s[8]~44\)) # (!cuenta_2s(9) & ((\cuenta_2s[8]~44\) # (GND)))
-- \cuenta_2s[9]~46\ = CARRY((!\cuenta_2s[8]~44\) # (!cuenta_2s(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(9),
	datad => VCC,
	cin => \cuenta_2s[8]~44\,
	combout => \cuenta_2s[9]~45_combout\,
	cout => \cuenta_2s[9]~46\);

-- Location: FF_X22_Y28_N25
\cuenta_2s[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[9]~45_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(9));

-- Location: LCCOMB_X22_Y28_N26
\cuenta_2s[10]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[10]~47_combout\ = (cuenta_2s(10) & (\cuenta_2s[9]~46\ $ (GND))) # (!cuenta_2s(10) & (!\cuenta_2s[9]~46\ & VCC))
-- \cuenta_2s[10]~48\ = CARRY((cuenta_2s(10) & !\cuenta_2s[9]~46\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(10),
	datad => VCC,
	cin => \cuenta_2s[9]~46\,
	combout => \cuenta_2s[10]~47_combout\,
	cout => \cuenta_2s[10]~48\);

-- Location: FF_X22_Y28_N27
\cuenta_2s[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[10]~47_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(10));

-- Location: LCCOMB_X22_Y28_N28
\cuenta_2s[11]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[11]~49_combout\ = (cuenta_2s(11) & (!\cuenta_2s[10]~48\)) # (!cuenta_2s(11) & ((\cuenta_2s[10]~48\) # (GND)))
-- \cuenta_2s[11]~50\ = CARRY((!\cuenta_2s[10]~48\) # (!cuenta_2s(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(11),
	datad => VCC,
	cin => \cuenta_2s[10]~48\,
	combout => \cuenta_2s[11]~49_combout\,
	cout => \cuenta_2s[11]~50\);

-- Location: FF_X22_Y28_N29
\cuenta_2s[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[11]~49_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(11));

-- Location: LCCOMB_X22_Y28_N30
\cuenta_2s[12]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[12]~51_combout\ = (cuenta_2s(12) & (\cuenta_2s[11]~50\ $ (GND))) # (!cuenta_2s(12) & (!\cuenta_2s[11]~50\ & VCC))
-- \cuenta_2s[12]~52\ = CARRY((cuenta_2s(12) & !\cuenta_2s[11]~50\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(12),
	datad => VCC,
	cin => \cuenta_2s[11]~50\,
	combout => \cuenta_2s[12]~51_combout\,
	cout => \cuenta_2s[12]~52\);

-- Location: FF_X22_Y28_N31
\cuenta_2s[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[12]~51_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(12));

-- Location: LCCOMB_X22_Y27_N0
\cuenta_2s[13]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[13]~53_combout\ = (cuenta_2s(13) & (!\cuenta_2s[12]~52\)) # (!cuenta_2s(13) & ((\cuenta_2s[12]~52\) # (GND)))
-- \cuenta_2s[13]~54\ = CARRY((!\cuenta_2s[12]~52\) # (!cuenta_2s(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(13),
	datad => VCC,
	cin => \cuenta_2s[12]~52\,
	combout => \cuenta_2s[13]~53_combout\,
	cout => \cuenta_2s[13]~54\);

-- Location: FF_X22_Y27_N1
\cuenta_2s[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[13]~53_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(13));

-- Location: LCCOMB_X22_Y27_N2
\cuenta_2s[14]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[14]~55_combout\ = (cuenta_2s(14) & (\cuenta_2s[13]~54\ $ (GND))) # (!cuenta_2s(14) & (!\cuenta_2s[13]~54\ & VCC))
-- \cuenta_2s[14]~56\ = CARRY((cuenta_2s(14) & !\cuenta_2s[13]~54\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(14),
	datad => VCC,
	cin => \cuenta_2s[13]~54\,
	combout => \cuenta_2s[14]~55_combout\,
	cout => \cuenta_2s[14]~56\);

-- Location: FF_X22_Y27_N3
\cuenta_2s[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[14]~55_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(14));

-- Location: LCCOMB_X22_Y27_N4
\cuenta_2s[15]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[15]~57_combout\ = (cuenta_2s(15) & (!\cuenta_2s[14]~56\)) # (!cuenta_2s(15) & ((\cuenta_2s[14]~56\) # (GND)))
-- \cuenta_2s[15]~58\ = CARRY((!\cuenta_2s[14]~56\) # (!cuenta_2s(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(15),
	datad => VCC,
	cin => \cuenta_2s[14]~56\,
	combout => \cuenta_2s[15]~57_combout\,
	cout => \cuenta_2s[15]~58\);

-- Location: FF_X22_Y27_N5
\cuenta_2s[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[15]~57_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(15));

-- Location: LCCOMB_X22_Y27_N6
\cuenta_2s[16]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[16]~59_combout\ = (cuenta_2s(16) & (\cuenta_2s[15]~58\ $ (GND))) # (!cuenta_2s(16) & (!\cuenta_2s[15]~58\ & VCC))
-- \cuenta_2s[16]~60\ = CARRY((cuenta_2s(16) & !\cuenta_2s[15]~58\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(16),
	datad => VCC,
	cin => \cuenta_2s[15]~58\,
	combout => \cuenta_2s[16]~59_combout\,
	cout => \cuenta_2s[16]~60\);

-- Location: FF_X22_Y27_N7
\cuenta_2s[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[16]~59_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(16));

-- Location: LCCOMB_X22_Y27_N8
\cuenta_2s[17]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[17]~61_combout\ = (cuenta_2s(17) & (!\cuenta_2s[16]~60\)) # (!cuenta_2s(17) & ((\cuenta_2s[16]~60\) # (GND)))
-- \cuenta_2s[17]~62\ = CARRY((!\cuenta_2s[16]~60\) # (!cuenta_2s(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(17),
	datad => VCC,
	cin => \cuenta_2s[16]~60\,
	combout => \cuenta_2s[17]~61_combout\,
	cout => \cuenta_2s[17]~62\);

-- Location: FF_X22_Y27_N9
\cuenta_2s[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[17]~61_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(17));

-- Location: LCCOMB_X22_Y27_N10
\cuenta_2s[18]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[18]~63_combout\ = (cuenta_2s(18) & (\cuenta_2s[17]~62\ $ (GND))) # (!cuenta_2s(18) & (!\cuenta_2s[17]~62\ & VCC))
-- \cuenta_2s[18]~64\ = CARRY((cuenta_2s(18) & !\cuenta_2s[17]~62\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(18),
	datad => VCC,
	cin => \cuenta_2s[17]~62\,
	combout => \cuenta_2s[18]~63_combout\,
	cout => \cuenta_2s[18]~64\);

-- Location: FF_X22_Y27_N11
\cuenta_2s[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[18]~63_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(18));

-- Location: LCCOMB_X22_Y27_N12
\cuenta_2s[19]~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[19]~65_combout\ = (cuenta_2s(19) & (!\cuenta_2s[18]~64\)) # (!cuenta_2s(19) & ((\cuenta_2s[18]~64\) # (GND)))
-- \cuenta_2s[19]~66\ = CARRY((!\cuenta_2s[18]~64\) # (!cuenta_2s(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(19),
	datad => VCC,
	cin => \cuenta_2s[18]~64\,
	combout => \cuenta_2s[19]~65_combout\,
	cout => \cuenta_2s[19]~66\);

-- Location: FF_X22_Y27_N13
\cuenta_2s[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[19]~65_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(19));

-- Location: LCCOMB_X22_Y27_N14
\cuenta_2s[20]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[20]~67_combout\ = (cuenta_2s(20) & (\cuenta_2s[19]~66\ $ (GND))) # (!cuenta_2s(20) & (!\cuenta_2s[19]~66\ & VCC))
-- \cuenta_2s[20]~68\ = CARRY((cuenta_2s(20) & !\cuenta_2s[19]~66\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(20),
	datad => VCC,
	cin => \cuenta_2s[19]~66\,
	combout => \cuenta_2s[20]~67_combout\,
	cout => \cuenta_2s[20]~68\);

-- Location: FF_X22_Y27_N15
\cuenta_2s[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[20]~67_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(20));

-- Location: LCCOMB_X22_Y27_N16
\cuenta_2s[21]~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[21]~69_combout\ = (cuenta_2s(21) & (!\cuenta_2s[20]~68\)) # (!cuenta_2s(21) & ((\cuenta_2s[20]~68\) # (GND)))
-- \cuenta_2s[21]~70\ = CARRY((!\cuenta_2s[20]~68\) # (!cuenta_2s(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(21),
	datad => VCC,
	cin => \cuenta_2s[20]~68\,
	combout => \cuenta_2s[21]~69_combout\,
	cout => \cuenta_2s[21]~70\);

-- Location: FF_X22_Y27_N17
\cuenta_2s[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[21]~69_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(21));

-- Location: LCCOMB_X22_Y27_N18
\cuenta_2s[22]~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[22]~71_combout\ = (cuenta_2s(22) & (\cuenta_2s[21]~70\ $ (GND))) # (!cuenta_2s(22) & (!\cuenta_2s[21]~70\ & VCC))
-- \cuenta_2s[22]~72\ = CARRY((cuenta_2s(22) & !\cuenta_2s[21]~70\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(22),
	datad => VCC,
	cin => \cuenta_2s[21]~70\,
	combout => \cuenta_2s[22]~71_combout\,
	cout => \cuenta_2s[22]~72\);

-- Location: FF_X22_Y27_N19
\cuenta_2s[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[22]~71_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(22));

-- Location: LCCOMB_X22_Y27_N20
\cuenta_2s[23]~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[23]~73_combout\ = (cuenta_2s(23) & (!\cuenta_2s[22]~72\)) # (!cuenta_2s(23) & ((\cuenta_2s[22]~72\) # (GND)))
-- \cuenta_2s[23]~74\ = CARRY((!\cuenta_2s[22]~72\) # (!cuenta_2s(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(23),
	datad => VCC,
	cin => \cuenta_2s[22]~72\,
	combout => \cuenta_2s[23]~73_combout\,
	cout => \cuenta_2s[23]~74\);

-- Location: FF_X22_Y27_N21
\cuenta_2s[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[23]~73_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(23));

-- Location: LCCOMB_X22_Y27_N22
\cuenta_2s[24]~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[24]~75_combout\ = (cuenta_2s(24) & (\cuenta_2s[23]~74\ $ (GND))) # (!cuenta_2s(24) & (!\cuenta_2s[23]~74\ & VCC))
-- \cuenta_2s[24]~76\ = CARRY((cuenta_2s(24) & !\cuenta_2s[23]~74\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(24),
	datad => VCC,
	cin => \cuenta_2s[23]~74\,
	combout => \cuenta_2s[24]~75_combout\,
	cout => \cuenta_2s[24]~76\);

-- Location: FF_X22_Y27_N23
\cuenta_2s[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[24]~75_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(24));

-- Location: LCCOMB_X22_Y27_N24
\cuenta_2s[25]~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[25]~77_combout\ = (cuenta_2s(25) & (!\cuenta_2s[24]~76\)) # (!cuenta_2s(25) & ((\cuenta_2s[24]~76\) # (GND)))
-- \cuenta_2s[25]~78\ = CARRY((!\cuenta_2s[24]~76\) # (!cuenta_2s(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(25),
	datad => VCC,
	cin => \cuenta_2s[24]~76\,
	combout => \cuenta_2s[25]~77_combout\,
	cout => \cuenta_2s[25]~78\);

-- Location: FF_X22_Y27_N25
\cuenta_2s[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[25]~77_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(25));

-- Location: LCCOMB_X22_Y27_N26
\cuenta_2s[26]~79\ : cycloneiii_lcell_comb
-- Equation(s):
-- \cuenta_2s[26]~79_combout\ = cuenta_2s(26) $ (!\cuenta_2s[25]~78\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(26),
	cin => \cuenta_2s[25]~78\,
	combout => \cuenta_2s[26]~79_combout\);

-- Location: FF_X22_Y27_N27
\cuenta_2s[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \cuenta_2s[26]~79_combout\,
	sclr => \btn~input_o\,
	ena => \ALT_INV_reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cuenta_2s(26));

-- Location: LCCOMB_X22_Y27_N28
\LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~2_combout\ = (cuenta_2s(14) & (cuenta_2s(15) & cuenta_2s(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => cuenta_2s(14),
	datac => cuenta_2s(15),
	datad => cuenta_2s(16),
	combout => \LessThan0~2_combout\);

-- Location: LCCOMB_X22_Y27_N30
\LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~3_combout\ = (!cuenta_2s(19) & (!cuenta_2s(17) & ((!\LessThan0~2_combout\) # (!cuenta_2s(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(19),
	datab => cuenta_2s(13),
	datac => cuenta_2s(17),
	datad => \LessThan0~2_combout\,
	combout => \LessThan0~3_combout\);

-- Location: LCCOMB_X21_Y28_N0
\LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = (!cuenta_2s(8) & (!cuenta_2s(19) & (!cuenta_2s(17) & !cuenta_2s(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(8),
	datab => cuenta_2s(19),
	datac => cuenta_2s(17),
	datad => cuenta_2s(9),
	combout => \LessThan0~0_combout\);

-- Location: LCCOMB_X21_Y28_N6
\LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~1_combout\ = (!cuenta_2s(12) & (!cuenta_2s(11) & (!cuenta_2s(10) & \LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(12),
	datab => cuenta_2s(11),
	datac => cuenta_2s(10),
	datad => \LessThan0~0_combout\,
	combout => \LessThan0~1_combout\);

-- Location: LCCOMB_X23_Y27_N0
\LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~4_combout\ = (((!cuenta_2s(19) & !cuenta_2s(18))) # (!cuenta_2s(20))) # (!cuenta_2s(21))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(19),
	datab => cuenta_2s(18),
	datac => cuenta_2s(21),
	datad => cuenta_2s(20),
	combout => \LessThan0~4_combout\);

-- Location: LCCOMB_X22_Y28_N2
\LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan0~5_combout\ = (((\LessThan0~4_combout\) # (!cuenta_2s(22))) # (!cuenta_2s(24))) # (!cuenta_2s(23))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(23),
	datab => cuenta_2s(24),
	datac => cuenta_2s(22),
	datad => \LessThan0~4_combout\,
	combout => \LessThan0~5_combout\);

-- Location: LCCOMB_X22_Y28_N0
\running~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \running~0_combout\ = (!cuenta_2s(25) & ((\LessThan0~3_combout\) # ((\LessThan0~1_combout\) # (\LessThan0~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan0~3_combout\,
	datab => cuenta_2s(25),
	datac => \LessThan0~1_combout\,
	datad => \LessThan0~5_combout\,
	combout => \running~0_combout\);

-- Location: LCCOMB_X22_Y28_N4
\reset_interno~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reset_interno~0_combout\ = (cuenta_2s(26) & (!\btn~input_o\ & !\running~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(26),
	datac => \btn~input_o\,
	datad => \running~0_combout\,
	combout => \reset_interno~0_combout\);

-- Location: FF_X22_Y28_N5
reset_interno : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \reset_interno~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reset_interno~q\);

-- Location: LCCOMB_X26_Y28_N28
\s_dec[0]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_dec[0]~4_combout\ = !s_dec(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => s_dec(0),
	combout => \s_dec[0]~4_combout\);

-- Location: LCCOMB_X24_Y28_N18
\btn_ant~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \btn_ant~0_combout\ = !\btn~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \btn~input_o\,
	combout => \btn_ant~0_combout\);

-- Location: FF_X24_Y28_N19
btn_ant : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \btn_ant~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \btn_ant~q\);

-- Location: LCCOMB_X24_Y28_N20
\running~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \running~1_combout\ = (\btn~input_o\) # ((\btn_ant~q\ & ((\running~0_combout\) # (!cuenta_2s(26)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => cuenta_2s(26),
	datab => \btn_ant~q\,
	datac => \btn~input_o\,
	datad => \running~0_combout\,
	combout => \running~1_combout\);

-- Location: LCCOMB_X24_Y28_N24
\running~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \running~2_combout\ = (\running~q\ & (((\running~1_combout\)))) # (!\running~q\ & (!\btn_ant~q\ & (!\btn~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \btn_ant~q\,
	datab => \btn~input_o\,
	datac => \running~q\,
	datad => \running~1_combout\,
	combout => \running~2_combout\);

-- Location: FF_X24_Y28_N25
running : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \running~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \running~q\);

-- Location: LCCOMB_X23_Y28_N20
\s_uni[0]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_uni[0]~3_combout\ = !s_uni(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => s_uni(0),
	combout => \s_uni[0]~3_combout\);

-- Location: FF_X23_Y28_N21
\s_uni[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_uni[0]~3_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \running~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_uni(0));

-- Location: LCCOMB_X23_Y28_N4
\s_uni[2]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_uni[2]~1_combout\ = s_uni(2) $ (((s_uni(1) & (s_uni(0) & \running~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(1),
	datab => s_uni(0),
	datac => s_uni(2),
	datad => \running~q\,
	combout => \s_uni[2]~1_combout\);

-- Location: FF_X23_Y28_N5
\s_uni[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_uni[2]~1_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_uni(2));

-- Location: LCCOMB_X23_Y28_N26
\s_uni~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_uni~2_combout\ = (s_uni(1) & (s_uni(3) $ (((s_uni(0) & s_uni(2)))))) # (!s_uni(1) & (s_uni(3) & ((s_uni(2)) # (!s_uni(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(1),
	datab => s_uni(0),
	datac => s_uni(3),
	datad => s_uni(2),
	combout => \s_uni~2_combout\);

-- Location: FF_X23_Y28_N27
\s_uni[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_uni~2_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \running~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_uni(3));

-- Location: LCCOMB_X23_Y28_N22
\s_uni~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_uni~0_combout\ = (s_uni(0) & (!s_uni(1) & ((s_uni(2)) # (!s_uni(3))))) # (!s_uni(0) & (((s_uni(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \s_uni~0_combout\);

-- Location: FF_X23_Y28_N23
\s_uni[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_uni~0_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \running~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_uni(1));

-- Location: LCCOMB_X23_Y28_N14
\Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (!s_uni(1) & (!s_uni(2) & (s_uni(3) & s_uni(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(1),
	datab => s_uni(2),
	datac => s_uni(3),
	datad => s_uni(0),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X26_Y28_N26
\m_uni[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \m_uni[3]~4_combout\ = (\running~q\ & \Equal0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \running~q\,
	datad => \Equal0~0_combout\,
	combout => \m_uni[3]~4_combout\);

-- Location: FF_X26_Y28_N29
\s_dec[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_dec[0]~4_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \m_uni[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_dec(0));

-- Location: LCCOMB_X26_Y28_N8
\s_dec~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_dec~1_combout\ = (s_dec(1) & (s_dec(0) $ ((s_dec(2))))) # (!s_dec(1) & (s_dec(2) & ((s_dec(3)) # (!s_dec(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(1),
	datab => s_dec(0),
	datac => s_dec(2),
	datad => s_dec(3),
	combout => \s_dec~1_combout\);

-- Location: FF_X26_Y28_N9
\s_dec[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_dec~1_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \m_uni[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_dec(2));

-- Location: LCCOMB_X26_Y28_N24
\s_dec[3]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_dec[3]~2_combout\ = (s_dec(1) & (s_dec(2) & s_dec(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(1),
	datac => s_dec(2),
	datad => s_dec(0),
	combout => \s_dec[3]~2_combout\);

-- Location: LCCOMB_X26_Y28_N18
\s_dec[3]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_dec[3]~3_combout\ = s_dec(3) $ (((\s_dec[3]~2_combout\ & (\running~q\ & \Equal0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \s_dec[3]~2_combout\,
	datab => \running~q\,
	datac => s_dec(3),
	datad => \Equal0~0_combout\,
	combout => \s_dec[3]~3_combout\);

-- Location: FF_X26_Y28_N19
\s_dec[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_dec[3]~3_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_dec(3));

-- Location: LCCOMB_X26_Y28_N30
\s_dec~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \s_dec~0_combout\ = (s_dec(1) & (((!s_dec(0))))) # (!s_dec(1) & (s_dec(0) & ((s_dec(3)) # (!s_dec(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(3),
	datab => s_dec(2),
	datac => s_dec(1),
	datad => s_dec(0),
	combout => \s_dec~0_combout\);

-- Location: FF_X26_Y28_N31
\s_dec[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \s_dec~0_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \m_uni[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => s_dec(1));

-- Location: LCCOMB_X26_Y28_N16
\Equal1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = (!s_dec(1) & (!s_dec(3) & (s_dec(2) & s_dec(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(1),
	datab => s_dec(3),
	datac => s_dec(2),
	datad => s_dec(0),
	combout => \Equal1~0_combout\);

-- Location: LCCOMB_X27_Y28_N18
\m_uni[3]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \m_uni[3]~0_combout\ = (\Equal1~0_combout\ & (\Equal0~0_combout\ & \running~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~0_combout\,
	datac => \Equal0~0_combout\,
	datad => \running~q\,
	combout => \m_uni[3]~0_combout\);

-- Location: FF_X27_Y28_N25
\m_uni[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \m_uni[0]~5_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \m_uni[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => m_uni(0));

-- Location: LCCOMB_X27_Y28_N16
\m_uni[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \m_uni[2]~2_combout\ = m_uni(2) $ (((m_uni(1) & (m_uni(0) & \m_uni[3]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(1),
	datab => m_uni(0),
	datac => m_uni(2),
	datad => \m_uni[3]~0_combout\,
	combout => \m_uni[2]~2_combout\);

-- Location: FF_X27_Y28_N17
\m_uni[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \m_uni[2]~2_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => m_uni(2));

-- Location: LCCOMB_X27_Y28_N22
\m_uni~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \m_uni~1_combout\ = (m_uni(0) & (!m_uni(1) & ((m_uni(2)) # (!m_uni(3))))) # (!m_uni(0) & (((m_uni(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \m_uni~1_combout\);

-- Location: FF_X27_Y28_N23
\m_uni[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \m_uni~1_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \m_uni[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => m_uni(1));

-- Location: LCCOMB_X27_Y28_N26
\m_uni~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \m_uni~3_combout\ = (m_uni(1) & (m_uni(3) $ (((m_uni(0) & m_uni(2)))))) # (!m_uni(1) & (m_uni(3) & ((m_uni(2)) # (!m_uni(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(1),
	datab => m_uni(0),
	datac => m_uni(3),
	datad => m_uni(2),
	combout => \m_uni~3_combout\);

-- Location: FF_X27_Y28_N27
\m_uni[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \reloj_lento|div[25]~clkctrl_outclk\,
	d => \m_uni~3_combout\,
	clrn => \ALT_INV_reset_interno~q\,
	ena => \m_uni[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => m_uni(3));

-- Location: LCCOMB_X27_Y28_N4
\Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux6~0_combout\ = (m_uni(1) & (m_uni(3))) # (!m_uni(1) & (m_uni(2) $ (((!m_uni(3) & m_uni(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \Mux6~0_combout\);

-- Location: LCCOMB_X27_Y28_N6
\Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = (m_uni(3) & (((m_uni(1)) # (m_uni(2))))) # (!m_uni(3) & (m_uni(2) & (m_uni(0) $ (m_uni(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \Mux5~0_combout\);

-- Location: LCCOMB_X27_Y28_N28
\Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = (m_uni(2) & (m_uni(3))) # (!m_uni(2) & (m_uni(1) & ((m_uni(3)) # (!m_uni(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \Mux4~0_combout\);

-- Location: LCCOMB_X27_Y28_N30
\Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = (m_uni(1) & ((m_uni(3)) # ((m_uni(0) & m_uni(2))))) # (!m_uni(1) & (m_uni(2) $ (((!m_uni(3) & m_uni(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \Mux3~0_combout\);

-- Location: LCCOMB_X27_Y28_N20
\Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (m_uni(0)) # ((m_uni(1) & (m_uni(3))) # (!m_uni(1) & ((m_uni(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X27_Y28_N10
\Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (m_uni(0) & ((m_uni(1)) # (m_uni(3) $ (!m_uni(2))))) # (!m_uni(0) & ((m_uni(2) & (m_uni(3))) # (!m_uni(2) & ((m_uni(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X27_Y28_N12
\Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (m_uni(1) & (!m_uni(3) & ((!m_uni(2)) # (!m_uni(0))))) # (!m_uni(1) & (m_uni(3) $ (((m_uni(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => m_uni(3),
	datab => m_uni(0),
	datac => m_uni(1),
	datad => m_uni(2),
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X26_Y28_N12
\Mux13~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux13~0_combout\ = (s_dec(3)) # (s_dec(2) $ (((!s_dec(1) & s_dec(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(3),
	datab => s_dec(2),
	datac => s_dec(1),
	datad => s_dec(0),
	combout => \Mux13~0_combout\);

-- Location: LCCOMB_X26_Y28_N22
\Mux12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux12~0_combout\ = (s_dec(3)) # ((s_dec(2) & ((s_dec(1)) # (s_dec(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(3),
	datab => s_dec(2),
	datac => s_dec(1),
	datad => s_dec(0),
	combout => \Mux12~0_combout\);

-- Location: LCCOMB_X26_Y28_N20
\Mux11~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux11~0_combout\ = (s_dec(3)) # ((s_dec(1) & ((s_dec(2)) # (!s_dec(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(3),
	datab => s_dec(2),
	datac => s_dec(1),
	datad => s_dec(0),
	combout => \Mux11~0_combout\);

-- Location: LCCOMB_X26_Y28_N14
\Mux9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux9~0_combout\ = (!s_dec(3) & (!s_dec(2) & !s_dec(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => s_dec(3),
	datac => s_dec(2),
	datad => s_dec(0),
	combout => \Mux9~0_combout\);

-- Location: LCCOMB_X26_Y28_N0
\Mux8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux8~0_combout\ = (s_dec(3)) # ((s_dec(1)) # ((!s_dec(2) & s_dec(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(3),
	datab => s_dec(2),
	datac => s_dec(1),
	datad => s_dec(0),
	combout => \Mux8~0_combout\);

-- Location: LCCOMB_X26_Y28_N10
\Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux7~0_combout\ = (s_dec(3)) # (s_dec(1) $ (!s_dec(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_dec(1),
	datab => s_dec(2),
	datad => s_dec(3),
	combout => \Mux7~0_combout\);

-- Location: LCCOMB_X23_Y28_N24
\Mux20~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux20~0_combout\ = (s_uni(1) & (s_uni(3))) # (!s_uni(1) & (s_uni(2) $ (((!s_uni(3) & s_uni(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \Mux20~0_combout\);

-- Location: LCCOMB_X23_Y28_N18
\Mux19~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux19~0_combout\ = (s_uni(3) & (((s_uni(1)) # (s_uni(2))))) # (!s_uni(3) & (s_uni(2) & (s_uni(0) $ (s_uni(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \Mux19~0_combout\);

-- Location: LCCOMB_X23_Y28_N16
\Mux18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux18~0_combout\ = (s_uni(2) & (s_uni(3))) # (!s_uni(2) & (s_uni(1) & ((s_uni(3)) # (!s_uni(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \Mux18~0_combout\);

-- Location: LCCOMB_X23_Y28_N10
\Mux17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux17~0_combout\ = (s_uni(1) & ((s_uni(3)) # ((s_uni(0) & s_uni(2))))) # (!s_uni(1) & (s_uni(2) $ (((!s_uni(3) & s_uni(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \Mux17~0_combout\);

-- Location: LCCOMB_X23_Y28_N28
\Mux16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux16~0_combout\ = (s_uni(0)) # ((s_uni(1) & (s_uni(3))) # (!s_uni(1) & ((s_uni(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \Mux16~0_combout\);

-- Location: LCCOMB_X23_Y28_N30
\Mux15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux15~0_combout\ = (s_uni(0) & ((s_uni(1)) # (s_uni(3) $ (!s_uni(2))))) # (!s_uni(0) & ((s_uni(2) & (s_uni(3))) # (!s_uni(2) & ((s_uni(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \Mux15~0_combout\);

-- Location: LCCOMB_X23_Y28_N12
\Mux14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux14~0_combout\ = (s_uni(1) & (!s_uni(3) & ((!s_uni(2)) # (!s_uni(0))))) # (!s_uni(1) & (s_uni(3) $ (((s_uni(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => s_uni(3),
	datab => s_uni(0),
	datac => s_uni(1),
	datad => s_uni(2),
	combout => \Mux14~0_combout\);

ww_min(0) <= \min[0]~output_o\;

ww_min(1) <= \min[1]~output_o\;

ww_min(2) <= \min[2]~output_o\;

ww_min(3) <= \min[3]~output_o\;

ww_min(4) <= \min[4]~output_o\;

ww_min(5) <= \min[5]~output_o\;

ww_min(6) <= \min[6]~output_o\;

ww_dec(0) <= \dec[0]~output_o\;

ww_dec(1) <= \dec[1]~output_o\;

ww_dec(2) <= \dec[2]~output_o\;

ww_dec(3) <= \dec[3]~output_o\;

ww_dec(4) <= \dec[4]~output_o\;

ww_dec(5) <= \dec[5]~output_o\;

ww_dec(6) <= \dec[6]~output_o\;

ww_uni(0) <= \uni[0]~output_o\;

ww_uni(1) <= \uni[1]~output_o\;

ww_uni(2) <= \uni[2]~output_o\;

ww_uni(3) <= \uni[3]~output_o\;

ww_uni(4) <= \uni[4]~output_o\;

ww_uni(5) <= \uni[5]~output_o\;

ww_uni(6) <= \uni[6]~output_o\;

ww_dp <= \dp~output_o\;
END structure;


