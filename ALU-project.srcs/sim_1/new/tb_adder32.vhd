library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_adder32 is
end tb_adder32;

architecture sim of tb_adder32 is

    signal A    : STD_LOGIC_VECTOR(31 downto 0);
    signal B    : STD_LOGIC_VECTOR(31 downto 0);
    signal Cin  : STD_LOGIC := '0';
    signal Sum  : STD_LOGIC_VECTOR(31 downto 0);
    signal Cout : STD_LOGIC;

begin

    UUT: entity work.adder32
        port map (
            A    => A,
            B    => B,
            Cin  => Cin,
            Sum  => Sum,
            Cout => Cout
        );

    process
    begin
        -- TEST 1: 5 + 3 = 8
        A <= x"00000005";
        B <= x"00000003";
        Cin <= '0';
        wait for 10 ns;

        assert (Sum = x"00000008")
            report "ERROR: Add test 1 failed (5+3)" severity error;

        -- TEST 2: FFFFFFFF + 1 = 00000000 with carry out = 1
        A <= x"FFFFFFFF";
        B <= x"00000001";
        Cin <= '0';
        wait for 10 ns;

        assert (Sum = x"00000000")
            report "ERROR: Add test 2 failed (wrap around)" severity error;

        assert (Cout = '1')
            report "ERROR: Add test 2 carry failed" severity error;


        -- TEST 3: Random check 12345678 + 11111111 = 0x23456789
        A <= x"12345678";
        B <= x"11111111";
        Cin <= '0';
        wait for 10 ns;

        assert (Sum = x"23456789")
            report "ERROR: Add test 3 failed" severity error;


        ------------------------------------------------------------
        report "All adder32 tests PASSED successfully!";
        wait;
    end process;

end sim;
