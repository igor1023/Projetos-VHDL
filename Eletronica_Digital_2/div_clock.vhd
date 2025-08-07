---------------------------------------
-- FILE : div_clock.vhd
-- Aluno: Igor da Silva
-- Divisor de clock: 50 para 1
---------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY div_clock IS
	GENERIC 	
		(
			n_bits	:	NATURAL	:= 6;
			fclock	: INTEGER	:= 50
		);
		
	PORT
		(
			clk, reset:	IN STD_LOGIC;
			clk_out	:	OUT	STD_LOGIC
		);
END ENTITY;

ARCHITECTURE ifsc OF div_clock IS
	SIGNAL r_reg	:	UNSIGNED(n_bits - 1 DOWNTO 0);
	SIGNAL r_next	:	UNSIGNED(n_bits - 1 DOWNTO 0);
BEGIN

	-- register
	PROCESS(clk, reset)
	BEGIN
		IF(reset = '1') THEN
			r_reg <= (OTHERS => '0');
		ELSIF(RISING_EDGE(clk)) THEN
			r_reg <= r_next;
		END IF;
	END PROCESS;
		
	-- next-state logic
	r_next <= (OTHERS => '0') WHEN r_reg = (fclock - 1) ELSE
			  r_reg + 1;
		
	-- output logic
	clk_out <= '1' WHEN r_reg < (fclock / 2) ELSE
			   '0';

END ifsc;