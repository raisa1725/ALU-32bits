library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder32 is
    Port (
        A    : in  STD_LOGIC_VECTOR(31 downto 0);
        B    : in  STD_LOGIC_VECTOR(31 downto 0);
        Cin  : in  STD_LOGIC;
        Sum  : out STD_LOGIC_VECTOR(31 downto 0);
        Cout : out STD_LOGIC
    );
end adder32;

architecture Structural of adder32 is

    component full_adder_1bit
        Port ( A, B, Cin : in STD_LOGIC;
               Sum       : out STD_LOGIC;
               Cout      : out STD_LOGIC );
    end component;

    signal carry : STD_LOGIC_VECTOR(32 downto 0);

begin

    carry(0) <= Cin;

    gen_adders : for i in 0 to 31 generate
        FA : full_adder_1bit
            port map(
                A    => A(i),
                B    => B(i),
                Cin  => carry(i),
                Sum  => Sum(i),
                Cout => carry(i+1)
            );
    end generate;

    Cout <= carry(32);

end Structural;
