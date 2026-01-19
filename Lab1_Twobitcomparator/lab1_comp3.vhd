library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;

entity boolean_equation is
    port(
        X  : in  std_logic_vector(1 downto 0); -- X and Y two bit inputs
        Y  : in  std_logic_vector(1 downto 0);
        Z : out std_logic -- Z one bit output
    );
end boolean_equation;

architecture dataflow of boolean_equation is
    signal temp : std_logic_vector (3 downto 0);
begin
    temp (3) <= not X(1) and not X(0) and not Y(1) and not Y(0);
    temp (2) <= not X(1) and X(0) and not Y(1) and Y(0);
    temp (1) <= X(1) and not X(0) and Y(1) and not Y(0);
    temp (0) <= X(1) and X(0) and Y(1) and Y(0);
    Z <= temp (3) or temp (2) or temp (1) or temp (0);
end dataflow ;