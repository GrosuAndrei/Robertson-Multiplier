entity Multiplier_t is
	generic( n : integer := 8);
end Multiplier_t;

architecture Robertson_test of Multiplier_t is
	component Multiplier is
	Generic( n : integer := 8);
	port(	clk, rst : in bit;
		x,y : in bit_vector(n-1 downto 0);
		produs : out bit_vector(2*n-1 downto 0));
	end component;
	
	signal clk_s, rst_s : bit;
	signal x_s, y_s : bit_vector(n-1 downto 0);
	signal produs_s : bit_vector(2*n-1 downto 0);

begin 
	Multiplier_test : Multiplier port map( 	clk => clk_s,
						rst => rst_s,
						x => x_s,
						y => y_s,
						produs => produs_s);
clk_s <= not clk_s after 50 ns;
process
begin
	rst_s <= '1';
	wait for 100 ns;
	rst_s <= '0';
	x_s <= x"03";
	y_s <= x"0D";
	wait for 10000 ns;
	wait;
end process;
end Robertson_test;