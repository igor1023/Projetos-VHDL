---------------------------------
-- bin2ssd_v2.vhd
-- Aluno: Igor da Silva
-- Conversor de binario para SSD
---------------------------------

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY bin2ssd_v2 IS
PORT
	(
		e   : IN STD_logic_vector(3 DOWNTO 0);
		ssd : OUT STD_logic_vector(6 DOWNTO 0)
	);
END bin2ssd_v2;

ARCHITECTURE v_when_else OF bin2ssd_v2 IS
BEGIN
	ssd <=
		"1111110" WHEN e = "0000" ELSE -- 0
		"0110000" WHEN e = "0001" ELSE -- 1
		"1101101" WHEN e = "0010" ELSE -- 2
		"1111001" WHEN e = "0011" ELSE -- 3
		"0110011" WHEN e = "0100" ELSE -- 4
		"1011011" WHEN e = "0101" ELSE -- 5
		"1011111" WHEN e = "0110" ELSE -- 6
		"1110000" WHEN e = "0111" ELSE -- 7
		"1111111" WHEN e = "1000" ELSE -- 8
		"1111011" WHEN e = "1001" ELSE -- 9
		"ZZZZZZZ";
END v_when_else;

ARCHITECTURE v_with_select OF bin2ssd_v2 IS
BEGIN
	WITH e SELECT
		ssd <= 
		"1111110" WHEN "0000", -- 0
		"0110000" WHEN "0001", -- 1
		"1101101" WHEN "0010", -- 2
		"1111001" WHEN "0011", -- 3
		"0110011" WHEN "0100", -- 4
		"1011011" WHEN "0101", -- 5
		"1011111" WHEN "0110", -- 6
		"1110000" WHEN "0111", -- 7
		"1111111" WHEN "1000", -- 8
		"1111011" WHEN "1001", -- 9
		"ZZZZZZZ" WHEN OTHERS;
		
END v_with_select;

ARCHITECTURE v_with_select_integer OF bin2ssd_v2 IS
	SIGNAL bin_int : INTEGER range 0 TO 15;
BEGIN

	bin_int <= TO_INTEGER(UNSIGNED(e));
	
	WITH bin_int SELECT
		ssd <= 
		"1111110" WHEN 0,
		"0110000" WHEN 1,
		"1101101" WHEN 2,
		"1111001" WHEN 3,
		"0110011" WHEN 4,
		"1011011" WHEN 5,
		"1011111" WHEN 6,
		"1110000" WHEN 7,
		"1111111" WHEN 8,
		"1111011" WHEN 9,
		"ZZZZZZZ" WHEN OTHERS;
		
END v_with_select_integer;

CONFIGURATION cfg_ifsc OF bin2ssd_v2 IS
	FOR v_when_else END FOR;
	--FOR v_with_select END FOR;
	--FOR v_with_select_integer END FOR;
END CONFIGURATION;