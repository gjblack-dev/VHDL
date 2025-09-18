LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY PC is
	PORT(
		CLK   		: IN STD_LOGIC;
		RESET 		: IN STD_LOGIC;
		PC_EN 		: IN STD_LOGIC;
		BRANCH		: IN STD_LOGIC;
		BRANCH_ADDR : IN STD_LOGIC_VECTOR(7 downto 0);
		PC_OUT		: OUT STD_LOGIC_VECTOR(15 downto 0)
		);
		
end PC;

architecture behavior of PC is
	SIGNAL PC_REG    : INTEGER RANGE 0 to 65535;
   SIGNAL OFFSET	  : INTEGER RANGE -127 to 127;
	SIGNAL STALL_CNT  : INTEGER RANGE 0 to 1 := 0;
	
	
	BEGIN
	
		OFFSET <= TO_INTEGER(SIGNED(BRANCH_ADDR));
PROCESS(CLK)
BEGIN
  IF rising_edge(CLK) THEN
    IF RESET = '1' THEN
      PC_REG    <= 0;
      STALL_CNT <= 0;

    ELSIF STALL_CNT > 0 THEN
      -- Still in stall phase
      STALL_CNT <= STALL_CNT - 1;

    ELSIF BRANCH = '1' AND STALL_CNT = 0 THEN
		PC_REG    <= PC_REG + OFFSET - 2;
		STALL_CNT <= 1;

    ELSIF PC_EN = '1' THEN
      -- Only do a normal increment if not stalled and not branching
      PC_REG <= PC_REG + 1;

    -- Else (PC_EN = '0' and no branch or stall): do nothing
    END IF;
  END IF;
END PROCESS;
		PC_OUT <= STD_LOGIC_VECTOR(TO_UNSIGNED(PC_REG, 16));
end behavior;