library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fsm is
    Port (
        reset  : in  STD_LOGIC;
        input  : in  STD_LOGIC;
        output : out STD_LOGIC;
        clk    : in  STD_LOGIC
    );
end fsm;

architecture Behavioral of fsm is

    -- Define the states
    type state_type is (A, B, C, D);
    signal present_state, next_state : state_type;

begin

    -- State transition process
    process (clk, reset)
    begin
        if (reset = '1') then
            present_state <= A;   -- Default state on reset
        elsif rising_edge(clk) then
            present_state <= next_state;   -- Move to next state
        end if;
    end process;

    -- Next-state and output logic
    process (present_state, input)
    begin
        case present_state is
            when A =>
                if (input = '0') then
                    output <= '1';
                    next_state <= C;
                else
                    output <= '0';
                    next_state <= B;
                end if;

            when B =>
                if (input = '0') then
                    output <= '0';
                    next_state <= D;
                else
                    output <= '1';
                    next_state <= B;
                end if;

            when C =>
                if (input = '0') then
                    output <= '1';
                    next_state <= D;
                else
                    output <= '1';
                    next_state <= C;
                end if;

            when D =>
                if (input = '0') then
                    output <= '1';
                    next_state <= A;
                else
                    output <= '0';
                    next_state <= D;
                end if;
        end case;
    end process;

end Behavioral;

