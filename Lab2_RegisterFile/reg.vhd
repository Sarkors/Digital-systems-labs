library ieee;
USE ieee.std_logic_1164.all;

entity reg is
    generic(N: INTEGER:=4); 
    PORT( clk, rst, we :IN std_logic;
          din          :IN std_logic_vector(N-1 downto 0); 
          reg_out         :OUT std_logic_vector(N-1 downto 0));
    END reg;   
    
architecture behavioral of reg is
begin
    process (rst, clk)
    begin 
        if rst = '0' then
            reg_out <= (OTHERS => '0');
        elsif rising_edge(clk) AND we = '1' then
            reg_out <= din; 
        end if;
       end process;
      end behavioral; 
            
          