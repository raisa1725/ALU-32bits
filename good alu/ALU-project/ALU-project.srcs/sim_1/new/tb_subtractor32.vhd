library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_subtractor32 is
end tb_subtractor32;

architecture sim of tb_subtractor32 is

    signal A    : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal B    : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal Diff : STD_LOGIC_VECTOR(31 downto 0);
    signal Cout : STD_LOGIC;

begin

    UUT: entity work.subtractor32
        port map (
            A    => A,
            B    => B,
            Diff => Diff,
            Cout => Cout
        );

    process
    begin
        -------------------------------------------------------------------
        -- TEST 1: 10 - 3 = 7
        -------------------------------------------------------------------
        A <= x"0000000A";
        B <= x"00000003";
        wait for 10 ns;

        assert (unsigned(Diff) = 7)
            report "ERROR: 10 - 3 /= 7"
            severity error;

        -------------------------------------------------------------------
        -- TEST 2: 0 - 1 = FFFFFFFF (two's complement)
        -------------------------------------------------------------------
        A <= x"00000000";
        B <= x"00000001";
        wait for 10 ns;

        assert (Diff = x"FFFFFFFF")
            report "ERROR: 0 - 1 /= FFFFFFFF"
            severity error;

        -------------------------------------------------------------------
        -- TEST 3: 0x01234567 - 0x11111111
        -------------------------------------------------------------------
        A <= x"01234567";
        B <= x"11111111";
        wait for 10 ns;

        assert (unsigned(Diff) = unsigned(x"01234456"))
            report "ERROR: 01234567 - 11111111 incorrect"
            severity error;

        -------------------------------------------------------------------
        report "All subtractor32 tests PASSED!";
        wait;
    end process;

end sim;
