------------------------------
-- FILE: mux_4x1.vhd
-- Aluno: Igor da Silva
-- Multiplexador de 4 para 1
------------------------------

entity mux4x1 is
	port
	(
	   X	: in  bit_vector (3 downto 0);
	   Sel  : in bit_vector (1 downto 0);
	   Y    : out bit

		-- Quando X é declarado como bit_vector (3 downto 0)
		-- ordem dos bits | X(3) | X(2) | X(1) | X(0) |
		-- X(0) é o bit mais a direita do vetor X, X(3) é o bit mais a esquerda do vetor X.

		-- X: in  bit_vector (0 to 3);
		-- Se X é declarado como bit_vector (0 to 3)
		-- ordem dos bits | X(0) | X(1) | X(2) | X(3) |
		-- X(3) é o bit mais a direita do vetor X, X(0) é o bit mais a esquerda do vetor X.

	);
end entity;

-- Implementação com lógica pura
architecture v_logica_pura of mux4x1 is
begin
 Y <= (X(0) and (not Sel(1)) and (not Sel(0))) or
      (X(1) and (not Sel(1)) and Sel(0)) or
      (X(2) and Sel(1) and not Sel(0)) or
      (X(3) and Sel(1) and Sel(0));
end architecture;

-- Implementação com WHEN ELSE
architecture v_WHEN_ELSE of mux4x1 is
begin
 Y <= X(0) when Sel = "00" else
      X(1) when Sel = "01" else
      X(2) when Sel = "10" else
      X(3);
end architecture;

-- Implementação com WITH SELECT
architecture v_WITH_SELECT of mux4x1 is
begin
 with Sel select
 Y <= X(0) when "00",    -- note o uso da ,
      X(1) when "01",
      X(2) when "10",
      X(3) when others;  -- note o uso de others, para todos os demais valores.  
                         -- Não pode ser substituido por "11" mesmo que o signal seja bit_vector.
end architecture;

-- Design Unit que associa a architecture com a entity
configuration cfg_ifsc of mux4x1 is
	for v_logica_pura end for;
--	for v_WHEN_ELSE end for;
--	for v_WITH_SELECT end for;
end configuration;