--------------------
-- FILE: div_clk.vhd
-- Componente
--------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity div_clk is
	generic (
		--fclk : natural := 50000000 -- clock do FPGA (50 MHz)
		fclk : natural := 5 -- para simular
	);
	
	port (
		clk_in	:	in std_logic;
		reset		:	in std_logic;
		ena_out  : out std_logic; -- Para outro circuito (1 Hz)
		clk_out  : out std_logic  -- para um LED (meio segundo em zero e meio segundo em um)
	);
end entity;

architecture ifsc of div_clk is
	-- cnt_fclks para marcar quantidade de clocks
	signal cnt_flck_reg, cnt_fclk_next : integer range 0 to fclk;
	signal ena_out_sig, clk_out_sig    : std_logic;
begin
	-- register
	process(reset, clk_in)
	begin
		if(reset = '1') then
			cnt_flck_reg <= 0;
		elsif(rising_edge(clk_in)) then
			cnt_flck_reg <= cnt_fclk_next;
		end if;
	end process;
	
	-- next-state logic
	cnt_fclk_next <= cnt_flck_reg + 1 when (cnt_flck_reg /= fclk) else 0;
	clk_out_sig <= '0' when (cnt_flck_reg <= fclk / 2) else '1';
	ena_out_sig <= '1' when (cnt_flck_reg = fclk) else '0';
	
	-- output logic
	ena_out <= ena_out_sig;
	clk_out <= clk_out_sig;
end architecture;