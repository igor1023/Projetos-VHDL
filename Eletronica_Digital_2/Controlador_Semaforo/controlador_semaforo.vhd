---------------------------------
-- FILE: controlador_semaforo.vhd
-- Alunos: Gustavo Briance, Igor da Silva e Tiago Morandi
-- Turma: 129003 - Eletronica Digital
-- Arquivo TOP-LEVEL
---------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity controlador_semaforo is
	generic (
		tAMG 			: natural := 5; 
		tVD1G 		: natural := 15; 
		tVD2G 		: natural := 10; 
		Nbits_timer : natural := 6; 
		FCLK        : natural := 50000000; 
		--FCLK     : natural := 5; -- para simulacao 
		Nbits_clk   : natural := 6
	);
	port (
		CLK50MHz  : in std_logic;
		RESET_PB  : in std_logic;	
		ATIVAR_SW : in std_logic;
		CONTAR_SW : in std_logic;
		LED_1sec	 : out std_logic;
		vm1_LED, vd1_LED, am1_LED, vm2_LED, vd2_LED, am2_LED : out std_logic;
		semaforo1, semaforo2 : out std_logic_vector(0 to 6)
	);
end entity;

architecture equipe_E1 of controlador_semaforo is
	-- Sinais internos: timer_std, zerar_cnt, ena_1sec, etc.
	signal ena_1sec  : std_logic;
	signal zerar_cnt, zerar_sig   : std_logic;
	signal reset_sig, led_seg_sig : std_logic;
	signal timer_std_sig	: std_logic_vector(Nbits_clk - 1 downto 0);
	
	-- Declaração dos componentes usados
	component div_clk is
		generic (
			fclk : natural := 50000000 -- clock do FPGA (50 MHz)
		);
		
		port (
			clk_in	:	in std_logic;
			reset		:	in std_logic;
			ena_out  : out std_logic; -- para outro circuito (1 Hz)
			clk_out  : out std_logic  -- para um LED (meio segundo em zero e meio segundo em um)
		);
	end component;

	-- declaracao do contador
	component timer_sec is
		generic (
			MAX : natural := 30;  -- tempo maximo do verde
			N   : integer := 6 -- tamanho de bits necessario para MAX => N => ceil(log2(MAX))
		);
		port (
			clk, rst, enable  :  in std_logic;
			contar, zerar     : 	in std_logic;
			timer			    	: 	out std_logic_vector(N - 1 downto 0)
		);
	end component;
	
	-- declaracao do FSM_semaforo
	component FSM_semaforo is
		generic(
			APAGADO	:	std_logic := '0';
			ACESO		:	std_logic := '1';
			N 			: natural    := 6;
			tAm		:	integer	 := 5;
			tVd1		:	integer   := 20;
			tVd2		:	integer	 := 15;
			APAGADO_SEMAFORO : std_logic_vector(0 to 6) := "0000000";
			AMARELO  : std_logic_vector(0 to 6) := "0110011"; -- Y = YELLOW
			VERMELHO : std_logic_vector(0 to 6) := "0010101"; -- r = RED
			VERDE    : std_logic_vector(0 to 6) := "1011111"  -- G = GREN 
		);
		port(
			clk, reset, ativar :	in std_logic;
			timer_std : in std_logic_vector(N-1 downto 0);
			Lam1, Lvm1, Lvd1	 :	out std_logic; -- LEDs semaforo 1
			Lam2, Lvm2, Lvd2	 :	out std_logic; -- LEDs semaforo 2
			
			-- saida Mealy para zerar contador ao trocar de estado
			zerar					      : out std_logic;
			semaforo_1, semaforo_2	: out std_logic_vector(0 to 6)
		);
	end component;

begin
	-- Os botoes do FPGA DE2-115 ficam em '1' quanto solto
	-- e '0'quanto pressionados, entao invertemos
	reset_sig <= not RESET_PB;
	LED_1sec <= not led_seg_sig;

    -- Instância do divisor de clock
	 U1: div_clk 
		generic map(fclk => FCLK)
		port map (
			clk_in => CLK50MHz,
			ena_out => ena_1sec, -- ena_out do div_clk eh conectado no ena_1sec
			clk_out => led_seg_sig,
			reset => reset_sig			
		);
	 
    -- Instância do timer binario de 1 sec
	 U2: timer_sec
		generic map(MAX => 60, N => 6)
		port map(
			clk => CLK50MHz,
			contar => CONTAR_SW,
			enable => ena_1sec,
			rst => reset_sig,
			zerar => zerar_cnt,
			timer => timer_std_sig
		);
	 
    -- Instância da FSM do semaforo 
	 U3: FSM_semaforo
		generic map(
			tAm => tAMG,
			tVd1 => tVD1G,
			tVd2 => tVD2G
		)
		port map(
			clk => CLK50MHz,
			reset => reset_sig,
			ativar => ATIVAR_SW,
			timer_std => timer_std_sig,
			zerar => zerar_cnt,
			Lam1 => am1_LED,
			Lam2 => am2_LED,
			Lvd1 => vd1_LED,
			Lvd2 => vd2_LED,
			Lvm1 => vm1_LED,
			Lvm2 => vm2_LED,
			semaforo_1 => semaforo1,
			semaforo_2 => semaforo2
		);
	 
end architecture;