library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_basys3 is
    Port (
        clk   : in  STD_LOGIC;
        btnC  : in  STD_LOGIC;               -- reset
        sw    : in  STD_LOGIC_VECTOR(15 downto 0);
        an    : out STD_LOGIC_VECTOR(3 downto 0);
        seg   : out STD_LOGIC_VECTOR(6 downto 0)
    );
end top_basys3;

architecture Behavioral of top_basys3 is

    signal alu_result  : STD_LOGIC_VECTOR(31 downto 0);
    signal display_val : STD_LOGIC_VECTOR(15 downto 0);

    signal Z, N, C, V  : STD_LOGIC;

begin

    ------------------------------------------------------------------
    -- ALU32 INSTANCE (YOUR REAL ALU)
    ------------------------------------------------------------------
    ALU_INST: entity work.alu32
        port map (
            clk     => clk,
            reset   => btnC,
            opcode  => sw(15 downto 12),   -- opcode from switches
            data_in => (31 downto 16 => '0') & sw(15 downto 0),
            result  => alu_result,
            Z => Z,
            N => N,
            C => C,
            V => V
        );

    ------------------------------------------------------------------
    -- DISPLAY WINDOW SELECTOR
    ------------------------------------------------------------------
    DISP_MUX: entity work.display_mux
        port map (
            sel         => sw(1 downto 0),
            alu_result  => alu_result,
            display_val => display_val
        );

    ------------------------------------------------------------------
    -- SEVEN SEGMENT DRIVER
    ------------------------------------------------------------------
    SEVENSEG: entity work.seven_seg_driver
        port map (
            clk   => clk,
            value => display_val,
            an    => an,
            seg   => seg
        );

end Behavioral;
