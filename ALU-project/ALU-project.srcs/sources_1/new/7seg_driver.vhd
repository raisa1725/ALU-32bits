library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity seven_seg_driver is
    Port (
        clk   : in  STD_LOGIC;
        value : in  STD_LOGIC_VECTOR(15 downto 0);
        an    : out STD_LOGIC_VECTOR(3 downto 0);
        seg   : out STD_LOGIC_VECTOR(6 downto 0)
    );
end seven_seg_driver;

architecture Behavioral of seven_seg_driver is
    signal refresh_cnt : unsigned(19 downto 0) := (others => '0');
    signal digit_sel  : unsigned(1 downto 0);
    signal hex_digit  : STD_LOGIC_VECTOR(3 downto 0);
begin

    process(clk)
    begin
        if rising_edge(clk) then
            refresh_cnt <= refresh_cnt + 1;
        end if;
    end process;

    digit_sel <= refresh_cnt(19 downto 18);

    process(digit_sel, value)
    begin
        case digit_sel is
            when "00" =>
                an <= "1110";
                hex_digit <= value(3 downto 0);
            when "01" =>
                an <= "1101";
                hex_digit <= value(7 downto 4);
            when "10" =>
                an <= "1011";
                hex_digit <= value(11 downto 8);
            when others =>
                an <= "0111";
                hex_digit <= value(15 downto 12);
        end case;
    end process;

    decoder: entity work.hex_to_7seg
        port map (
            hex => hex_digit,
            seg => seg
        );
end Behavioral;
