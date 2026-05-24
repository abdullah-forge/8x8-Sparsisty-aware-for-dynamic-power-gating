library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity multiplier is
    Port ( clk     : in  STD_LOGIC;
           en      : in  STD_LOGIC;
           a       : in  SIGNED(7 downto 0);
           b       : in  SIGNED(7 downto 0);
           product : out SIGNED(15 downto 0) );
end multiplier;

architecture Behavioral of multiplier is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then product <= a * b;
            end if;
        end if;
    end process;
end Behavioral;