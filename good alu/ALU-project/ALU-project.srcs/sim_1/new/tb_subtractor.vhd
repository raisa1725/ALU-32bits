library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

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

    stim_proc : process
    begin
        ----------------------------------------------------------------
        -- TEST 1: 10 - 3 = 7
        ----------------------------------------------------------------
        A <= x"0000000A";
        B <= x"00000003";
        wait for 10 ns;
        assert Diff = x"00000007"
            report "Sub test 1 failed: 0x0A - 0x03 /= 0x07"
            severity error;

        ----------------------------------------------------------------
        -- TEST 2: 0 - 1 = FFFFFFFF
        ----------------------------------------------------------------
        A <= x"00000000";
        B <= x"00000001";
        wait for 10 ns;
        assert Diff = x"FFFFFFFF"
            report "Sub test 2 failed: 0x00 - 0x01 /= 0xFFFFFFFF"
            severity error;

        ----------------------------------------------------------------
        -- TEST 3: 0x20 - 0x10 = 0x10
        ----------------------------------------------------------------
        A <= x"00000020";
        B <= x"00000010";
        wait for 10 ns;
        assert Diff = x"00000010"
            report "Sub test 3 failed: 0x20 - 0x10 /= 0x10"
            severity error;

        ----------------------------------------------------------------
        report "All subtractor32 tests PASSED!";
        wait;
    end process;

end sim;
