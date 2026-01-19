
library ieee;
use ieee.std_logic_1164.all;


entity mult is 
    generic(n : integer := 8); 
    port(
-- add ports for mult as described in the pdf
    clk: in std_logic; 
    a: in std_logic_vector(n-1 downto 0);
    b: in std_logic_vector(n-1 downto 0);
    p: out std_logic_vector(2*n-1 downto 0)
        );

end mult;

architecture structural of mult is
-- add carry_save_mult as a component
    component carry_save_mult is
    -- add generic N
    generic (N: integer :=8 );
    port(
    a: in std_logic_vector(N-1 downto 0); 
    b: in std_logic_vector(N-1 downto 0); 
    p: out std_logic_vector((2*N)-1 downto 0)
-- add ports for carry_save_mult as described in the pdf
    );
    end component;
-- we don't need to the full_adder as component here
-- signals
    signal a_reg : std_logic_vector(n-1 downto 0);
    signal b_reg : std_logic_vector(n-1 downto 0);
    signal p_s : std_logic_vector(2*n-1 downto 0);
    begin
-- instantiate carry_save_mult (create port map)
    carry_save_multnow : carry_save_mult
        generic map(N => n)
        port map(
        a => a_reg,
       
       
        b => b_reg,   
       -- A ----> [a_reg] ----\
                   --   \
                    --   -> carry_save_mult -> [p_reg] -> p_out
                    --  /
       -- B ----> [b_reg] -----/

      
        p => p_s 
            );
            
reg_mult : process(clk)
begin

        if rising_edge(clk) then
        a_reg <=  a; --capture input A
        b_reg <=  b; --capture input B 
        
        p <= p_s; --register output
        
-- on the rising edge, make the signals equal
-- to the inputs and outputs carry_save_mult
        end if;
    end process;
end structural;
-- after completing the design, write the simulation testbench.
-- make sure to add "create clock -period 10 -name clk [get ports clk]" to
--your constraints file.
