library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity test_wrapper is
end test_wrapper;

architecture Behavioral of test_wrapper is
    signal clk        : STD_LOGIC := '0';
    signal rst        : STD_LOGIC := '0';
    signal start      : STD_LOGIC := '0';
    signal activation : SIGNED(7 downto 0) := (others => '0');
    signal weight     : SIGNED(7 downto 0) := (others => '0');
    signal result     : SIGNED(31 downto 0);
    signal is_zero    : STD_LOGIC;
    signal sleep_n    : STD_LOGIC;
begin
    uut: entity work.sparse_pe port map (clk, rst, start, activation, weight, result, is_zero, sleep_n);
end Behavioral;