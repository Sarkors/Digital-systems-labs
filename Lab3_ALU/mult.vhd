library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mult is
generic(n: integer := 6);
    port(
             sel : in std_logic;
             a : in std_logic_vector(n-1 downto 0);
             b : in std_logic_vector(n-1 downto 0);
             r : out std_logic_vector(n-1 downto 0)
        );
end mult;

architecture dataflow of mult is
-- ADDITIONAL SIGNALS GO HERE
   signal a_unsigned, b_unsigned: unsigned(n-1 downto 0); --changed to unsigned to be able to multiply them 
   signal product: unsigned((2*n)-1 downto 0); --12 bit product
begin
-- MULTIPLIER ARCHITECTURE GOES HERE

    a_unsigned <= unsigned(a); 
    b_unsigned <= unsigned(b); 
    
    product <= a_unsigned * b_unsigned; 
    
    process(sel, product) begin
        if sel = '0' then --if 0 select lower 6 bits to multiply, else higher 6 bits
             r <= std_logic_vector(product(5 downto 0)); 
           else 
             r <= std_logic_vector(product(11 downto 6)); 
            
        end if; 
    end process; 
end dataflow;