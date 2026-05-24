library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity accumulator is
    Port ( clk     : in  STD_LOGIC;
           rst     : in  STD_LOGIC;
           en      : in  STD_LOGIC;
           d_in    : in  SIGNED(15 downto 0);
           acc_out : out SIGNED(31 downto 0) );
end accumulator;

architecture Behavioral of accumulator is
    signal acc_reg : SIGNED(31 downto 0) := (others => '0');
begin
    process(clk, rst)
    begin
        if rst = '1' then acc_reg <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then acc_reg <= acc_reg + resize(d_in, 32);
            end if;
        end if;
    end process;
    acc_out <= acc_reg;
end Behavioral;