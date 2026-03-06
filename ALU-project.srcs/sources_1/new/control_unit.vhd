library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    Port (
        opcode    : in  STD_LOGIC_VECTOR(3 downto 0);

        -- arithmetic
        en_add    : out STD_LOGIC;
        en_sub    : out STD_LOGIC;
        en_inc    : out STD_LOGIC;
        en_dec    : out STD_LOGIC;

        -- logic
        en_and    : out STD_LOGIC;
        en_or     : out STD_LOGIC;
        en_not    : out STD_LOGIC;

        -- shifts / rotates
        en_sll    : out STD_LOGIC;   -- shift left
        en_srl    : out STD_LOGIC;   -- shift right
        en_rol    : out STD_LOGIC;   -- rotate left
        en_ror    : out STD_LOGIC;   -- rotate right

        -- supplementary arithmetic
        en_mul    : out STD_LOGIC;
        en_div    : out STD_LOGIC
    );
end control_unit;

architecture Behavioral of control_unit is
begin

    process(opcode)
    begin
        -- default: all disabled
        en_add <= '0'; en_sub <= '0'; en_inc <= '0'; en_dec <= '0';
        en_and <= '0'; en_or  <= '0'; en_not <= '0';
        en_sll <= '0'; en_srl <= '0'; en_rol <= '0'; en_ror <= '0';
        en_mul <= '0'; en_div <= '0';

        case opcode is
            when "0000" =>  -- ADD
                en_add <= '1';

            when "0001" =>  -- SUB
                en_sub <= '1';

            when "0010" =>  -- INC
                en_inc <= '1';

            when "0011" =>  -- DEC
                en_dec <= '1';

            when "0100" =>  -- AND
                en_and <= '1';

            when "0101" =>  -- OR
                en_or  <= '1';

            when "0110" =>  -- NOT
                en_not <= '1';

            when "0111" =>  -- SHIFT LEFT
                en_sll <= '1';

            when "1000" =>  -- SHIFT RIGHT
                en_srl <= '1';

            when "1001" =>  -- ROTATE LEFT
                en_rol <= '1';

            when "1010" =>  -- ROTATE RIGHT
                en_ror <= '1';

            when "1011" =>  -- MULTIPLICATION
                en_mul <= '1';

            when "1100" =>  -- DIVISION
                en_div <= '1';

            when others =>
                -- invalid opcode: all remains '0'
                null;
        end case;
    end process;

end Behavioral;
