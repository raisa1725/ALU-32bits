library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu32 is
    Port (
        clk     : in  STD_LOGIC;
        reset   : in  STD_LOGIC;
        opcode  : in  STD_LOGIC_VECTOR(3 downto 0);
        data_in : in  STD_LOGIC_VECTOR(31 downto 0);

        result  : out STD_LOGIC_VECTOR(31 downto 0);
        Z       : out STD_LOGIC;
        N       : out STD_LOGIC;
        C       : out STD_LOGIC;
        V       : out STD_LOGIC
    );
end alu32;

architecture Behavioral of alu32 is
    -- CONTROL SIGNALS
    signal en_add, en_sub, en_inc, en_dec : STD_LOGIC;
    signal en_and, en_or, en_not          : STD_LOGIC;
    signal en_sll, en_srl, en_rol, en_ror : STD_LOGIC;
    signal en_mul, en_div                 : STD_LOGIC;

    -- ACCUMULATOR
    signal acc_out  : STD_LOGIC_VECTOR(31 downto 0);

    -- OUTPUTS FROM MODULES
    signal add_res, sub_res, inc_res, dec_res       : STD_LOGIC_VECTOR(31 downto 0);
    signal and_res, or_res, not_res                 : STD_LOGIC_VECTOR(31 downto 0);
    signal neg_res                                   : STD_LOGIC_VECTOR(31 downto 0);
    signal shl_res, shr_res                          : STD_LOGIC_VECTOR(31 downto 0);
    signal rol_res, ror_res                          : STD_LOGIC_VECTOR(31 downto 0);
    signal mul_res, div_res                          : STD_LOGIC_VECTOR(31 downto 0);

    -- CARRY / OVERFLOW
    signal add_cout, sub_cout, inc_cout, dec_cout : STD_LOGIC;
    signal shl_cout, shr_cout, rol_cout, ror_cout : STD_LOGIC;

    signal flag_C, flag_V : STD_LOGIC;

    -- MULTIPLY / DIVIDE CONTROL
    signal mul_done, div_done : STD_LOGIC;

    -- RESULT SELECTION
    signal alu_out : STD_LOGIC_VECTOR(31 downto 0);

begin

    -- CONTROL UNIT
    CTRL: entity work.control_unit
        port map (
            opcode => opcode,
            en_add => en_add,
            en_sub => en_sub,
            en_inc => en_inc,
            en_dec => en_dec,
            en_and => en_and,
            en_or  => en_or,
            en_not => en_not,
            en_sll => en_sll,
            en_srl => en_srl,
            en_rol => en_rol,
            en_ror => en_ror,
            en_mul => en_mul,
            en_div => en_div
        );

    -- ACCUMULATOR
    ACCU: entity work.accumulator
        port map (
            clk      => clk,
            reset    => reset,
            load     => '1',
            data_in  => alu_out,
            data_out => acc_out
        );

    -- ARITHMETIC
    ADDER: entity work.adder32
        port map (
            A    => acc_out,
            B    => data_in,
            Cin  => '0',
            Sum  => add_res,
            Cout => add_cout
        );

    SUBTR: entity work.subtractor32
        port map (
            A    => acc_out,
            B    => data_in,
            Diff => sub_res,
            Cout => sub_cout
        );

    INC: entity work.incrementor32
        port map (A => acc_out, R => inc_res, Cout => inc_cout);

    DEC: entity work.decrementor32
        port map (A => acc_out, R => dec_res, Cout => dec_cout);

    NEG: entity work.negation32
        port map(A => acc_out, R => neg_res, Cout => open);

    -- LOGIC
    ANDU: entity work.and32 port map(A => acc_out, B => data_in, R => and_res);
    ORU : entity work.or32  port map(A => acc_out, B => data_in, R => or_res);
    NOTU: entity work.not32 port map(A => acc_out, R => not_res);

    -- SHIFTS
    SHL: entity work.shift_left32 port map(A => acc_out, R => shl_res, Cout => shl_cout);

    SHR: entity work.shift_right32 port map(A => acc_out, R => shr_res, Cout => shr_cout);
    
    -- ROTATES
    ROL: entity work.rotate_left32 port map (A => acc_out, R => rol_res);

    ROR: entity work.rotate_right32 port map (A => acc_out, R => ror_res);

    -- MULTIPLY & DIVIDE
    MUL: entity work.multiplier
        port map (
            clk  => clk,
            start => en_mul,
            A => acc_out,
            B => data_in,
            done => mul_done,
            R => mul_res
        );

    DIV: entity work.divider
        port map (
            clk  => clk,
            start => en_div,
            A => acc_out,
            B => data_in,
            done => div_done,
            Q => div_res,
            R => open
        );

    -- RESULT SELECTOR (MUX)
    alu_out <=
        add_res when en_add = '1' else
        sub_res when en_sub = '1' else
        inc_res when en_inc = '1' else
        dec_res when en_dec = '1' else
        and_res when en_and = '1' else
        or_res  when en_or  = '1' else
        not_res when en_not = '1' else
        shl_res when en_sll = '1' else
        shr_res when en_srl = '1' else
        rol_res when en_rol = '1' else
        ror_res when en_ror = '1' else
        mul_res when en_mul = '1' and mul_done = '1' else
        div_res when en_div = '1' and div_done = '1' else
        acc_out;

    -- FLAG LOGIC
    flag_C <= add_cout or sub_cout or
              inc_cout or dec_cout or
              shl_cout or shr_cout;

    flag_V <= '0';

    FLAGS: entity work.flag_logic
        port map (
            result      => alu_out,
            carry_in    => flag_C,
            overflow_in => flag_V,
            Z => Z,
            N => N,
            C => C,
            V => V
        );

    result <= alu_out;

end Behavioral;
