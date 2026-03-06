library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity display_mux is
    Port (
        sw          : in  STD_LOGIC_VECTOR(1 downto 0);
        alu_result  : in  STD_LOGIC_VECTOR(31 downto 0);
        display_val : out STD_LOGIC_VECTOR(15 downto 0)
    );
end display_mux;

architecture Behavioral of display_mux is
begin
    process(sw, alu_result)
    begin
        case sw is
            when "00" =>
                display_val <= alu_result(15 downto 0);
            when "01" =>
                display_val <= alu_result(31 downto 16);
            when others =>
                display_val <= (others => '0');
        end case;
    end process;
end Behavioral;
