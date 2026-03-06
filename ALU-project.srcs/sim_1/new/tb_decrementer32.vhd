library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_decrementer32 is
end tb_decrementer32;

architecture sim of tb_decrementer32 is

    signal A    : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal R    : STD_LOGIC_VECTOR(31 downto 0);
    signal Cout : STD_LOGIC;

begin

    UUT: entity work.decrementer32
        port map (
            A    => A,
            R    => R,
            Cout => Cout
        );

    process
    begin
        -------------------------------------------------------------------
        -- TEST 1: 1 - 1 = 0
        -------------------------------------------------------------------
        A <= x"00000001";
        wait for 10 ns;

        assert (R = x"00000000")
            report "ERROR: 1 - 1 /= 0"
            severity error;

        -------------------------------------------------------------------
        -- TEST 2: 0 - 1 = FFFFFFFF
        -------------------------------------------------------------------
        A <= x"00000000";
        wait for 10 ns;

        assert (R = x"FFFFFFFF")
            report "ERROR: 0 - 1 /= FFFFFFFF"
            severity error;

        -------------------------------------------------------------------
        -- TEST 3: decrement random value
        -------------------------------------------------------------------
        A <= x"ABCDEFFF";   -- becomes ABCDEFFE
        wait for 10 ns;

        assert (R = x"ABCDEFFE")
            report "ERROR: ABCDEFFF - 1 /= ABCDEFFE"
            severity error;

        -------------------------------------------------------------------
        report "All decrementer32 tests PASSED!";
        wait;
    end process;

end sim;
