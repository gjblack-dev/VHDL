-- Copyright (C) 2024  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- *****************************************************************************
-- This file contains a Vhdl test bench with test vectors .The test vectors     
-- are exported from a vector file in the Quartus Waveform Editor and apply to  
-- the top level entity of the current Quartus project .The user can use this   
-- testbench to simulate his design using a third-party simulation tool .       
-- *****************************************************************************
-- Generated on "04/13/2025 15:39:30"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          TOP_LEVEL_PROCESSOR
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY TOP_LEVEL_PROCESSOR_vhd_vec_tst IS
END TOP_LEVEL_PROCESSOR_vhd_vec_tst;
ARCHITECTURE TOP_LEVEL_PROCESSOR_arch OF TOP_LEVEL_PROCESSOR_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL CLK : STD_LOGIC;
SIGNAL INSTR_MON : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL PC_MON : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL R16 : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL R17 : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL R18 : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL R19 : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL RAM25_OUT : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL RESET : STD_LOGIC;
SIGNAL SEG_OUT1 : STD_LOGIC_VECTOR(1 TO 7);
SIGNAL SEG_OUT2 : STD_LOGIC_VECTOR(1 TO 7);
SIGNAL SEG_OUT3 : STD_LOGIC_VECTOR(1 TO 7);
SIGNAL SEG_OUT4 : STD_LOGIC_VECTOR(1 TO 7);
SIGNAL SEG_OUT5 : STD_LOGIC_VECTOR(1 TO 7);
SIGNAL SEG_OUT6 : STD_LOGIC_VECTOR(1 TO 7);
COMPONENT TOP_LEVEL_PROCESSOR
	PORT (
	CLK : IN STD_LOGIC;
	INSTR_MON : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	PC_MON : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	R16 : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	R17 : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	R18 : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	R19 : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	RAM25_OUT : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
	RESET : IN STD_LOGIC;
	SEG_OUT1 : OUT STD_LOGIC_VECTOR(1 TO 7);
	SEG_OUT2 : OUT STD_LOGIC_VECTOR(1 TO 7);
	SEG_OUT3 : OUT STD_LOGIC_VECTOR(1 TO 7);
	SEG_OUT4 : OUT STD_LOGIC_VECTOR(1 TO 7);
	SEG_OUT5 : OUT STD_LOGIC_VECTOR(1 TO 7);
	SEG_OUT6 : OUT STD_LOGIC_VECTOR(1 TO 7)
	);
END COMPONENT;
BEGIN
	i1 : TOP_LEVEL_PROCESSOR
	PORT MAP (
-- list connections between master ports and signals
	CLK => CLK,
	INSTR_MON => INSTR_MON,
	PC_MON => PC_MON,
	R16 => R16,
	R17 => R17,
	R18 => R18,
	R19 => R19,
	RAM25_OUT => RAM25_OUT,
	RESET => RESET,
	SEG_OUT1 => SEG_OUT1,
	SEG_OUT2 => SEG_OUT2,
	SEG_OUT3 => SEG_OUT3,
	SEG_OUT4 => SEG_OUT4,
	SEG_OUT5 => SEG_OUT5,
	SEG_OUT6 => SEG_OUT6
	);

-- CLK
t_prcs_CLK: PROCESS
BEGIN
LOOP
	CLK <= '0';
	WAIT FOR 20000 ps;
	CLK <= '1';
	WAIT FOR 20000 ps;
	IF (NOW >= 1000000 ps) THEN WAIT; END IF;
END LOOP;
END PROCESS t_prcs_CLK;

-- RESET
t_prcs_RESET: PROCESS
BEGIN
	RESET <= '0';
WAIT;
END PROCESS t_prcs_RESET;
END TOP_LEVEL_PROCESSOR_arch;
