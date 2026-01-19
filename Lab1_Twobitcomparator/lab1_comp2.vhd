LIBRARY ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;

entity when_else is
    port(
        X  : in  std_logic_vector(1 downto 0); -- X and Y two bit inputs
        Y  : in  std_logic_vector(1 downto 0);
        Z : out std_logic -- Z one bit output
    );
end when_else;

architecture dataflow of when_else is
begin
    Z <= '1' when (X = Y) else '0';
end dataflow; 
