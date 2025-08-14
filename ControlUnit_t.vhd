entity ControlUnit_t is
end ControlUnit_t;

architecture CU_t of ControlUnit_t is
	component ControlUnit is
	port( 	clk, rst : in bit;
		Q_0 : in bit;
		command : out bit_vector(6 downto 0));
	end component;
	signal clk_s, rst_s, Q_0_s : bit;
	signal command_s : bit_vector( 6 downto 0);
begin
	CU_test : ControlUnit port map(	clk => clk_s,
					rst => rst_s,
					Q_0 => Q_0_s,
					command => command_s);
clk_s <= not clk_s after 50 ns;
process
begin
	Q_0_s <= '0';
	wait for 200 ns;
	Q_0_s <= '1';
	wait for 2600 ns;
end process;
end CU_t;
