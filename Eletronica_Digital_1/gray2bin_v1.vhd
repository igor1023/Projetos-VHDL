---------------------------------
-- File: gray2bin.vhd
-- Aluno: Igor da Silva
-- Conversor de gray para binario
---------------------------------

entity gray2bin_v1 is
	generic
	(
		LEN	: natural := 4
	);
	
	port
	(
		g : in bit_vector(LEN - 1 downto 0);
		b : buffer bit_vector(LEN - 1 downto 0)
	);
end entity;

architecture ifsc_v1 of gray2bin_v1 is
begin

L1: for i in 0 to LEN - 2 generate
		b(i) <= g(i) xor b(i+1);
	end generate;
	
	b(LEN - 1) <= g(LEN - 1);
	
end architecture;