LIBRARY ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;

entity if_then_else is
    port(
        X  : in  std_logic_vector(1 downto 0); -- X and Y two bit inputs
        Y  : in  std_logic_vector(1 downto 0);
        Z : out std_logic -- Z one bit output
    );
end if_then_else;

architecture behavioral of if_then_else is
begin
    P1: process(X,Y)
    begin
        if (X = Y) then
            Z <= '1';
        else
            Z <= '0';
        end if;
     end process; 
end behavioral;

