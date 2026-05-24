library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sparse_pe is
    Port ( clk        : in  STD_LOGIC;
           rst        : in  STD_LOGIC;
           start      : in  STD_LOGIC;
           activation : in  SIGNED(7 downto 0);
           weight     : in  SIGNED(7 downto 0);
           result     : out SIGNED(31 downto 0);
           is_zero    : out STD_LOGIC;
           sleep_n    : out STD_LOGIC );
end sparse_pe;

architecture Structural of sparse_pe is
    signal zero_sig : STD_LOGIC;
    signal prod_sig : SIGNED(15 downto 0);
    signal en_m, en_a, sleep_sig : STD_LOGIC;
begin
    comp_inst : entity work.comparator
        port map ( weight => STD_LOGIC_VECTOR(weight), is_zero => zero_sig );
        
    fsm_inst : entity work.controller_fsm
        port map ( clk => clk, rst => rst, start => start, is_zero => zero_sig,
                   en_mult => en_m, en_acc => en_a, sleep_n => sleep_sig );
                   
    mult_inst : entity work.multiplier
        port map ( clk => clk, en => en_m, a => activation, b => weight, product => prod_sig );
                   
    acc_inst : entity work.accumulator
        port map ( clk => clk, rst => rst, en => en_a, d_in => prod_sig, acc_out => result );

    is_zero <= zero_sig;
    sleep_n <= sleep_sig;
end Structural;