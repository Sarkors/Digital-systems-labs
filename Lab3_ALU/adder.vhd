library ieee;
use ieee.std_logic_1164.all; 
use ieee.numeric_std.all; 

entity adder is
    generic(n: integer := 6); 
    port(
    sel: in std_logic_vector(1 downto 0);
    a , b: in std_logic_vector(n-1 downto 0);
    r: out std_logic_vector(n-1 downto 0)
    );
    end adder; 
   
architecture dataflow of adder is
    signal carry_sel, sub : std_logic;
    signal a_long, b_long : unsigned(n downto 0); 
    
    signal carry_long, op1_long, op2_long, sum_long: unsigned(n downto 0);
    
    signal sum, carry: std_logic_vector(n-1 downto 0); 
    
    begin
    
    sub <= sel(1); -- '0' for add, if '1' subtract
    
    a_long <= unsigned('0' & a); --extend a and b to 7 bits so we can see the carry
    
    --if sub = '1' flips all buts of b, if sub = 0 b doesnt change
   process(a, b, sub)
   begin 
        if sub = '1' then   --if sub = '1' invert b and add 1
            b_long <= unsigned('0' & (not b)) +1;  
        else
            b_long <= unsigned('0' & b); 
        end if;
   end process; 
   
    sum_long <= a_long + b_long;
    
    -- carry or borrow bit = MSB
    
    
      process(sel, sum_long) 
      begin
    
    case sel is 
        when "00"  => -- a + b
            r <= std_logic_vector(sum_long(n-1 downto 0)); 
        when  "01" => -- r <= carry of a+b
            r <= "00000" & std_logic(sum_long(n)); 
        when  "10" => -- a - b
        r <= std_logic_vector(sum_long(n-1 downto 0)); 
    when  "11" => -- r<= borrow of a-b 
    r <= "00000" & std_logic(sum_long(n)); 
    when others => 
    r <= (others => '0');
    end case; 
    end process; 
    end dataflow; 
           