library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_and is
end tb_and;

architecture sim of tb_and is

    signal A, B : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal R    : STD_LOGIC_VECTOR(31 downto 0);

begin

    UUT: entity work.and32
        port map (
            A => A,
            B => B,
            R => R
        );

    process
    begin
        A <= x"FFFFFFFF"; B <= x"0F0F0F0F"; wait for 10 ns;
        assert (R = x"0F0F0F0F") report "AND test 1 failed" severity error;

        A <= x"AAAAAAAA"; B <= x"55555555"; wait for 10 ns;
        assert (R = x"00000000") report "AND test 2 failed" severity error;

        A <= x"12345678"; B <= x"FFFF0000"; wait for 10 ns;
        assert (R = x"12340000") report "AND test 3 failed" severity error;

        report "All AND tests passed!";
        wait;
    end process;

end sim;
