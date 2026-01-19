library ieee;
use ieee.std_logic_1164.all;
entity carry_save_mult is
    -- add generic n
    generic (N:INTEGER:=8 );
    port(
    a: in std_logic_vector(n-1 downto 0); 
    b: in std_logic_vector(n-1 downto 0); 
    p: out std_logic_vector((2*n)-1 downto 0)
-- add ports for carry_save_mult as described in the pdf
    );
end carry_save_mult;



architecture structural of carry_save_mult is
-- add full_adder as component
    component full_adder is
    
    port(
        a: in std_logic; 
        b: in std_logic; 
        cin: in std_logic; 
        cout: out std_logic; 
        sum: out std_logic
        );
end component;
-- variable array of n-bit std_logic_vector
    type arr2d is array (integer range <>) of std_logic_vector(n-1 downto 0);
-- signal ab has dimensions (n x n)
    signal ab : arr2d(0 to n-1);
-- full_adder signals, all have dimension ((n-1) x n)
    signal FA_a : arr2d(0 to n-2);
    signal FA_b : arr2d(0 to n-2);
    signal FA_cin : arr2d(0 to n-2);
    signal FA_sum : arr2d(0 to n-2);
    signal FA_cout : arr2d(0 to n-2);
begin
-- use nested for-generate to assign values to ab 2D-array
-- partial product grid 
    gen_ab_rows: for i in 0 to n-1 generate
        gen_ab_cols: for j in 0 to n-1 generate
            ab(i)(j) <= a(i) AND b(j); --just a 1 bit multiply

    end generate;
    end generate;
    
    --instantiating full adder grid
    -- each FA takes 3 input bits
    --produces sum -> moves right
    --produces carry -> moves down  
    gen_fa_rows: for i in 0 to n-2 generate
        gen_fa_cols: for j in 0 to n-1 generate
        FA_UNIT: full_adder 
            port map(
            a => FA_a(i)(j),
            b => FA_b(i)(j),
            cin => FA_cin(i)(j),
            sum => FA_sum(i)(j),
            cout => FA_cout(i)(j)
            ); 
          end generate;
         end generate;
-- Figure 3 shows that we will use ((n-1) x n) full adders

-- and assign values to each row.
-- First row: 
-- ab(0), ab(1), ab(2)   this row only uses first 3 partial product rows
    FA_a(0)   <= '0' & ab(0)(n-1 downto 1);
    FA_b(0)   <=      ab(1)(n-1 downto 0);
    FA_cin(0) <=      ab(2)(n-2 downto 0) & '0';
-- Intermediate rows: rows 1 to n-3 
-- each row takes ab(i+1)
-- FA_sum(i-1) sums from row above
-- FA_cout(i-1) carries from row above
    gen_mid_rows: for i in 1 to n-3 generate
        FA_a(i)   <= ab(i+1)(n-1) & FA_sum(i-1)(n-1 downto 1);
        FA_b(i)   <= FA_cout(i-1)(n-1 downto 0);
        FA_cin(i) <= ab(i+2)(n-2 downto 0) & '0';
    end generate;

-- Last row:
   --ab(N-1) last ab row
   --FA_cout(n-3) sums and carries from row N-3 
    FA_a(n-2)   <= ab(n-1)(n-1) & FA_sum(n-3)(n-1 downto 1);
    FA_b(n-2)   <= FA_cout(n-3)(n-1 downto 0);
    FA_cin(n-2) <= FA_cout(n-2)(n-2 downto 0) & '0';

-- finally, do the last steps to compute the product.
-- Product:
    p(0) <= ab(0)(0); --least significant bit 
    
        -- p(0) = ab(0)(0)
    -- p(1 .. N-2) = FA_sum(i)(0) from each row except last
    -- p(N-1 .. 2N-2) = FA_sum(last row)
    -- p(2N-1) = cout of last FA
    
-- bits 1 to n-2
    gen_low_p: for i in 0 to n-3 generate
        p(i+1) <= FA_sum(i)(0);
    end generate;

        -- bits n-1 to 2n-2
    gen_mid_p: for j in 0 to n-1 generate
     p(n-1+j) <= FA_sum(n-2)(j);
    end generate;

    -- MSB
    p(2*n-1) <= FA_cout(n-2)(n-1);
end structural;