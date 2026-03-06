library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity shift_right32 is
    Port (
        A      : in  STD_LOGIC_VECTOR(31 downto 0);
        R      : out STD_LOGIC_VECTOR(31 downto 0);
        Cout   : out STD_LOGIC             -- bit shifted out (LSB)
    );
end shift_right32;

architecture Behavioral of shift_right32 is
begin
    -- Logical shift right: insert '0' in MSB, move bits towards LSB
    R    <= '0' & A(31 downto 1);
    Cout <= A(0);  -- the bit that was in LSB before shift
end Behavioral;
