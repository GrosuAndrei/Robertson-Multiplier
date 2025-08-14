
entity Registru_shiftare IS
	GENERIC( n : integer  := 8);
	Port(	clk, rst : in bit;
		write_en, shift_en : in bit;
		bit7_shift : in bit;
		data_in : in bit_vector(n-1 downto 0);
		bit0_shift : out bit;
		read_data : out bit_vector(n-1 downto 0));
end Registru_shiftare;

architecture reg_activity of Registru_shiftare IS
begin

process(clk, rst, write_en, data_in, shift_en, bit7_shift)
	variable reg_data : bit_vector(n-1 downto 0);
begin
	if rst = '1' then
		for i in 0 to n-1 loop
			reg_data(i) := '0';
		end loop;
	elsif rst = '0' then 
		if write_en = '1' and clk'EVENT and clk'LAST_VALUE='0' then
			reg_data := data_in;
		elsif shift_en = '1' and clk'EVENT and clk'LAST_VALUE='0' then
			reg_data(n-2 downto 0) := reg_data(n-1 downto 1);
			reg_data(n-1) := bit7_shift;
		end if;
	end if;
bit0_shift <= reg_data(0) after 5 ns;
read_data <= reg_data after 5 ns;
end process;
end; 