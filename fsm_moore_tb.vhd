library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fsm_moore is
end tb_fsm_moore;

architecture behavior of tb_fsm_moore is

    -- Component Declaration for the Unit Under Test (UUT)
    component fsm_moore
        Port (
            reset  : in  STD_LOGIC;
            input  : in  STD_LOGIC;
            output : out STD_LOGIC;
            clk    : in  STD_LOGIC
        );
    end component;

    -- Signals for simulation
    signal clk_tb     : STD_LOGIC := '0';
    signal reset_tb   : STD_LOGIC := '0';
    signal input_tb   : STD_LOGIC := '0';
    signal output_tb  : STD_LOGIC;

    -- Clock period
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the FSM (UUT)
    uut: fsm_moore
        Port map (
            reset  => reset_tb,
            input  => input_tb,
            output => output_tb,
            clk    => clk_tb
        );

    -- Clock generation: toggles every 5 ns
    clk_process : process
    begin
        while TRUE loop
            clk_tb <= '0';
            wait for clk_period / 2;
            clk_tb <= '1';
            wait for clk_period / 2;
        end loop;
    end process;

    -- Stimulus process
    stim_proc : process
    begin
        -- Apply reset
        reset_tb <= '1';
        wait for 20 ns;
        reset_tb <= '0';

        -- Test input sequence (can adjust for more transitions)
        -- Observe how FSM transitions between A0, A1, B0, B1, C, D0, D1
        input_tb <= '0'; wait for 20 ns;
        input_tb <= '1'; wait for 20 ns;
        input_tb <= '0'; wait for 20 ns;
        input_tb <= '1'; wait for 20 ns;
        input_tb <= '0'; wait for 20 ns;
        input_tb <= '1'; wait for 20 ns;
        input_tb <= '0'; wait for 20 ns;
        input_tb <= '1'; wait for 20 ns;
        
        -- Stop simulation
        wait;
    end process;

end behavior;

