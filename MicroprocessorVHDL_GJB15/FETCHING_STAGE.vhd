Library ieee;
use ieee.std_logic_1164.all;


ENTITY FETCHING_STAGE is
	PORT(
		CLK    			 : IN STD_LOGIC;
		RESET  			 : IN STD_LOGIC;
		BR_EN 			 : IN STD_LOGIC;
		FETCH 			 : IN STD_LOGIC;
		OFFSET			 : IN STD_LOGIC_VECTOR(7 downto 0);
		INSTRUCTION_OUT : OUT STD_LOGIC_VECTOR(15 downto 0); -- Monitor after  IR
		INSTRUCTION_MON : OUT STD_LOGIC_VECTOR(15 downto 0); -- monitor before IR
		PC_OUT_MONITOR  : OUT STD_LOGIC_VECTOR(15 downto 0)  
	);


END FETCHING_STAGE;

architecture behavior of FETCHING_STAGE is
    -- signals
    SIGNAL INSTRUCTION    : STD_LOGIC_VECTOR(15 downto 0);
    SIGNAL PC_OUT_Z       : STD_LOGIC_VECTOR(15 downto 0);
    SIGNAL ENABLE         : STD_LOGIC := '1';
    SIGNAL STALL_CNT      : INTEGER RANGE 0 TO 1 := 0;

    -- components
    COMPONENT PC 
    PORT(
        CLK          : IN STD_LOGIC;
        RESET        : IN STD_LOGIC;
        PC_EN        : IN STD_LOGIC; 
        BRANCH       : IN STD_LOGIC;
        BRANCH_ADDR  : IN STD_LOGIC_VECTOR(7 downto 0);
        PC_OUT       : OUT STD_LOGIC_VECTOR(15 downto 0)
    );
    END COMPONENT;

    COMPONENT TEST_IR
    PORT(
        CLK        : IN  STD_LOGIC;
        RESET      : IN  STD_LOGIC;
        LOAD       : IN  STD_LOGIC;
        BR_TAKEN   : IN  STD_LOGIC;
        INSTR_IN   : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
        INSTR_OUT  : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
    END COMPONENT;

    COMPONENT TEST_ROM
    PORT(
        CLK   : IN  STD_LOGIC;
        PC    : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
        INSTR : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
    END COMPONENT;

BEGIN

    -- Port mapping
    Program_Counter: PC
    PORT MAP(
        CLK          => CLK,
        RESET        => RESET,
        PC_EN        => '1',
        BRANCH       => BR_EN,
        BRANCH_ADDR  => OFFSET,
        PC_OUT       => PC_OUT_Z
    );

    INSTR_REG: TEST_IR
    PORT MAP(
        CLK        => CLK,
        RESET      => RESET,
        LOAD       => ENABLE,
        BR_TAKEN   => BR_EN,
        INSTR_IN   => INSTRUCTION,
        INSTR_OUT  => INSTRUCTION_OUT
    );

    ROM: TEST_ROM
    PORT MAP(
        CLK   => CLK,
        PC    => PC_OUT_Z(7 downto 0),
        INSTR => INSTRUCTION
    );

    -- Stall control process
    PROCESS(CLK)
    BEGIN
        IF rising_edge(CLK) THEN
            IF RESET = '1' THEN
                STALL_CNT <= 0;

            ELSIF BR_EN = '1' THEN
                STALL_CNT <= 1;  -- 2-cycle total: 1 → 0 → resume

            ELSIF STALL_CNT > 0 THEN
                STALL_CNT <= STALL_CNT - 1;
            END IF;
        END IF;
    END PROCESS;

    -- IR enable: active only when not stalled
    ENABLE <= '1' WHEN STALL_CNT = 0 ELSE '0';

	PC_OUT_MONITOR <= PC_OUT_Z;
	INSTRUCTION_MON <= INSTRUCTION;

end behavior;