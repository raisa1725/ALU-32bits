library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_not is
end tb_not;

architecture sim of tb_not is

    signal A : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal R : STD_LOGIC_VECTOR(31 downto 0);

begin

    UUT: entity work.not32
        port map (
            A => A,
            R => R
        );

    process
    begin
        A <= x"FFFFFFFF"; wait for 10 ns;
        assert (R = x"00000000") report "NOT test 1 failed" severity error;

        A <= x"00000000"; wait for 10 ns;
        assert (R = x"FFFFFFFF") report "NOT test 2 failed" severity error;

        A <= x"12345678"; wait for 10 ns;
        assert (R = x"EDCBA987") report "NOT test 3 failed" severity error;

        report "All NOT tests passed!";
        wait;
    end process;

end sim;
