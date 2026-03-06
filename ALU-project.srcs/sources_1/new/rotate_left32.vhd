library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rotate_left32 is
    Port (
        A : in  STD_LOGIC_VECTOR(31 downto 0);
        R : out STD_LOGIC_VECTOR(31 downto 0)
    );
end rotate_left32;

architecture Behavioral of rotate_left32 is
begin
    -- rotate left by 1 bit
    R <= A(30 downto 0) & A(31);
end Behavioral;
