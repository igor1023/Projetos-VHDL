----------------------------------
-- File: BCD_0_to_999.vhd
-- Aluno: Igor da Silva
-- Contador de 000 a 999 - BCD
----------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY BCD_0_to_999 IS
	PORT
		(
			reset, clk, enable	    : STD_LOGIC;
			unidade, dezena, centena : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
		);
END ENTITY;

ARCHITECTURE ifsc OF BCD_0_to_999 IS
	SIGNAL u_reg, d_reg, c_reg     :	UNSIGNED(3 DOWNTO 0);
	SIGNAL u_next, d_next, c_next	 : UNSIGNED(3 DOWNTO 0);
BEGIN

	-- register
	PROCESS(reset, clk)
	BEGIN
	
		IF(reset = '1') THEN  
			u_reg  <= (OTHERS => '0');
			d_reg  <= (OTHERS => '0');
			c_reg  <= (OTHERS => '0');
		ELSIF(RISING_EDGE(clk)) THEN
			IF (enable = '1') THEN
				u_reg <= u_next;
				d_reg <= d_next;
				c_reg <= c_next;
			END IF;	
		END IF;	
	END PROCESS;
	
	-- next-state logic	
	u_next <= (u_reg + 1) WHEN u_reg /= "1001" ELSE 
			  (OTHERS => '0');		

	d_next <= (d_reg + 1) WHEN (d_reg /= "1001" AND u_reg = "1001") ELSE 
	          (OTHERS => '0') WHEN u_reg = "1001" ELSE
		      d_reg;																	 
		
	c_next <= (c_reg + 1) WHEN (c_reg /= "1001" AND d_reg = "1001" AND u_reg = "1001") ELSE
			  (OTHERS => '0') WHEN d_reg = "1001" AND u_reg = "1001" ELSE 
			  c_reg;
	
	-- output logic
	unidade <= STD_LOGIC_VECTOR(u_reg);
	dezena <= STD_LOGIC_VECTOR(d_reg);
	centena <= STD_LOGIC_VECTOR(c_reg);
	
END ARCHITECTURE;