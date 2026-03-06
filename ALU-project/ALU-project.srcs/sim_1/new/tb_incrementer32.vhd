library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_incrementer32 is
end tb_incrementer32;

architecture sim of tb_incrementer32 is

    signal A    : STD_LOGIC_VECTOR(31 downto 0);
    signal R    : STD_LOGIC_VECTOR(31 downto 0);
    signal Cout : STD_LOGIC;

begin

    UUT: entity work.incrementer32
        port map (
            A    => A,
            R    => R,
            Cout => Cout
        );

    process
    begin
        -- TEST 1: simple increment
        A <= "00000000000000000000000000000101";  -- 5
        wait for 10 ns;

        assert (R = "00000000000000000000000000000110")
            report "ERROR: increment test 1 failed!" severity error;

        -- TEST 2: overflow wrap
        A <= "11111111111111111111111111111111";  -- 0xFFFFFFFF
        wait for 10 ns;

        assert (R = "00000000000000000000000000000000")
            report "ERROR: increment test 2 failed!" severity error;

        -- TEST 3: binary pattern
        A <= "10011001100110011001100110011001";  
        wait for 10 ns;

        assert (R = "10011001100110011001100110011010")
            report "ERROR: increment test 3 failed!" severity error;

        report "All incrementer32 tests PASSED!";
        wait;
    end process;

end sim;
