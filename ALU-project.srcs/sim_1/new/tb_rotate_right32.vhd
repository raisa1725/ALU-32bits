library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_rotate_right32 is
end tb_rotate_right32;

architecture Behavioral of tb_rotate_right32 is
    signal A : STD_LOGIC_VECTOR(31 downto 0);
    signal R : STD_LOGIC_VECTOR(31 downto 0);
begin

    -- DUT
    DUT: entity work.rotate_right32
        port map (
            A    => A,
            R    => R
        );

    -- Test process
    process
    begin
        -- Test 1: simple pattern
        A <= x"00000002";
        wait for 10 ns;
        -- Expected: 00000001
        -- Cout = 0

        -- Test 2: LSB wrap
        A <= x"00000001";
        wait for 10 ns;
        -- Expected: 80000000
        -- Cout = 1

        -- Test 3: alternating bits
        A <= x"55555555";
        wait for 10 ns;
        -- Expected: AAAAAAAA
        -- Cout = 1

        -- Test 4: all ones
        A <= x"FFFFFFFF";
        wait for 10 ns;
        -- Expected: FFFFFFFF
        -- Cout = 1

        wait;
    end process;

end Behavioral;
