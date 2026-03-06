library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity incrementer32 is
    Port (
        A    : in  STD_LOGIC_VECTOR(31 downto 0);
        R    : out STD_LOGIC_VECTOR(31 downto 0);
        Cout : out STD_LOGIC
    );
end incrementer32;

architecture Behavioral of incrementer32 is
    signal result_u : unsigned(31 downto 0);
begin

    result_u <= unsigned(A) + 1;

    R    <= std_logic_vector(result_u);
    Cout <= '1' when result_u = 0 else '0';

end Behavioral;
