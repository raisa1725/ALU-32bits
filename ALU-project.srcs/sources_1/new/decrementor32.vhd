library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decrementor32 is
    Port (
        A     : in  STD_LOGIC_VECTOR(31 downto 0);
        R     : out STD_LOGIC_VECTOR(31 downto 0);
        Cout  : out STD_LOGIC
    );
end decrementor32;

architecture Structural of decrementor32 is

    component adder32
        Port ( A, B : in STD_LOGIC_VECTOR(31 downto 0);
               Cin  : in STD_LOGIC;
               Sum  : out STD_LOGIC_VECTOR(31 downto 0);
               Cout : out STD_LOGIC );
    end component;

    signal minus_one : STD_LOGIC_VECTOR(31 downto 0);

begin
    minus_one <= (others => '1');  -- 111...111 = -1 in two's complement

    DEC1: adder32
        port map(
            A    => A,
            B    => minus_one,
            Cin  => '0',
            Sum  => R,
            Cout => Cout
        );

end Structural;
