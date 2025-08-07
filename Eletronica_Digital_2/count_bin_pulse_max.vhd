---------------------------------------
-- File: count_bin_pulse_max.vhd
-- Aluno: Igor da Silva
-- Contador binario com pulso de maximo
---------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY count_bin_pulse_max IS
	PORT
		(
			reset, clk	: STD_LOGIC;
			q				: OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
			max_pulse	: OUT STD_LOGIC
		);
END ENTITY;

ARCHITECTURE ifsc_v1 OF count_bin_pulse_max IS
	SIGNAL r_reg : INTEGER := 0;
BEGIN

	PROCESS(reset, clk)
	BEGIN
		IF(reset = '1') THEN
			r_reg <= 0;
		ELSIF(RISING_EDGE(clk)) THEN
			IF(r_reg = 15) THEN
				r_reg <= 0; -- RESETO a contagem
			ELSE 
				r_reg <= r_reg + 1; 
			END IF;
		END IF;	
		
	END PROCESS;
	
	q <= STD_LOGIC_VECTOR(TO_UNSIGNED(r_reg, 4));
	max_pulse <= '1' WHEN r_reg = 15 ELSE
				 '0';
END ARCHITECTURE;










