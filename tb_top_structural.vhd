library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_top_structural is
end tb_top_structural;

architecture Behavioral of tb_top_structural is

    signal D : STD_LOGIC_VECTOR(5 downto 0);
    signal Q : STD_LOGIC_VECTOR(1 downto 0);

begin

    -- Device Under Test
    DUT: entity work.top_structural
        port map (
            D => D,
            Q => Q
        );

    -- Stimulus process
    stim_proc: process
        variable expected : integer;
        variable q_int    : integer;
    begin
        -- Test all 6-bit values
        for i in 0 to 63 loop
            D <= std_logic_vector(to_unsigned(i, 6));
            wait for 10 ns;

            expected := i mod 3;
            q_int    := to_integer(unsigned(Q));

            assert q_int = expected
                report "ERROR: D=" & integer'image(i) &
                       " expected=" & integer'image(expected) &
                       " got=" & integer'image(q_int)
                severity error;
        end loop;

        report "Simulation finished successfully – ALL TESTS PASSED"
            severity note;

        wait;
    end process;

end Behavioral;