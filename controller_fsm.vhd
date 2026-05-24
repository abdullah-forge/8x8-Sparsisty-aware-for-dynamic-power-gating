library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity controller_fsm is
    Port ( clk     : in  STD_LOGIC;
           rst     : in  STD_LOGIC;
           start   : in  STD_LOGIC;
           is_zero : in  STD_LOGIC;
           en_mult : out STD_LOGIC;
           en_acc  : out STD_LOGIC;
           sleep_n : out STD_LOGIC );
end controller_fsm;

architecture Behavioral of controller_fsm is
    -- ADDED S_ACCUMULATE STATE HERE
    type state_type is (S_IDLE, S_LOAD, S_COMPUTE, S_ACCUMULATE, S_POWER_DOWN);
    signal state : state_type;
begin
    process(clk, rst)
    begin
        if rst = '1' then state <= S_IDLE;
        elsif rising_edge(clk) then
            case state is
                when S_IDLE => 
                    if start = '1' then state <= S_LOAD; end if;
                when S_LOAD =>
                    if is_zero = '1' then state <= S_POWER_DOWN;
                    else state <= S_COMPUTE;
                    end if;
                    
                -- THE FIX IS HERE: Two separate states
                when S_COMPUTE => 
                    state <= S_ACCUMULATE; -- Wait one cycle for multiplier
                    
                when S_ACCUMULATE => 
                    state <= S_IDLE;       -- Now go back to idle
                    
                when S_POWER_DOWN => 
                    state <= S_IDLE;
            end case;
        end if;
    end process;

    -- OUTPUT LOGIC
    process(state)
    begin
        en_mult <= '0'; en_acc <= '0'; sleep_n <= '1';
        case state is
            -- State 1: Multiply
            when S_COMPUTE => 
                en_mult <= '1'; 
                sleep_n <= '1';
                
            -- State 2: Accumulate (Multiplier output is now ready!)
            when S_ACCUMULATE => 
                en_acc <= '1'; 
                sleep_n <= '1';
                
            when S_POWER_DOWN => 
                sleep_n <= '0'; 
                
            when others => null;
        end case;
    end process;
end Behavioral;