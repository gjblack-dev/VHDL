LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY SREG IS
    PORT(
        CLK       : IN  STD_LOGIC;
        RESET     : IN  STD_LOGIC;
        UPDATE    : IN  STD_LOGIC;
        Z_IN      : IN  STD_LOGIC;
        Z_OUT     : OUT STD_LOGIC
    );
END SREG;

ARCHITECTURE behavior OF SREG IS
    SIGNAL Z_FLAG : STD_LOGIC := '0';
BEGIN
    PROCESS(CLK)
    BEGIN
        IF rising_edge(CLK) THEN
            IF RESET = '1' THEN
                Z_FLAG <= '0';
            ELSIF UPDATE = '1' THEN
                Z_FLAG <= Z_IN;
            END IF;
        END IF;
    END PROCESS;

    Z_OUT <= Z_FLAG;
END behavior;