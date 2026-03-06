library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_or is
end tb_or;

architecture sim of tb_or is

    signal A, B : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal R    : STD_LOGIC_VECTOR(31 downto 0);

begin

    UUT: entity work.or32
        port map (
            A => A,
            B => B,
            R => R
        );

    process
    begin
        A <= x"0000FFFF"; B <= x"FF000000"; wait for 10 ns;
        assert (R = x"FF00FFFF") report "OR test 1 failed" severity error;

        A <= x"AAAAAAAA"; B <= x"55555555"; wait for 10 ns;
        assert (R = x"FFFFFFFF") report "OR test 2 failed" severity error;

        A <= x"00000000"; B <= x"12345678"; wait for 10 ns;
        assert (R = x"12345678") report "OR test 3 failed" severity error;

        report "All OR tests passed!";
        wait;
    end process;

end sim;
