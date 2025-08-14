entity Multiplier is
	Generic( n : integer := 8);
	port(	clk, rst : in bit;
		x,y : in bit_vector(n-1 downto 0);
		produs : out bit_vector(2*n-1 downto 0));
end Multiplier;

architecture Robertson of Multiplier is
	component ALU is
	Generic( n : integer := 8);
	port(	op1, op2 : in bit_vector(n-1 downto 0);
		cmd : in bit;
		result : out bit_vector(n-1 downto 0));
	end component;
	
	signal op1, op2, result : bit_vector(n-1 downto 0);
	signal cmd : bit;

	component Registru_shiftare is
		Generic(n : integer := 8);
		port( 	write_en, shift_en : in bit;
			clk, rst : in bit;
			bit7_shift : in bit;
			data_in : in bit_vector(n-1 downto 0);
			bit0_shift : out bit;
			read_data : out bit_vector(n-1 downto 0));
	end component;
	
	signal A_write_en_s, A_shift_en_s, A_bit7_shift_s, A_bit0_shift_s : bit := '0';
	signal A_data_in_s, A_read_data_s : bit_vector(n-1 downto 0);

	signal Q_write_en_s, Q_shift_en_s, Q_bit7_shift_s, Q_bit0_shift_s : bit := '0';
	signal Q_data_in_s, Q_read_data_s : bit_vector(n-1 downto 0);
	
	signal M_write_en_s, M_shift_en_s, M_bit7_shift_s, M_bit0_shift_s : bit := '0';
	signal M_data_in_s, M_read_data_s : bit_vector(n-1 downto 0);	

	component ControlUnit is
	port( 	clk, rst, start : in bit;
		Q_0 : in bit;
		command : out bit_vector(6 downto 0));
	end component;

	signal start, Q_0 : bit;
	signal command : bit_vector(6 downto 0);
	signal flag : bit;
	
begin 
	Robertson_alu : ALU port map(	op1 => A_read_data_s,
					op2 => M_read_data_s,
					cmd => command(4),	
					result => result);
	
	Mul_A_reg: Registru_shiftare port map(write_en => command(2),
						 clk => clk,
						 rst => rst,
						 shift_en => command(3),
						 bit7_shift => flag,
						 data_in => result, 
						 read_data => A_read_data_s,
						 bit0_shift=> A_bit0_shift_s);

	Mul_Q_reg: Registru_shiftare port map(write_en => command(1),
						 clk => clk,
						 rst => rst,
						 shift_en => command(3),
						 bit7_shift => A_bit0_shift_s,
						 data_in => y, 
						 read_data => Q_read_data_s,
						 bit0_shift=> Q_bit0_shift_s);

	Mul_M_reg: Registru_shiftare port map(write_en => command(0),
						 clk => clk,
						 rst => rst,
						 shift_en => '0',
						 bit7_shift => '0',
						 data_in => x, 
						 read_data => M_read_data_s,
						 bit0_shift=> M_bit0_shift_s);

	Mul_CU : ControlUnit port map(	clk => clk,
					rst => rst,
					start => '1',
					Q_0 => Q_0,
					command => command);
Q_0<=Q_read_data_s(0);
flag <= (Q_read_data_s(0) and M_read_data_s(n-1)) or flag;
produs(2*n-1 downto n) <= A_read_data_s;
produs(n-1 downto 0) <= Q_read_data_s;


end;
	