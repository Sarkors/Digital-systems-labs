library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;

Library UNISIM;
use UNISIM.vcomponents.all;

entity LUT_primitive is
    port(
        X  : in  std_logic_vector(1 downto 0); -- X and Y two bit inputs
        Y  : in  std_logic_vector(1 downto 0);
        Z : out std_logic -- Z one bit output
    );
end LUT_primitive;

architecture primitive of LUT_primitive is
begin
-- LUT4: 4-input Look-Up Table with general output (Mapped to a LUT6)
   -- Xilinx HDL Language Template, version 2025.1

   LUT4_inst : LUT4
   generic map (
      INIT => X"8421")
   port map (
      O => Z,   -- LUT general output
      I0 => X(0), -- LUT input
      I1 => X(1), -- LUT input
      I2 => Y(0), -- LUT input
      I3 => Y(1)  -- LUT input
   );

   -- End of LUT4_inst instantiation
end primitive; 