----------------------
-- FILE: timer_sec.vhd
-- Componente
----------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity timer_sec is
   generic (
		MAX : natural := 60;  -- tempo maximo do verde
		N   : natural := 6 -- tamanho de bits necessario para MAX => N => ceil(log2(MAX))
	);
	port (
		clk, rst              : in std_logic;
		enable, contar, zerar :	in std_logic;
		timer		          	 :	out std_logic_vector(N - 1 downto 0)
	);
end entity;

architecture ifsc of timer_sec is
	signal r_reg, r_next	:	unsigned(N-1 downto 0);
begin

	-- register
	process(clk, rst)
	begin
		if(rst = '1') then  
			r_reg  <= (others => '0');
		elsif(rising_edge(clk)) then
			r_reg <= r_next;
		end if;	
	end process;
	
	-- next-state logic
	-- vai incrementar quando tiver habilitado para contarEe nao tiver atingido limite
	-- vai zerar quanto atingir o limite OU zerar estiver ativado
	r_next <= r_reg + 1 when enable = '1' and contar = '1' and zerar = '0' and (r_reg /= MAX)
		      else (others => '0') when zerar = '1' or r_reg = MAX
			  else r_reg;
	
	-- output logic
	timer <= std_logic_vector(r_reg);
end architecture;