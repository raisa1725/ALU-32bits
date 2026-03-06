library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity divider is
    Port (
        clk      : in  STD_LOGIC;
        start    : in  STD_LOGIC;
        A        : in  STD_LOGIC_VECTOR(31 downto 0);  -- dividend
        B        : in  STD_LOGIC_VECTOR(31 downto 0);  -- divisor
        done     : out STD_LOGIC;
        Q        : out STD_LOGIC_VECTOR(31 downto 0);  -- quotient
        R        : out STD_LOGIC_VECTOR(31 downto 0)   -- remainder
    );
end divider;

architecture Behavioral of divider is

    type state_t is (IDLE, CHECK_ZERO, COMPUTE, FINISH);
    signal state : state_t := IDLE;

    signal dividend  : unsigned(31 downto 0);
    signal divisor   : unsigned(31 downto 0);

    signal quotient  : unsigned(31 downto 0);
    signal remainder : unsigned(32 downto 0);  -- 33 bits for subtract

    signal count : integer range 0 to 31 := 0;

begin

    process(clk)
        variable div_ext : unsigned(32 downto 0);
    begin
        if rising_edge(clk) then
            
            case state is

                ----------------------------------------------------------------
                -- IDLE: Wait for start signal
                ----------------------------------------------------------------
                when IDLE =>
                    done <= '0';
                    if start = '1' then
                        dividend  <= unsigned(A);
                        divisor   <= unsigned(B);
                        quotient  <= (others => '0');
                        remainder <= (others => '0');
                        count     <= 31;
                        state     <= CHECK_ZERO;
                    end if;

                ----------------------------------------------------------------
                -- CHECK FOR DIVIDE-BY-ZERO
                ----------------------------------------------------------------
                when CHECK_ZERO =>
                    if divisor = 0 then
                        quotient  <= (others => '0');
                        remainder <= (others => '0');
                        state     <= FINISH;
                    else
                        state <= COMPUTE;
                    end if;

                ----------------------------------------------------------------
                -- COMPUTE: Restoring Division Algorithm
                ----------------------------------------------------------------
                when COMPUTE =>

                    -- Shift left remainder and bring next dividend bit
                    remainder <= shift_left(remainder, 1);
                    remainder(0) <= dividend(count);

                    -- Prepare extended divisor for 33-bit subtraction
                    div_ext := ('0' & divisor);

                    -- Compare and subtract if possible
                    if remainder >= div_ext then
                        remainder <= remainder - div_ext;
                        quotient(count) <= '1';
                    else
                        quotient(count) <= '0';
                    end if;

                    -- Decrement bit counter
                    if count = 0 then
                        state <= FINISH;
                    else
                        count <= count - 1;
                    end if;

                ----------------------------------------------------------------
                -- FINISH: Output results
                ----------------------------------------------------------------
                when FINISH =>
                    Q    <= std_logic_vector(quotient);
                    R    <= std_logic_vector(remainder(31 downto 0));
                    done <= '1';
                    state <= IDLE;

            end case;
        end if;
    end process;

end Behavioral;