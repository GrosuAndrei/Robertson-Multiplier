entity Registru_t is
	generic( n: integer := 8);
end Registru_t;

architecture r_t of Registru_t is
	component Registru_shiftare is
		Generic(n : integer := 8);
		port( 	write_en, shift_en : in bit;
			clk, rst : in bit;
			bit7_shift : in bit;
			data_in : in bit_vector(n-1 downto 0);
			bit0_shift : out bit;
			read_data : out bit_vector(n-1 downto 0));
	end component;
	signal write_en_s, shift_en_s, bit7_shift_s, bit0_shift_s, clk_s, rst_s : bit := '0';
	signal data_in_s, read_data_s : bit_vector(n-1 downto 0);

	signal write_en_1_s, shift_en_1_s, bit0_shift_1_s : bit := '0';
	signal data_in_1_s, read_data_1_s : bit_vector(n-1 downto 0);
begin
	reg_shift: Registru_shiftare port map(	write_en => write_en_s,
						clk => clk_s,
						rst => rst_s,
						shift_en => shift_en_s,
						bit7_shift => bit7_shift_s,
						data_in => data_in_s, 
						read_data => read_data_s,
						bit0_shift=> bit0_shift_s);  

	reg_1_shift: Registru_shiftare port map(write_en => write_en_1_s,
						clk => clk_s,
						rst => rst_s,
						shift_en => shift_en_1_s,
						bit7_shift => bit0_shift_s,
						data_in => data_in_1_s, 
						read_data => read_data_1_s,
						bit0_shift=> bit0_shift_1_s);
clk_s <= not clk_s after 50 ns;
process
begin
	wait;
end process;
end r_t;