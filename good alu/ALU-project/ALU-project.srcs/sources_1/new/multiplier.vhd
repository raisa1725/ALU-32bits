library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity multiplier is
    Port (
        clk      : in  STD_LOGIC;
        start    : in  STD_LOGIC;
        A        : in  STD_LOGIC_VECTOR(31 downto 0);  -- multiplicand
        B        : in  STD_LOGIC_VECTOR(31 downto 0);  -- multiplier
        done     : out STD_LOGIC;
        R        : out STD_LOGIC_VECTOR(31 downto 0)   -- product (LSB part)
    );
end multiplier;

architecture Behavioral of multiplier is

    type state_t is (IDLE, COMPUTE, FINISH);
    signal state : state_t := IDLE;

    signal multiplicand : unsigned(31 downto 0);
    signal multiplier   : unsigned(31 downto 0);

    signal product      : unsigned(63 downto 0);  -- full product
    signal count        : integer range 0 to 31 := 0;

begin

    process(clk)
    begin
        if rising_edge(clk) then
            case state is

                when IDLE =>
                    done <= '0';
                    if start = '1' then
                        multiplicand <= unsigned(A);
                        multiplier   <= unsigned(B);
                        product      <= (others => '0');
                        count        <= 0;
                        state        <= COMPUTE;
                    end if;

                when COMPUTE =>
                    -- if LSB of multiplier is 1, add multiplicand
                    if multiplier(0) = '1' then
                        product(31 downto 0) <= product(31 downto 0) + multiplicand;
                    end if;

                    -- shift multiplicand left (×2)
                    multiplicand <= shift_left(multiplicand, 1);

                    -- shift multiplier right (÷2)
                    multiplier <= shift_right(multiplier, 1);

                    -- iteration counter
                    if count = 31 then
                        state <= FINISH;
                    else
                        count <= count + 1;
                    end if;

                when FINISH =>
                    R    <= std_logic_vector(product(31 downto 0));
                    done <= '1';
                    state <= IDLE;

            end case;
        end if;
    end process;

end Behavioral;
