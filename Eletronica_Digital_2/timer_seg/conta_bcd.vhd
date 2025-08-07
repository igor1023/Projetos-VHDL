----------------------
-- FILE: conta_bcd.vhd
-- Componente
----------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity conta_bcd is
   generic (
		AUTO_REINICIO : integer := 0;
		D : integer := 5; 
		U : integer := 9; 
		N : integer	:=	4 -- tamanho de bits necessario
	);
	port (
		clk, rst, enable  :  in std_logic;
		contar, zerar     : 	in std_logic;
		bcd_d, bcd_u    	: 	out std_logic_vector(N - 1 downto 0)
	);
end entity;

architecture ifsc of conta_bcd is
	signal u_reg, u_next	:	integer range 0 to 9;
	signal d_reg, d_next	:	integer range 0 to 9;	
begin
	-- Conta ate DU e reinicia contagem
	REINICIO: if(AUTO_REINICIO = 1) generate
			
			-- register
			process(clk, rst)
			begin
				if(rst = '1') then  
					u_reg  <= 0;
					d_reg  <= 0;
				elsif(rising_edge(clk)) then
					u_reg <= u_next;
					d_reg <= d_next;
				end if;	
			end process;
			
			-- next-state logic
			u_next <= u_reg + 1 when
						 ((u_reg /= to_unsigned(9, N) and d_reg /= to_unsigned(D, N) and contar = '1' and enable = '1' and zerar = '0') or
						 (u_reg /= to_unsigned(U, N) and d_reg = to_unsigned(D, N) and contar = '1' and enable = '1' and zerar = '0'))
						 else 0 when
						 ((zerar = '1') or 
						 (u_reg = to_unsigned(9, N) and contar = '1' and enable = '1' and zerar = '0') or
						 (u_reg = U and d_reg = D and contar = '1' and enable = '1' and zerar = '0'))
						 else u_reg;
						 
			d_next <= d_reg + 1 when
						 (u_reg = to_unsigned(9, N) and d_reg /= to_unsigned(D, N) and contar = '1' and enable = '1' and zerar = '0')
						 else 0 when
						 ((zerar = '1') or
						 (d_reg = to_unsigned(D, N) and u_reg = to_unsigned(U, N) and contar = '1' and enable = '1' and zerar = '0'))
						 else d_reg;
		end generate;
		
	-- Conta ate DU e fica neste valor
	PAUSA: if(AUTO_REINICIO = 0) generate
			
			-- register
			process(clk, rst) 
			begin
				if(rst = '1') then  
					u_reg  <= 0;
					d_reg  <= 0;
				elsif(rising_edge(clk)) then
					u_reg <= u_next;
					d_reg <= d_next;
				end if;	
			end process;
			
			-- next-state logic
			u_next <= u_reg + 1 when
						 contar = '1' and enable = '1' and zerar = '0' and 
						 ((d_reg < to_unsigned(D, N)) or 
						 (d_reg = to_unsigned(D, N) and u_reg < to_unsigned(U, N))) and 
						 u_reg < to_unsigned(9, N)
						 else 0 when
						 (zerar = '1') or 
						 (contar = '1' and enable = '1' and zerar = '0' and 
						 u_reg = to_unsigned(9, N) and d_reg < to_unsigned(D, N))
						 else U when
						 contar = '1' and enable = '1' and zerar = '0' and 
						 u_reg = to_unsigned(U, N) and d_reg = to_unsigned(D, N)
						 else u_reg;
						 
			d_next <= d_reg + 1 when
						 (u_reg = to_unsigned(9, N) and d_reg /= to_unsigned(D, N) and contar = '1' and enable = '1' and zerar = '0')
						 else 0 when (zerar = '1')
						 else D when (u_reg = U and d_reg = D and contar = '1' and enable = '1' and zerar = '0')
						 else d_reg;
		end generate;
		
	-- output logic
	bcd_u <= std_logic_vector(to_unsigned(u_reg, N)); 
   bcd_d <= std_logic_vector(to_unsigned(d_reg, N));
	
end architecture;