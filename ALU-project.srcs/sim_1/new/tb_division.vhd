library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_division is
end tb_division;

architecture sim of tb_division is

    signal clk   : STD_LOGIC := '0';
    signal start : STD_LOGIC := '0';
    signal A,B   : STD_LOGIC_VECTOR(31 downto 0);
    signal Q,R   : STD_LOGIC_VECTOR(31 downto 0);
    signal done  : STD_LOGIC;

begin
    clk <= not clk after 5 ns;

    UUT: entity work.divider
        port map (
            clk   => clk,
            start => start,
            A     => A,
            B     => B,
            done  => done,
            Q     => Q,
            R     => R
        );

    process
    begin
        A <= x"00000014";  -- 20
        B <= x"00000005";  -- 5
        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait until done = '1';

        assert (Q = x"00000004" and R = x"00000000")
            report "Division failed: 20/5 /= 4"
            severity error;

        report "Division test passed!";
        wait;
    end process;

end sim;
