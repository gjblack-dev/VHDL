LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY TEST_ROM IS
    PORT(
        CLK   : IN  STD_LOGIC;
        PC    : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);  -- Program Counter (Address)
        INSTR : OUT STD_LOGIC_VECTOR(15 DOWNTO 0) -- Output Instruction
    );
END TEST_ROM;

ARCHITECTURE behavior OF TEST_ROM IS
    TYPE ROM_ARRAY IS ARRAY (0 TO 50) OF STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL ROM_CONTENT : ROM_ARRAY := (
			 X"8030", -- LDI R16, 0x03
			 X"80A1", -- LDI R17, 0x0A
			 X"80F2", -- LDI R18, 0x0A
		    X"0230", -- ADD R17, R16
			 X"0250", -- ADD R18, R16
          X"FC10", -- DEC R16 
          X"FAFD", -- BRNE (-3)
          X"A251", -- ST 0x25, R17
        OTHERS => X"0000" -- Fill unused locations with NOP
    );
BEGIN
    PROCESS(CLK)
    BEGIN
        IF rising_edge(CLK) THEN
            INSTR <= ROM_CONTENT(to_integer(unsigned(PC)));  -- Fetch instruction
        END IF;
    END PROCESS;
END behavior;
