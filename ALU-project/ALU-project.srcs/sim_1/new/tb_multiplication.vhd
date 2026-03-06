library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_multiplication is
end tb_multiplication;

architecture sim of tb_multiplication is

    signal clk   : STD_LOGIC := '0';
    signal start : STD_LOGIC := '0';
    signal A,B   : STD_LOGIC_VECTOR(31 downto 0);
    signal R     : STD_LOGIC_VECTOR(31 downto 0);
    signal done  : STD_LOGIC;

begin
    clk <= not clk after 5 ns;

    UUT: entity work.multiplier
        port map (
            clk   => clk,
            start => start,
            A     => A,
            B     => B,
            done  => done,
            R     => R
        );

    process
    begin
        A <= x"00000005";
        B <= x"00000006";
        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait until done = '1';

        assert (R = x"0000001E")
            report "Multiplication failed: 5*6 /= 30"
            severity error;

        report "Multiplication test passed!";
        wait;
    end process;

end sim;
