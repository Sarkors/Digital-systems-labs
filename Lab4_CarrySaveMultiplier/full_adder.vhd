-- FULL_ADDER COMPONENT
library ieee;
use ieee.std_logic_1164.all;

entity full_adder is
    port(
        a: in std_logic; 
        b: in std_logic; 
        cin: in std_logic; 
        cout: out std_logic; 
        sum: out std_logic
        
-- add ports for full_adder as described in the pdf
        );
end full_adder;

architecture dataflow of full_adder is
-- add signals here if needed
begin
    sum <= a XOR b XOR cin; 
    cout <= (a AND b) OR (cin AND a) OR (cin AND b); 


-- write the architecture for full_adder based on Figure 1 schematic
end dataflow;
