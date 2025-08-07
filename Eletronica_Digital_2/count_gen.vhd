---------------------------------------
-- FILE : count_gen.vhd
-- Aluno: Igor da Silva
-- Contador generico de 0 a 9999... (N)
---------------------------------------

LIBRARY IEEE;
LIBRARY WORK;

USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE WORK.ifsc_pkg.ALL;

ENTITY count_gen IS
	GENERIC
		(
			n : NATURAL := 3 -- conta ate 999
		);
	PORT
		(
			reset, clk, enable	:	STD_LOGIC;
			bcd	:	OUT	bcd_digits(N-1 DOWNTO 0)
		);
END ENTITY;

ARCHITECTURE ifsc OF count_gen IS
	SIGNAL count_reg : bcd_digits(N-1 DOWNTO 0);
	SIGNAL count_next : bcd_digits(N-1 DOWNTO 0);
BEGIN

	-- register
	PROCESS(clk, reset)
	BEGIN
		IF(reset = '1') THEN
			count_reg <= (OTHERS => (OTHERS => '0'));
		ELSIF(RISING_EDGE(clk)) THEN
			IF(enable = '1') THEN
				count_reg <= count_next;
			END IF;
		END IF;
	END PROCESS;
	
	-- next-state logic
	PROCESS(count_reg)
		VARIABLE count_aux	:	bcd_digits(N-1 DOWNTO 0);
		VARIABLE vai_um : STD_LOGIC;
	BEGIN
		vai_um := '1';
	-- inicio com '1' para forçar incremento no LOOP;
	-- Apos reset, tudo eh zerado, entao com certeza
	-- a unidade deve ser incrementada.
	
	-- Tendo em vista que inicializei "count_aux" como (N-1 DOWNTO 0),
	-- count_max(N-1) sera a casa de maior valor, tipo o bit mais significativo.
	-- Logicamente, por conseguinte, a unidade deste "count_aux" sera o count_aux(0).
	-- Portanto, o LOOP abaixo inicia da unidade (0) ate a maior casa (N-1).
		FOR i IN 0 TO (N - 1) LOOP
			IF(vai_um = '1') THEN -- Aqui eu me pergunto se devo somar ou zerar?
				IF(count_reg(i) = TO_UNSIGNED(9, 4)) THEN -- utilizei a tabela do professor
					count_aux(i) := (OTHERS => '0');	  -- Converto 9 (INTEGER) para UNSIGNED 
				ELSE 
					count_aux(i) := count_reg(i) + 1;
					vai_um := '0';
				END IF;
			ELSE 
				count_aux(i) := count_reg(i); 
				-- se "vai_um" NAO for '1', entao mantenho o valor atual.
				-- mesma logica que utilizei no contador BCD de 0 a 999 no AE2
			END IF;
		END LOOP;
		count_next <= count_aux;
	END PROCESS;
	
	-- output logic
	bcd <= count_reg;
	
END ARCHITECTURE;