library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_shift_left is
end tb_shift_left;

architecture sim of tb_shift_left is

    signal A    : STD_LOGIC_VECTOR(31 downto 0);
    signal R    : STD_LOGIC_VECTOR(31 downto 0);
    signal Cout : STD_LOGIC;

begin

    UUT: entity work.shift_left32
        port map (
            A    => A,
            R    => R,
            Cout => Cout
        );

    process
    begin
        A <= x"80000000"; wait for 10 ns;
        assert (R = x"00000000" and Cout = '1')
            report "Shift left test 1 failed" severity error;

        A <= x"00000001"; wait for 10 ns;
        assert (R = x"00000002") report "Shift left test 2 failed" severity error;

        A <= x"12345678"; wait for 10 ns;
        assert (R = x"2468ACF0") report "Shift left test 3 failed" severity error;

        report "All SHL tests passed!";
        wait;
    end process;

end sim;
