library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity shift_left32 is
    Port (
        A      : in  STD_LOGIC_VECTOR(31 downto 0);
        R      : out STD_LOGIC_VECTOR(31 downto 0);
        Cout   : out STD_LOGIC             -- bit shifted out (MSB)
    );
end shift_left32;

architecture Behavioral of shift_left32 is
begin
    -- Logical shift left: insert '0' in LSB, move bits towards MSB
    R    <= A(30 downto 0) & '0';
    Cout <= A(31);  -- the bit that was in MSB before shift
end Behavioral;
