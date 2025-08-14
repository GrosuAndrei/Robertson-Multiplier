entity ControlUnit is
	port( 	clk, rst, start : in bit;
		Q_0 : in bit;
		command : out bit_vector(6 downto 0));
end ControlUnit;

architecture CU_activity of ControlUnit is
	type stari is (Idle, Input_M, Input_Q, Test1, Add, Rshift_A, Rshift_Q, Test2, Correct, Shift_aritm_A, Shift_aritm_Q, Output_A, Output_M);
	signal afisare_stare : stari;
begin

process( clk, rst, Q_0)
	variable count, aux_count : bit_vector(2 downto 0);
	variable stare : stari := Idle;
	variable temp_bit : bit;
begin
	if rst = '1' then
		count := "000";
		stare := Idle;
	elsif rst = '0' and clk'EVENT and clk'LAST_VALUE='0' then
		case stare is	
			WHEN Idle => 
				if start = '1' then
					command <= "0000001";
					stare := Input_M;
				else
					stare := Idle;
				end if;
			WHEN Input_M =>
				command <= "0000010";
				stare := Input_Q;
			WHEN Input_Q =>
				stare := Test1;
			WHEN Test1 =>
				if Q_0 = '0' then
					command <= "0001000";
					stare := Rshift_A;
				else
					command <= "0000100";
					stare := Add;
				end if;
			WHEN Add =>
				command <= "0001000";
				stare := Rshift_A;
			WHEN Rshift_A => 
				command <= "0000000";
				stare := Rshift_Q;
			WHEN Rshift_Q =>
				temp_bit := '1';
				for i in count'low to count'high loop
					aux_count(i) := count(i) xor temp_bit;
					temp_bit :=  count(i) and temp_bit;
				end loop;
				count := aux_count;
				if count = "111" then
					stare := Test2;
				else 
					stare := Test1;
				end if;
			WHEN Test2 => 
				if Q_0 = '0' then
					command <= "0000000";
					stare := Shift_aritm_A;
				else
					command <= "0010100";
					stare := Correct;
				end if;
			WHEN Correct =>
				command <= "0000000";
				stare := Shift_aritm_A;
			WHEN Shift_aritm_A => 
				command <= "0001000";
				stare := Shift_aritm_Q;
			WHEN Shift_aritm_Q =>
				command <= "0100000";
				stare := Output_A;
			WHEN Output_A =>
				command <= "1000000";
				stare := Output_M;
			WHEN Output_M =>
				command <= "0000000";
		end case;
		afisare_stare <= stare;
	end if;
end process;
end;