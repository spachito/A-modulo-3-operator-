library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_forloop is
    Port (
        D  : in  STD_LOGIC_VECTOR(5 downto 0); --arithmos input
        Q  : out STD_LOGIC_VECTOR(1 downto 0) --ipoloipo
    );
end top_forloop;

architecture Behavioral of top_forloop is
begin
    process(D)
        variable r : integer := 0; --endiameso ipoloipo
    begin
        r := 0;
        for i in 5 downto 0 loop
            r := (r * 2 + to_integer(unsigned(D(i downto i)))) mod 3; -- aristeri olistisi kai pairnoyme trexon bit toy D
        end loop;
        Q <= std_logic_vector(to_unsigned(r, 2));
    end process;
end Behavioral;