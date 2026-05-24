library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator is
    Port ( weight  : in  STD_LOGIC_VECTOR(7 downto 0);
           is_zero : out STD_LOGIC );
end comparator;

architecture Behavioral of comparator is
begin
    is_zero <= '1' when weight = "00000000" else '0';
end Behavioral;