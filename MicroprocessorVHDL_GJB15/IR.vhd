LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY TEST_IR IS
    PORT(
        CLK      : IN  STD_LOGIC;                      -- Clock Signal
        RESET    : IN  STD_LOGIC;                      -- Reset Signal
        BR_TAKEN : IN  STD_LOGIC;                      -- Branch stall signal
        LOAD     : IN  STD_LOGIC;                      -- Load Enable Signal (Active High)
        INSTR_IN : IN  STD_LOGIC_VECTOR(15 DOWNTO 0); -- Instruction from ROM
        INSTR_OUT: OUT STD_LOGIC_VECTOR(15 DOWNTO 0)  -- Instruction Output to Control Unit
    );
END TEST_IR;

ARCHITECTURE behavior OF TEST_IR IS
    SIGNAL IR         : STD_LOGIC_VECTOR(15 DOWNTO 0); -- Instruction Register
    SIGNAL STALL_CNT  : INTEGER RANGE 0 TO 2 := 0;
BEGIN
    PROCESS(CLK)
    BEGIN
        IF rising_edge(CLK) THEN
            IF RESET = '1' THEN
                IR <= (OTHERS => '0');
                STALL_CNT <= 0;

            ELSIF BR_TAKEN = '1' THEN
                IR <= (OTHERS => '0');       -- Start flushing with NOP
                STALL_CNT <= 2;              -- Send 2 more after this one (total 3)

            ELSIF STALL_CNT > 0 THEN
                IR <= (OTHERS => '0');       -- Continue NOP
                STALL_CNT <= STALL_CNT - 1;

            ELSIF LOAD = '1' THEN
                IR <= INSTR_IN;              -- Load instruction only if not stalling
            END IF;
        END IF;
    END PROCESS;

    INSTR_OUT <= IR;
END behavior;
