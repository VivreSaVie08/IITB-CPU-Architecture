library ieee;
use ieee.std_logic_1164.all;
use ieee.math_real.all;
use ieee.numeric_std.all;
use std.textio.all;
use ieee.std_logic_textio.all;

entity memory is		
	port(
		MEM_DI: in std_logic_vector(15 downto 0);
		MEM_DO: out std_logic_vector(15 downto 0);
		MEM_A: in std_logic_vector(15 downto 0);
		clk, MEM_WR, MEM_RD, reset: in std_logic);
end entity;

architecture struct of memory is
	type ram_type is array(2000 downto 0) of std_logic_vector(7 downto 0);
	--signal omp : std_logic_vector(15 downto 0) := (others => '0');
	signal Mem_data : ram_type;
        --("00100000",
		   --"01010000",
			--"00000111",
			--"00101000",
			--"00000011",
			--"10000000",
			--others=>"00000000");
begin 

      Memory_read : process (Mem_A,Mem_data)
		begin 
		--if (reset = '1') then
			--MEM_DO <= (others => '0');
		--elsif (reset = '0') then
			--if (MEM_RD = '1') then 
			--omp <= MEM_DO;
			--if (MEM_RD = '1') then
			   Mem_DO <= (Mem_data(To_integer(unsigned(Mem_A))) & Mem_data(To_integer(unsigned(Mem_A)) + 1));-- when (MEM_RD = '1')
				--else Mem_DO <= omp;
			--else MEM_DO <= (others => '0');
			--end if ;
		--end if;
		end process; 
		
		Memory_write : process (Mem_Di,Clk,Mem_A)
		begin
			if (reset = '1') then
				Mem_data(0) <= "11000000";
				Mem_data(1) <= "01010011";
				Mem_data(2) <= "00000111";
				Mem_data(3) <= "00101000";
				Mem_data(4) <= "00000011";
				Mem_data(5) <= "10000000";
				Mem_data(2000 downto 6) <= (others => "00000000");
				
		   elsif ((Clk'event and Clk = '1') and (reset = '0')) then 
			   if (Mem_wr = '1') then 
				   Mem_data(To_integer(unsigned(Mem_A))) <= Mem_Di(15 downto 8) ;
					Mem_data(To_integer(unsigned(Mem_A)) + 1) <= Mem_Di(7 downto 0);
				end if ;
			end if ;
		end process;
end struct;