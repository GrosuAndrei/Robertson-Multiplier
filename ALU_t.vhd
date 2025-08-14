entity ALU_t is
	generic( n: integer := 8);
end ALU_t;

architecture alu_t of ALU_t is
	component ALU is
	Generic( n : integer := 8);
	port(op1, op2 : in bit_vector(n-1 downto 0);
		cmd : in bit;
		result : out bit_vector(n-1 downto 0));
	end component;
	signal op1_s, op2_s, result_s : bit_vector(n-1 downto 0);
	signal cmd_s : bit;
begin
	alu_test: ALU port map(	op1 => op1_s,
				op2 => op2_s,
				cmd => cmd_s,
				result => result_s);
process
begin
	op1_s <= x"14";
	op2_s <= x"43";
	wait for 50 ns;	
	cmd_s <= '0';
	wait for 50 ns;	
	cmd_s <= '1';
end process;
end alu_t;