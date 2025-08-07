----------------------
-- FILE: bcd2ssd.vhd
-- Componente
----------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bcd2ssd is
	-- tipo = 0 => display ANODO COMUM
	-- tipo = 1 => display CATODO COMUM
   generic (tipo : natural := 1);
	port (
		oc_zero	 :	  in std_logic;
		bcd_in    :   in std_logic_vector(3 downto 0);
		ssd_out   :   out std_logic_vector(0 to 6)
	);
end entity;

architecture ifsc of bcd2ssd is
	signal bcd_sig	:	std_logic_vector(0 to 6);
	-- 0 to 6 => orgem dos segmentos: abcdefg
begin
		bcd_sig  <= "1111110" when bcd_in = "0000" else -- 0
						"0110000" when bcd_in = "0001" else -- 1
						"1101101" when bcd_in = "0010" else -- 2
						"1111001" when bcd_in = "0011" else -- 3
						"0110011" when bcd_in = "0100" else -- 4
				      "1011011" when bcd_in = "0101" else -- 5
						"1011111" when bcd_in = "0110" else -- 6
						"1110000" when bcd_in = "0111" else -- 7
						"1111111" when bcd_in = "1000" else -- 8
                  "1111011" when bcd_in = "1001" else -- 9
						(others => '0'); -- dado invalido	
	
	ssd_out <= (others => '0') when (oc_zero = '1' and bcd_in = "0000" and tipo = 1) else
			     (others => '1') when (oc_zero = '1' and bcd_in = "0000" and tipo = 0) else
				  bcd_sig when tipo = 1 else
				  not bcd_sig; -- tipo = 0
	
end architecture;