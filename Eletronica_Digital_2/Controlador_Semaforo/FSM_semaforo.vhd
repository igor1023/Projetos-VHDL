------------------------
-- FILE: FSM_semaforo.vhd
-- -- Componente
------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity FSM_semaforo is
	generic(
		APAGADO	: std_logic := '0';
		ACESO		: std_logic := '1';
		N 			: natural   := 6;
		tAm		: integer	:= 20;
		tVd1		: integer   := 60;
		tVd2		: integer	:= 40;
		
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
end entity;

architecture ifsc of FSM_semaforo is
	type state is(AM1, AM2, VD1VM2, VM1VD2, AM1VM2, VM1AM2);
	signal pr_state, nx_state	:	state;
	signal timer_sig : integer range 0 to 63;
	signal zerar_sig : std_logic;
begin

	-- Para comparar com os tempos integer
	timer_sig <= to_integer(unsigned(timer_std));

	process(reset, clk)
	begin
		if reset = '1' then
        pr_state <= AM1;
		elsif rising_edge(clk) then
			if(ativar = '1') then
				pr_state <= nx_state;
			end if;
		end if;
	end process;

	process(pr_state, timer_std)
	begin
		-- Apaga todos os LEDs por padrão
		Lam1 <= APAGADO;
		Lvm1 <= APAGADO;
		Lvd1 <= APAGADO;
		Lam2 <= APAGADO;
		Lvm2 <= APAGADO;
		Lvd2 <= APAGADO;
		semaforo_1 <= not APAGADO_SEMAFORO;
		semaforo_2 <= not APAGADO_SEMAFORO;
		
		if(pr_state /= nx_state) then
			zerar_sig <= '1';
		else zerar_sig <= '0';
		end if;
		
		case pr_state is
			
			when AM1 =>
				Lam1 <= ACESO;
				semaforo_1 <= not AMARELO;
				
				if(timer_sig = tAm) then
					nx_state <= VD1VM2;
				else
					nx_state <= AM1;
				end if;

			when AM2 =>
				Lam2 <= ACESO;
				semaforo_2 <= not AMARELO;
				
				if(timer_sig = tAm) then
					nx_state <= AM1;
				else
					nx_state <= AM2;
				end if;

			when VD1VM2 =>
				Lvd1 <= ACESO;
				Lvm2 <= ACESO;
				
				semaforo_1 <= not VERDE;
				semaforo_2 <= not VERMELHO;
				
				if(timer_sig = tVd1) then
					nx_state <= AM1VM2;
				else
					nx_state <= VD1VM2;
				end if;

			when VM1VD2 =>
				Lvm1 <= ACESO;
				Lvd2 <= ACESO;
				
				semaforo_1 <= not VERMELHO;
				semaforo_2 <= not VERDE;
				
				if(timer_sig = tVd2) then
					nx_state <= VM1AM2;
				else
					nx_state <= VM1VD2;
				end if;

			when AM1VM2 =>
				Lam1 <= ACESO;
				Lvm2 <= ACESO;
				
				semaforo_1 <= not AMARELO;
				semaforo_2 <= not VERMELHO;
				
				if(timer_sig = tAm) then
					nx_state <= VM1VD2;
				else
					nx_state <= AM1VM2;
				end if;

			when VM1AM2 =>
				Lvm1 <= ACESO;
				Lam2 <= ACESO;
				
				semaforo_1 <= not VERMELHO;
				semaforo_2 <= not AMARELO;
				
				if(timer_sig = tAm) then
					nx_state <= VD1VM2;
				else
					nx_state <= VM1AM2;
				end if;

			when others =>
				nx_state <= AM1;
		end case;
		
	end process;
	
	zerar <= zerar_sig;
end architecture;