------------------------------
-- FILE: multiplicador.vhd
-- Aluno: Igor da Silva
-- Circuito multiplicador
------------------------------

library ieee;
use ieee.numeric_std.all;

entity multiplicador is
	port ( 
		a, b : in unsigned (3 downto 0); 
		s : out unsigned (7 downto  0)
	);
end entity;

architecture ifsc of multiplicador is
begin
	s <=  a * b;
end architecture;