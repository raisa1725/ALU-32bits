library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity subtractor32 is
    Port (
        A    : in  STD_LOGIC_VECTOR(31 downto 0);
        B    : in  STD_LOGIC_VECTOR(31 downto 0);
        Diff : out STD_LOGIC_VECTOR(31 downto 0);
        Cout : out STD_LOGIC
    );
end subtractor32;

architecture Structural of subtractor32 is

    component adder32
        Port (
            A, B  : in  STD_LOGIC_VECTOR(31 downto 0);
            Cin   : in  STD_LOGIC;
            Sum   : out STD_LOGIC_VECTOR(31 downto 0);
            Cout  : out STD_LOGIC
        );
    end component;

    signal B_inverted : STD_LOGIC_VECTOR(31 downto 0);

begin
    B_inverted <= not B;

    SUB_ADD: adder32
        port map(
            A    => A,
            B    => B_inverted,
            Cin  => '1',            -- +1 for two's complement
            Sum  => Diff,
            Cout => Cout
        );

end Structural;
