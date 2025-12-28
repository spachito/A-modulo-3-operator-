library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity rem3 is
    Port (
        a : in  STD_LOGIC_VECTOR(2 downto 0); --o 3bit arithmos eisodou
        q : out STD_LOGIC_VECTOR(1 downto 0) --to ipoloipo tis diairesis
    );
end rem3;

architecture Behavioral of rem3 is
begin
    process(a)
        variable val : integer;
    begin
        val := to_integer(unsigned(a)) mod 3; --a mod 3
        q <= std_logic_vector(to_unsigned(val, 2)); --metatropi akeraiou se unsigned 2bit
    end process;
end Behavioral;