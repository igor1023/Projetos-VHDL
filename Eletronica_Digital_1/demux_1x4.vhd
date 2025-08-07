------------------------------
-- FILE: demux_1x4.vhd
-- Aluno: Igor da Silva
-- Demultiplexador de 1 para 4
------------------------------

ENTITY demux_1x4 IS
	PORT
		(
			x		 : IN BIT;
			enable : BIT; --Se estiver em 0, as saidas devem ser '0'
			a	   : IN BIT_VECTOR (1 DOWNTO 0); --Selecao
			y		: OUT BIT_VECTOR (3 DOWNTO 0)
		);
END demux_1x4;

ARCHITECTURE logica_pura OF demux_1x4 IS -- arquitetura com LOGICA PURA
BEGIN
	
	y(0) <= x AND (NOT a(1)) AND (NOT a(0)) AND enable;
	y(1) <= x AND (NOT a(1)) AND a(0) AND enable;
	y(2) <= x AND a(1) AND (NOT a(0)) AND enable;
	y(3) <= x AND a(1) AND a(0) AND enable;
	
END logica_pura;

ARCHITECTURE when_else OF demux_1x4 IS -- arquitetura com WHEN ELSE
BEGIN

	y(0) <= x WHEN (a = "00" AND enable = '1') ELSE '0';
	y(1) <= x WHEN (a = "01" AND enable = '1') ELSE '0';
	y(2) <= x WHEN (a = "10" AND enable = '1') ELSE '0';
	y(3) <= x WHEN (a = "11" AND enable = '1') ELSE '0';
		  
END when_else;

ARCHITECTURE with_select OF demux_1x4 IS --arquitetura com WITH SELECT
BEGIN

	WITH a SELECT
		y(0) <= x WHEN "00",
				'0' WHEN OTHERS;
	WITH a SELECT
		y(1) <= x WHEN "01",
				'0' WHEN OTHERS;
				
	WITH a SELECT
		y(2) <= x WHEN "10",
				'0' WHEN OTHERS;
	WITH a SELECT
		y(3) <= x WHEN "11",
				'0' WHEN OTHERS;
			
END with_select;                                                                                                                                                                                                                                                                                                                                  


CONFIGURATION select_architecture OF demux_1x4 IS

-- FOR logica_pura END FOR;
 FOR when_else END FOR;
-- FOR with_select END FOR;

END CONFIGURATION;
















