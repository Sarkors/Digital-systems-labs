library ieee;
use ieee.std_logic_1164.all;
entity alu is
    port(
        sel : in std_logic_vector(3 downto 0);
        a : in std_logic_vector(5 downto 0);
        b : in std_logic_vector(5 downto 0);
        r : out std_logic_vector(5 downto 0)
        );
end alu;

architecture structural of alu is
    constant n : integer := 6;
    constant m : integer := 3;

component adder is
    generic(n: integer := 6);
    port(
        sel : in std_logic_vector(1 downto 0);
        a : in std_logic_vector(n-1 downto 0);
        b : in std_logic_vector(n-1 downto 0);
        r : out std_logic_vector(n-1 downto 0)
        );
end component;

component mult is
    generic(n: integer := 6);
    port(
        sel : in std_logic;
        a : in std_logic_vector(n-1 downto 0);
        b : in  std_logic_vector(n-1 downto 0);
        r : out std_logic_vector(n-1 downto 0)
        );
end component;

component logic_unit is
    generic(n: integer := 6);
    port(
        sel : in std_logic_vector(1 downto 0);
        a : in std_logic_vector(n-1 downto 0);
        b : in std_logic_vector(n-1 downto 0);
        r : out std_logic_vector(n-1 downto 0)
        );
end component;

component shifter is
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
end component;
-- ADDITIONAL SIGNALS GO HERE
    signal adder_output : std_logic_vector(n-1 downto 0); 
    signal mult_output : std_logic_vector(n-1 downto 0);
    signal logic_unit_output : std_logic_vector(n-1 downto 0);
    signal shifter_output : std_logic_vector(n-1 downto 0);
begin
--You have to instantiate each component and wire them
    adder_now : adder
        generic map(n => 6)
        port map(
            sel => sel(1 downto 0), 
            a => a,
            b => b,
            r => adder_output); 
            
     mult_now : mult
        generic map(n => 6)
        port map(
            sel => sel(0), 
            a => a,
            b => b,
            r => mult_output); 
      
      logic_unit_now : logic_unit
        generic map(n => 6)
        port map(
            sel => sel(1 downto 0), 
            a => a,
            b => b,
            r => logic_unit_output); 
       
       shifter_now : shifter
        generic map(n => 6, m => 3)
        port map(
            sel => sel(1 downto 0), 
            a => a,
            b => b(2 downto 0),
            r => shifter_output); 
            
        --MUX at the end for final output 
        process(sel, adder_output, mult_output, logic_unit_output, shifter_output)
            begin
                case sel(3 downto 2) is
                    when "00" =>
                        r <= adder_output; 
                    when "01" =>
                        r <= mult_output; 
                    when "10" =>
                        r <= logic_unit_output;
                    when "11" =>
                        r <= shifter_output;
                    when others => 
                        r <= (others => '0');        
                end case;
         end process; 
-- ALU ARCHITECTURE GOES HERE
end structural;