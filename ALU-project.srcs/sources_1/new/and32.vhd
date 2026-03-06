library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and32 is
    Port (
        A : in  STD_LOGIC_VECTOR(31 downto 0);
        B : in  STD_LOGIC_VECTOR(31 downto 0);
        R : out STD_LOGIC_VECTOR(31 downto 0)
    );
end and32;

architecture Behavioral of and32 is
begin
    R <= A and B;
end Behavioral;
