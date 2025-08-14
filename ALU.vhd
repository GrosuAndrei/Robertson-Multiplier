
entity ALU is
	Generic( n : integer := 8);
	port(	op1, op2 : in bit_vector(n-1 downto 0);
		cmd : in bit;
		result : out bit_vector(n-1 downto 0));
end ALU;

architecture alu_activity of ALU is
	component Full_Adder is
  		port( X, Y, Cin : in bit;
 	       	sum, Cout : out bit);
	end component;

	signal C0, C1, C2, C3, C4, C5, C6, C7 : bit;
	signal temp: bit_vector(n-1 downto 0);

begin
	temp(0)<= cmd xor op2(0);
	temp(1)<= cmd xor op2(1);
	temp(2)<= cmd xor op2(2);
	temp(3)<= cmd xor op2(3);
	temp(4)<= cmd xor op2(4);
	temp(5)<= cmd xor op2(5);
	temp(6)<= cmd xor op2(6);
	temp(7)<= cmd xor op2(7);
	FA0:Full_Adder port map(X => op1(0),
				Y => temp(0), 
				Cin => cmd, 
				sum => result(0),
				Cout => C0);

	FA1:Full_Adder port map(X => op1(1),
				Y => temp(1), 
				Cin => C0, 
				sum => result(1),
				Cout => C1);

	FA2:Full_Adder port map(X => op1(2),
				Y => temp(2), 
				Cin => C1, 
				sum => result(2),
				Cout => C2);

	FA3:Full_Adder port map(X => op1(3),
				Y => temp(3), 
				Cin => C2, 
				sum => result(3),
				Cout => C3);

	FA4:Full_Adder port map(X => op1(4),
				Y => temp(4), 
				Cin => C3, 
				sum => result(4),
				Cout => C4);
	FA5:Full_Adder port map(X => op1(5),
				Y => temp(5), 
				Cin => C4, 
				sum => result(5),
				Cout => C5);
	FA6:Full_Adder port map(X => op1(6),
				Y => temp(6), 
				Cin => C5, 
				sum => result(6),
				Cout => C6);
	FA7:Full_Adder port map(X => op1(7),
				Y => temp(7), 
				Cin => C6, 
				sum => result(7),
				Cout => C7);
end;
		
		
		 
		