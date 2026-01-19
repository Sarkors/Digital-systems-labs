library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

--testbenches have no ports 
entity alu_tb is
end alu_tb;

architecture test of alu_tb is
--alu inputs and outputs
    signal sel : std_logic_vector(3 downto 0);
    signal a   : std_logic_vector(5 downto 0);
    signal b   : std_logic_vector(5 downto 0);
    signal r   : std_logic_vector(5 downto 0);

    -- procedure so we could test all 16 sel inputs
    --loops sel from 0000 to 1111 
    procedure test_pair(
    signal a_sig  : out std_logic_vector(5 downto 0);
    signal b_sig  : out std_logic_vector(5 downto 0);
    signal sel_sig : out std_logic_vector(3 downto 0);
    constant a_in : in std_logic_vector(5 downto 0);
    constant b_in : in std_logic_vector(5 downto 0)
) is
begin
    a_sig <= a_in;
    b_sig <= b_in;

--for i from 0-15, set se_sig to the 4 bit represenation of i, waits 10ns to observe
    for i in 0 to 15 loop
        sel_sig <= std_logic_vector(to_unsigned(i, 4));
        wait for 10 ns;
    end loop;
end procedure;


begin

    -- instantiate ALU
    --connects the testbench signals to the ALU ports
    uut: entity work.alu
        port map(
            sel => sel,
            a   => a,
            b   => b,
            r   => r
        );

    -- Stimulus process
    stim: process
    begin

        report "=== Testing a=000100 (4), b=000010 (2) ===";
        --calling test pair, 
        --a -> a_sig, b -> b_sig, sel-> sel_sig, 000100 -> a_in....
        test_pair(a, b, sel, "000100", "000010");

        report "=== Testing a=110001 (49), b=110010 (50) ===";
        test_pair(a, b, sel, "110001", "110010");

        report "=== Testing a=111111 (63), b=111111 (63) ===";
        test_pair(a, b, sel, "111111", "111111");

        report "=== All tests completed ===";
        wait;
    end process;

end test;
