library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity vending_machine_ctrl is
    port(
        clk               : in  std_logic;
        rst               : in  std_logic;

        lock              : in  std_logic;

        soda_reserved     : in  std_logic;
        soda_price        : in  std_logic_vector(11 downto 0);
        soda_req          : in  std_logic;
        soda_drop         : out std_logic;
        
        deposit_amt       : in  std_logic_vector(11 downto 0);
        deposit_incr      : out std_logic;
        deposit_decr      : out std_logic;
        
        coin_push         : in  std_logic;
        coin_amt          : in  std_logic_vector(11 downto 0);
        coin_reject       : out std_logic;
        
        error_amt         : out std_logic;
        error_reserved    : out std_logic
    );
end vending_machine_ctrl;

architecture behavioral of vending_machine_ctrl is
	-- WRITE SIGNALS AND CONSTANTS HERE
	
	--declaring a type for the different states of the FSM (finite state machine) vending machine
	type state_type is (
	   IDLE, 
	   COIN_CHECK,
	   COIN_ACCEPT,
	   COIN_DECLINE,
	   SODA_CHECK,
	   SODA_ACCEPT,
	   SODA_ACCEPT_WAIT,
	   SODA_DECLINE_RESERVED,
	   SODA_DECLINE_AMT
	   ); 
	   
	   signal current_state, next_state : state_type; 
begin
	
	----------------------------------------------------------
    -- State Register
    ----------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '0' then
                current_state <= IDLE;
            else
                current_state <= next_state;
            end if;
        end if;
    end process;


    ----------------------------------------------------------
    -- Next-State and Output Logic
    ----------------------------------------------------------
    process(current_state, coin_push, soda_req, soda_reserved,
            coin_amt, deposit_amt, soda_price, lock)
    begin

        -- Default outputs (important)
        soda_drop      <= '0';
        deposit_incr   <= '0';
        deposit_decr   <= '0';
        coin_reject    <= '0';
        error_amt      <= '0';
        error_reserved <= '0';

        -- Default state
        next_state <= current_state;

        case current_state is

            --------------------------------------------------
            -- IDLE
            --------------------------------------------------
            when IDLE =>
                if coin_push = '1' then
                    next_state <= COIN_CHECK;
                elsif soda_req = '1' then
                    next_state <= SODA_CHECK;
                else
                    next_state <= IDLE;
                end if;


            --------------------------------------------------
            -- COIN CHECK
            --------------------------------------------------
            when COIN_CHECK =>
                if unsigned(coin_amt) + unsigned(deposit_amt) > 1000 then
                    next_state <= COIN_DECLINE;
                else
                    next_state <= COIN_ACCEPT;
                end if;


            --------------------------------------------------
            -- COIN ACCEPT
            --------------------------------------------------
            when COIN_ACCEPT =>
                deposit_incr <= '1';
                next_state <= IDLE;


            --------------------------------------------------
            -- COIN DECLINE
            --------------------------------------------------
            when COIN_DECLINE =>
                coin_reject <= '1';
                if lock = '0' then
                    next_state <= IDLE;
                else
                    next_state <= COIN_DECLINE;
                end if;


            --------------------------------------------------
            -- SODA CHECK
            --------------------------------------------------
            when SODA_CHECK =>
                if soda_reserved = '1' then
                    next_state <= SODA_DECLINE_RESERVED;

                elsif unsigned(deposit_amt) >= unsigned(soda_price) then
                    next_state <= SODA_ACCEPT;

                else
                    next_state <= SODA_DECLINE_AMT;
                end if;


            --------------------------------------------------
            -- SODA ACCEPT (subtract money)
            --------------------------------------------------
            when SODA_ACCEPT =>
                deposit_decr <= '1';
                next_state <= SODA_ACCEPT_WAIT;


            --------------------------------------------------
            -- SODA ACCEPT WAIT (drop soda and wait for lock)
            --------------------------------------------------
            when SODA_ACCEPT_WAIT =>
                soda_drop <= '1';
                if lock = '0' then
                    next_state <= IDLE;
                else
                    next_state <= SODA_ACCEPT_WAIT;
                end if;


            --------------------------------------------------
            -- SODA DECLINE: RESERVED
            --------------------------------------------------
            when SODA_DECLINE_RESERVED =>
                error_reserved <= '1';
                if lock = '0' then
                    next_state <= IDLE;
                else
                    next_state <= SODA_DECLINE_RESERVED;
                end if;


            --------------------------------------------------
            -- SODA DECLINE: NOT ENOUGH MONEY
            --------------------------------------------------
            when SODA_DECLINE_AMT =>
                error_amt <= '1';
                if lock = '0' then
                    next_state <= IDLE;
                else
                    next_state <= SODA_DECLINE_AMT;
                end if;

        end case;

    end process;

end behavioral;