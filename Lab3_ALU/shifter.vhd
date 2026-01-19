
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shifter is
    generic(
            n: integer := 6;
            m: integer := 3
            );
port(
    sel : in std_logic_vector(1 downto 0);
    a : in std_logic_vector(n-1 downto 0);
    b : in std_logic_vector(m-1 downto 0);
    r : out std_logic_vector(n-1 downto 0)
    );
end shifter;

architecture dataflow of shifter is
-- ADDITIONAL SIGNALS GO HERE
    signal alter: integer; 
begin

    alter <= to_integer(unsigned(b)); -- converting b into an integer amount we can shift by
    process(sel,a,alter)  
        begin
        case sel is 
            when "00" | "01" => -- logiccal shift left (zeros shifting in) 
                r <= std_logic_vector(shift_left(unsigned(a), alter));
            when "10" => --logical shift right (zeros shifting in)
                r <= std_logic_vector(shift_right(unsigned(a), alter)); 
            when "11" => --arithmetic shift right (so msb, the sign(+/-) shifted in) 
                r <= std_logic_vector(shift_right(signed(a), alter)); 
            when others => 
                r <= (others => '0'); 
         end case;
        end process; 
-- SHIFTER ARCHITECTURE GOES HERE
-- shift left logical when sel 00 or 01, 0's  shifts in, a << b 
-- shift right logical when sel 10, 0's shifts in 
-- shift right arithmetic when sel 11, the msb of a is shifted in 


end dataflow;