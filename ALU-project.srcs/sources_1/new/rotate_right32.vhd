library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rotate_right32 is
    Port (
        A : in  STD_LOGIC_VECTOR(31 downto 0);
        R : out STD_LOGIC_VECTOR(31 downto 0)
    );
end rotate_right32;

architecture Behavioral of rotate_right32 is
begin
    -- rotate right by 1 bit
    R <= A(0) & A(31 downto 1);
end Behavioral;