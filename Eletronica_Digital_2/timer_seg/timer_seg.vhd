----------------------
-- FILE: timer_seg.vhd
-- Top Level
----------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity timer_seg is
   generic (
		DEZENA  : natural := 5; 
		UNIDADE : natural := 9; 
		FCLOCK  : natural := 50000000 -- clock do FPGA
	   --FCLOCK  : natural := 5 -- para simular
	);
	port (
		CLOCK50MHz, RESET_PB  : in std_logic;
		CONTAR_SW, ZERAR_PB   : in std_logic;
		LED_1SEC		  : out std_logic;
		SSD_DEZENA    : out std_logic_vector(0 to 6);
		SSD_UNIDADE   : out std_logic_vector(0 to 6)
	);
end entity;

architecture ifsc of timer_seg is

	component bcd2ssd is
		generic (tipo : natural := 1);
		port (
			oc_zero	:	in std_logic;
			bcd_in   : 	in std_logic_vector(3 downto 0);
			ssd_out  : 	out std_logic_vector(0 to 6)
		);
	end component;

	component div_clk is
		generic (fclk : natural := 50000000);
		port (
			clk_in	:	in std_logic;
			reset		:	in std_logic;
			ena_out  : out std_logic;
			clk_out  : out std_logic
		);
	end component;
	
	component conta_bcd is
		generic (D : natural := 5; U : natural := 9; AUTO_REINICIO : integer := 0);
		port (
			clk, rst   :   in std_logic;
			enable	  :	in std_logic;
			contar     : 	in std_logic;
			zerar      :	in std_logic;
			bcd_d      : 	out std_logic_vector(3 downto 0);
			bcd_u      : 	out std_logic_vector(3 downto 0)
		);
	end component;
	
	-- Fios externos
	signal ena_seg	    :	std_logic;
	signal bcd_u_sig	 :	std_logic_vector(3 downto 0);
	signal bcd_d_sig	 :	std_logic_vector(3 downto 0);
	signal reset_sig   :	std_logic;
	signal zerar_sig   :	std_logic;
	signal led_seg_sig : std_logic;
begin
	reset_sig <= not RESET_PB;    -- para utilizar como botao, um clique leva para '0'
	zerar_sig <= not ZERAR_PB;		-- quando soltar vai para '1' => por isso invertemos
	LED_1SEC  <= not led_seg_sig;									
										
	-- instanciando componentes
	U1 : div_clk
		generic map (fclk => FCLOCK)
		port map (
			clk_in  => CLOCK50MHz,
			ena_out => ena_seg,
			clk_out => led_seg_sig,
			reset   => reset_sig
		);
		
	U2 : conta_bcd
		generic map(D => DEZENA, U => UNIDADE, AUTO_REINICIO => 0)
		port map(
			clk    => CLOCK50MHz,
			rst    => reset_sig,
			enable => ena_seg,
			contar => CONTAR_SW,
			zerar  => zerar_sig,
			bcd_d  => bcd_d_sig,
			bcd_u  => bcd_u_sig
		);
		
	U3 : bcd2ssd -- UNIDADE
		generic map(tipo => 0)
		port map(
			oc_zero => '0',
			bcd_in => bcd_u_sig, 
			ssd_out => SSD_UNIDADE
		);
		
	U4 : bcd2ssd -- DEZENA
		generic map(tipo => 0)
		port map (
			oc_zero => '1',
			bcd_in => bcd_d_sig, 
			ssd_out => SSD_DEZENA
		);
		
end architecture;