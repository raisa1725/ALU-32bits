library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity flag_logic is
    Port (
        result       : in  STD_LOGIC_VECTOR(31 downto 0);
        carry_in     : in  STD_LOGIC;  -- from adder / shifter
        overflow_in  : in  STD_LOGIC;  -- computed in arithmetic unit
        Z            : out STD_LOGIC;
        N            : out STD_LOGIC;
        C            : out STD_LOGIC;
        V            : out STD_LOGIC
    );
end flag_logic;

architecture Behavioral of flag_logic is
begin

    -- Zero flag: result == 0
    Z <= '1' when (result = x"00000000") else '0';

    -- Negative flag: MSB
    N <= result(31);

    -- Carry flag: passed from arithmetic/shift/rotate
    C <= carry_in;

    -- Overflow flag: passed from arithmetic block
    V <= overflow_in;

end Behavioral;
