entity Full_Adder is
   port( X, Y, Cin : in bit;
         sum, Cout : out bit);
end Full_Adder;
 
architecture adder_activity of Full_Adder is
begin
   sum <= (X xor Y) xor Cin;
   Cout <= (X and (Y or Cin)) or (Cin and Y);
end;
