LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;


ENTITY TEST_CONTROL IS 
	PORT(
		INSTRUCTION : IN STD_LOGIC_VECTOR(15 downto 0);
		MEM_DATA_IN : IN STD_LOGIC_VECTOR(15 downto 0);
		Z_FLAG_IN : IN STD_LOGIC;
		MEM_DATA_OUT :OUT STD_LOGIC_VECTOR(15 downto 0);
		SRC_REG_1 : OUT STD_LOGIC_VECTOR(4 downto 0);
		SRC_REG_2 : OUT STD_LOGIC_VECTOR(4 downto 0);
		DST_REG : OUT STD_LOGIC_VECTOR(4 downto 0);
		ALU_OP : OUT STD_LOGIC_VECTOR(3 downto 0);
		ADDR_OUT : OUT STD_LOGIC_VECTOR(7 downto 0);
		OFFSET : OUT STD_LOGIC_VECTOR(7 downto 0);
		IMMEDIATE_OUT:  OUT STD_LOGIC_VECTOR(7 downto 0);
		WR_EN : OUT  STD_LOGIC;
		MEM_READ : OUT STD_LOGIC;
		MEM_WRITE : OUT STD_LOGIC;
		BR_EN : OUT STD_LOGIC;
		UPDATE_FLAG : OUT STD_LOGIC;
		WR_DATA_SEL : OUT STD_LOGIC_VECTOR(1 downto 0)
		);


END TEST_CONTROL;

architecture Behavior of TEST_CONTROL is 
	
		-- INTERNAL ROUTING SIGNALS
		SIGNAL OPCODE    : STD_LOGIC_VECTOR(3 DOWNTO 0);
		SIGNAL SRC_REG1  : STD_LOGIC_VECTOR(4 DOWNTO 0);
		SIGNAL SRC_REG2  : STD_LOGIC_VECTOR(4 DOWNTO 0);
		SIGNAL IMM_REG : STD_LOGIC_VECTOR(3 DOWNTO 0);
		SIGNAL DEST_REG  : STD_LOGIC_VECTOR(4 DOWNTO 0);
		SIGNAL O_TYPE : STD_LOGIC_VECTOR (2 downto 0);
		SIGNAL BR_ADDR : STD_LOGIC_VECTOR(7 downto 0);
		SIGNAL IMM_VALUE : STD_LOGIC_VECTOR(7 downto 0);
		SIGNAL WR_DATA : STD_LOGIC_VECTOR(15 downto 0);
		SIGNAL RD_DATA1: STD_LOGIC_VECTOR(15 downto 0);
	BEGIN
		-- INSTRUCTION DECODING 2 BYTES
		OPCODE    <= INSTRUCTION(15 DOWNTO 12); -- First 4 bits are the opcode
		SRC_REG1  <= INSTRUCTION(9 DOWNTO 5);  -- First source register
		SRC_REG2  <= INSTRUCTION(4 DOWNTO 0);   -- Second source register
		DEST_REG  <= INSTRUCTION(9 DOWNTO 5);  -- Destination register (same as SRC1 for some ops)
		O_TYPE   <= INSTRUCTION(11 downto 9); -- branch type
		BR_ADDR <= INSTRUCTION(7 downto 0); -- branch offset value
		IMM_VALUE <= INSTRUCTION(11 downto 4); -- 
		IMM_REG <= INSTRUCTION(3 downto 0);
		RD_DATA1 <= MEM_DATA_IN;

	PROCESS(INSTRUCTION, Z_FLAG_IN, MEM_DATA_IN)
		BEGIN

						-- safe defaults
						SRC_REG_1  <= "00000";
						ADDR_OUT  <= x"00";
						OFFSET <=	x"00";
               	SRC_REG_2  <= "00000";
                	DST_REG   <= "00000";
                	IMMEDIATE_OUT <= x"00";
               	WR_EN     <= '0';
               	ALU_OP    <= "0000";
               	MEM_READ  <= '0';
                	MEM_WRITE <= '0';
                	BR_EN    <= '0';
						UPDATE_FLAG <= '0';
						WR_DATA_SEL <= "00";

							
					CASE INSTRUCTION is -- NOP
							WHEN x"0000" =>
							SRC_REG_1  <= "00000";
							ADDR_OUT  <= x"00";
							OFFSET <=	x"00";
							SRC_REG_2  <= "00000";
							DST_REG   <= "00000";
							IMMEDIATE_OUT <= x"00";
							WR_EN     <= '0';
							ALU_OP    <= "0000";
							MEM_READ  <= '0';
							MEM_WRITE <= '0';
							BR_EN    <= '0';
							UPDATE_FLAG <= '0';
							WR_DATA_SEL <= "00";
                
							WHEN OTHERS =>	
								--INSTRUCTION DECODING
								CASE OPCODE is 
                		
                		WHEN "0000" =>  -- ADD R1, R2
                        	SRC_REG_1  <= SRC_REG1;
                        	SRC_REG_2  <= SRC_REG2;
                        	DST_REG   <= DEST_REG;
                        	ALU_OP    <= "0000";  -- ADD
                        	WR_EN     <= '1';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '1';
									WR_DATA_SEL <= "00";

                        WHEN "0001" =>  -- SUB R1, R2
                       		SRC_REG_1  <= SRC_REG1;
                       		SRC_REG_2  <= SRC_REG2;
                       	    DST_REG   <= DEST_REG;
                       	    ALU_OP    <= "0001";  -- SUB
                       	    WR_EN     <= '1';
                       	    MEM_READ  <= '0';
                       	    MEM_WRITE <= '0';
                       	    BR_EN    <= '0';
									 UPDATE_FLAG <= '1';
									 	WR_DATA_SEL <= "00";

                    	WHEN "0010" =>  -- AND R1, R2
                       	 	SRC_REG_1  <= SRC_REG1;
                       	 	SRC_REG_2  <= SRC_REG2;
                       	 	DST_REG   <= DEST_REG;
                       	 	ALU_OP    <= "0010";  -- AND
                       	 	WR_EN     <= '1';
                       	 	MEM_READ  <= '0';
                       	 	MEM_WRITE <= '0';
                       	 	BR_EN    <= '0';
									UPDATE_FLAG <= '1';
										WR_DATA_SEL <= "00";

                    	WHEN "0011" =>  -- OR R1, R2
                        	SRC_REG_1  <= SRC_REG1;
                        	SRC_REG_2  <= SRC_REG2;
                        	DST_REG   <= DEST_REG;
                        	ALU_OP    <= "0011";  -- OR
                        	WR_EN     <= '1';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '1';
									WR_DATA_SEL <= "00";
                    
                        WHEN "0100" =>  -- XOR
                        	SRC_REG_1  <= SRC_REG1;
                        	SRC_REG_2  <= SRC_REG2;
                        	DST_REG   <= DEST_REG;
                        	ALU_OP 	  <= "0100";
                        	WR_EN 	  <= '1';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '1';
										WR_DATA_SEL <= "00";
			
                        WHEN "0101" =>  -- NEG
                       		SRC_REG_1  <= SRC_REG1;
                        	DST_REG   <= DEST_REG;
                        	ALU_OP 	  <= "0101";
                        	WR_EN 	  <= '1';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '1';
										WR_DATA_SEL <= "00";

                        WHEN "0110" => -- LSL
                        	SRC_REG_1  <= SRC_REG1;
                        	DST_REG   <= DEST_REG;
                        	ALU_OP 	  <= "0110";
                        	WR_EN 	  <= '1';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '1';
										WR_DATA_SEL <= "00";

                        WHEN "0111" => -- LSR
                        	SRC_REG_1  <= SRC_REG1;
                        	DST_REG   <= DEST_REG;
                        	ALU_OP 	  <= "0111";
                        	WR_EN 	  <= '1';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '1';
										WR_DATA_SEL <= "00";
                           
                  
                    	WHEN "1000" =>  -- LDI
                        	DST_REG <= '1' & IMM_REG;
            					WR_EN   <= '1';
           						IMMEDIATE_OUT <= IMM_VALUE;  -- Load Immediate Value
										WR_DATA_SEL <= "01";

                        WHEN "1001" => -- LD (LOAD FROM MEMORY) LD R16, 0x25
									DST_REG   <= '1' & IMM_REG;
									ADDR_OUT <= IMM_VALUE;
           						WR_EN     <= '1';
            					MEM_READ  <= '1';
           						MEM_WRITE <= '0';
									WR_DATA <= MEM_DATA_IN;
									WR_DATA_SEL <= "10";
									
									
                   	    WHEN "1010" =>  --  ST ( STORE TO MEMORY) ST 0x25, R16
								 	ADDR_OUT <= IMM_VALUE;
           						SRC_REG_1  <= '1' & IMM_REG;
           						MEM_READ  <= '0';
           						MEM_WRITE <= '1';
									MEM_DATA_OUT <= RD_DATA1;
									
									
                        WHEN "1011" =>  -- CMP
                        	SRC_REG_1  <= SRC_REG1;
                        	SRC_REG_2  <= SRC_REG2;
                        	ALU_OP 	  <= "1011";
                        	WR_EN 	  <= '0';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '1';

                        WHEN "1100" => -- MOV 
									SRC_REG_1  <= SRC_REG2;
                        	DST_REG  <= SRC_REG1;
									WR_EN 	  <= '1';
									WR_DATA <= RD_DATA1;
									
                        WHEN "1101" => 

                        WHEN "1110" => -- PASS A
                        	SRC_REG_1  <= SRC_REG1;
                        	DST_REG   <= DEST_REG;
                        	ALU_OP 	  <= "1110";
                        	WR_EN 	  <= '1';
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									WR_DATA_SEL <= "00";


                        WHEN "1111" =>

                        	CASE O_TYPE is 

									WHEN "000" =>  -- JMP (Jump to Address)
              						BR_EN <= '1';
										OFFSET <= BR_ADDR;
									
									WHEN "001" => -- INC
										SRC_REG_1  <= SRC_REG1;
										DST_REG   <= DEST_REG;
										ALU_OP 	  <= "1100";
										WR_EN 	  <= '1';
										MEM_READ  <= '0';
										MEM_WRITE <= '0';
										BR_EN    <= '0';
										UPDATE_FLAG <= '1';
										WR_DATA_SEL <= "00";

       							WHEN "010" =>  -- ROL		
           							SRC_REG_1  <= SRC_REG1;
										DST_REG   <= DEST_REG;
										ALU_OP 	  <= "1001";
										WR_EN 	  <= '1';
										MEM_READ  <= '0';
										MEM_WRITE <= '0';
										BR_EN    <= '0';
										UPDATE_FLAG <= '1';
											WR_DATA_SEL <= "00";

									WHEN "011" =>  -- ROR
										SRC_REG_1  <= SRC_REG1;
										DST_REG   <= DEST_REG;
										ALU_OP 	  <= "1010";
										WR_EN 	  <= '1';
										MEM_READ  <= '0';
										MEM_WRITE <= '0';
										BR_EN    <= '0';
										UPDATE_FLAG <= '1';
											WR_DATA_SEL <= "00";
										
       							WHEN "100" =>  -- BREQ (Branch if Equal)
           							IF Z_FLAG_IN = '1' THEN  
                						BR_EN <= '1';  -- Take the branch
                						OFFSET <= BR_ADDR;
           							ELSE
                						BR_EN <= '0';  -- Continue normally
           							END IF;

       							WHEN "101" =>  -- BRNE (Branch if Not Equal)
           							IF Z_FLAG_IN = '0' THEN  
           							    BR_EN <= '1';  -- Take the branch
           							    OFFSET <= BR_ADDR;
           							ELSE
            							BR_EN <= '0';  -- Continue normally
           						    END IF;
										 
									WHEN "110" => -- DEC
										SRC_REG_1  <= SRC_REG2;
										DST_REG   <= SRC_REG2;
										ALU_OP 	  <= "1101";
										WR_EN 	  <= '1';
										MEM_READ  <= '0';
										MEM_WRITE <= '0';
										BR_EN    <= '0';
										UPDATE_FLAG <= '1';
											WR_DATA_SEL <= "00";

      							  WHEN "111" =>  -- NOP (No Operation)
         							   -- Do nothing
           							 NULL;

      							  WHEN OTHERS =>
         							   BR_EN <= '0';  -- Default case
											WR_EN <= '0';
											UPDATE_FLAG <= '0';
												WR_DATA_SEL <= "00";

    							END CASE;  -- End of nested CASE
                 
                    	WHEN OTHERS =>
                        	WR_EN     <= '0';
                        	ALU_OP    <= "0000"; -- Default to ADD
                        	MEM_READ  <= '0';
                        	MEM_WRITE <= '0';
                        	BR_EN    <= '0';
									UPDATE_FLAG <= '0';
										WR_DATA_SEL <= "00";
                        	
                		END CASE; 
						END CASE;	
	END PROCESS;
END Behavior;