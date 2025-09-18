LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE ieee.std_logic_unsigned.ALL;
USE ieee.numeric_std.ALL; 

entity ALU_16_bits is
	PORT(
		OPCODE : IN STD_LOGIC_VECTOR(3 downto 0);
		A, B : IN STD_LOGIC_VECTOR(15 downto 0);
		R : OUT STD_LOGIC_VECTOR(15 downto 0);
		C, Z, N, V : OUT STD_LOGIC
		);

end ALU_16_bits;


architecture behavior of ALU_16_bits is 
	signal F: STD_LOGIC_VECTOR(15 downto 0);



	BEGIN
			PROCESS(OPCODE, A, B)
			BEGIN
					C <= '0';
					Z <= '0';
					N <= '0';
					V <= '0';

			CASE OPCODE is

				--ADD
				WHEN "0000" => F <= A + B;

				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;
			
				if (A(15) = '1' AND B(15) = '1') then  
        			C <= '1';  
    			else  
        			C <= '0';  
    			end if;

				if ((A(15) = '0' and B(15) = '0' and F(15) = '1') or  -- Pos + Pos = Neg 
    				(A(15) = '1' and B(15) = '1' and F(15) = '0')) then -- Neg + Neg = Pos 
   			 		V <= '1'; ELSE V <= '0'; -- Set overflow flag
					end if;

				--SUB
				WHEN "0001" => F <= A - B;

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				if (A < B) then  
        			C <= '1';  
    			else  
        			C <= '0';  
    			end if;

				if ((A(15) = '0' and B(15) = '1' and F(15) = '1') or  -- Pos - Neg = Neg
					(A(15) = '1' and B(15) = '0' and F(15) = '0')) then -- Neg - Pos = Pos
					V <= '1'; ELSE V <= '0'; -- Set overflow flag
				end if;
			

				--AND
				WHEN "0010" => F <= A and B;

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				--OR
				WHEN "0011" => F <= A or B;

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				--XOR
				WHEN "0100" => F <= A xor B;

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				--NEG
				WHEN "0101" => F <= not a;

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				--LSL
				WHEN "0110" => F <= std_logic_vector(shift_left(unsigned(A), 1));


				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;
				

				if (A(15) = '1') then  
        			C <= '1';  
    			else  
        			C <= '0';  
    			end if;

				--LSR
				WHEN "0111" => F <= std_logic_vector(shift_right(unsigned(A), 1));


				--FLAGS
				N <= F(15);

				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				if(A(0) = '1') then
					C <= '1';
				else
					C <= '0';
				end if;

				--ASR
				WHEN "1000" => F <= std_logic_vector(shift_right(signed(A), 1));

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;
				
				if(A(0) = '1') then
					C <= '1';
				else
					C <= '0';
				end if;

				--ROL
				WHEN "1001" => F <= (A(14 downto 0) & A(15));

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;
				
				if(A(15) = '1') then
					C <= '1';
				else
					C <= '0';
				end if;

				--ROR
				WHEN "1010" => F <= (A(0) & A(15 downto 1));

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;
				
				if(A(0) = '1') then
					C <= '1';
				else
					C <= '0';
				end if;

				--CMP
				WHEN "1011" => F <= A - B;

				--FLAGS
				N <= F(15);
				if(A = B) then Z <= '1'; ELSE Z <= '0'; end if; 
				if(A < B) then C <= '1'; ELSE C <= '0'; end if;
				if ((A(15) = '0' and B(15) = '1' and F(15) = '1') or  -- Pos - Neg = Neg
					(A(15) = '1' and B(15) = '0' and F(15) = '0')) then -- Neg - Pos = Pos
					V <= '1'; ELSE V <= '0'; -- Set overflow flag
				end if;


				--INC
				WHEN "1100" => F <= A + 1; 	

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;
				

				if (A = x"FFFF") then  
        			C <= '1';  
    			else  
        			C <= '0';  
    			end if;



				if  (A = x"7FFF") then  
        			V <= '1';  
    			else  
        			V <= '0';  
    			end if;

				--DEC
				WHEN "1101" => F <= A - 1;

				--FLAGS
				N <= F(15);

				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;
				
				if(A = x"0000") then
					C <= '1';
				else
					C <= '0';
				end if;


				if(A = x"8000") then
					V <= '1';
				else
					V <= '0';
				end if;
				

				--PASS A
				WHEN "1110" => F <= A ;

				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				--PASS B
				WHEN "1111" => F <= B;

				--FLAGS
				N <= F(15);
				if (F = x"0000") then  
        			Z <= '1';  
    			else  
        			Z <= '0';  
    			end if;

				WHEN OTHERS => F <= (OTHERS => '0');

			end CASE;
			R <= F;
		end PROCESS;	
end behavior;