LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;


ENTITY register_file is
		PORT(
				CLK 			: IN STD_LOGIC;
				RESET			: IN STD_LOGIC;
				WR_EN 		: IN STD_LOGIC;
				RD_ADDR1		: IN STD_LOGIC_VECTOR(4 downto 0);
				RD_ADDR2 	: IN STD_LOGIC_VECTOR(4 downto 0);
				WR_ADDR 		: IN STD_LOGIC_VECTOR(4 downto 0);
				WR_DATA		: IN STD_LOGIC_VECTOR(15 downto 0);
				RD_DATA1 	: OUT STD_LOGIC_VECTOR(15 downto 0);
				RD_DATA2    : OUT STD_LOGIC_VECTOR(15 downto 0);
				R16  			: OUT STD_LOGIC_VECTOR(15 DOWNTO 0); 
				R17  			: OUT STD_LOGIC_VECTOR(15 DOWNTO 0); 
				R18  			: OUT STD_LOGIC_VECTOR(15 DOWNTO 0); 
				R19  			: OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
			
		);

end register_file;

architecture behavior of register_file is
			TYPE REG_ARRAY is ARRAY (0 to 31) of STD_LOGIC_VECTOR(15 downto 0);	-- create GPRS R0 - R31 using array of vectors
			SIGNAL REGISTERS : REG_ARRAY := (OTHERS => (OTHERS => '0')); -- initial to 0
	BEGIN
			PROCESS(CLK)
			BEGIN
				if rising_edge(CLK) then
					if RESET = '1' then 
						REGISTERS <= (OTHERS => (OTHERS => '0'));
					elsif WR_EN = '1' then
						REGISTERS(to_integer(unsigned(WR_ADDR))) <= WR_DATA;
					end if;
				end if;	
			END PROCESS;
		RD_DATA1 <= REGISTERS(to_integer(unsigned(RD_ADDR1)));
		RD_DATA2 <= REGISTERS(to_integer(unsigned(RD_ADDR2)));
		R16 <= REGISTERS(16);
		R17 <= REGISTERS(17);
		R18 <= REGISTERS(18);
		R19 <= REGISTERS(19);
end behavior;		
