library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_structural is
    Port (
        D : in  STD_LOGIC_VECTOR(5 downto 0); --arithmos eisodou 6 bit
        Q : out STD_LOGIC_VECTOR(1 downto 0) --ipoloipo diairesis
    );
end top_structural;

architecture Structural of top_structural is

    component rem3 --ipokikloma rem3
        Port (
            a : in  STD_LOGIC_VECTOR(2 downto 0); --idio entity
            q : out STD_LOGIC_VECTOR(1 downto 0)
        );
    end component;

    
    type rem_array is array (0 to 6) of STD_LOGIC_VECTOR(1 downto 0); --array me 7 stoixeia 2 bit to kathena
    signal r : rem_array; --ipoloipo

begin

    
    r(0) <= "00"; --arxiko ipoloipo

    gen: for i in 0 to 5 generate --dimiourgia antigrafon rem3
        signal a_sig : STD_LOGIC_VECTOR(2 downto 0); --sima
    begin
        a_sig <= r(i) & D(5 - i); --2 bits tou proigoumenou ipoloipoy kai 1 bit apo to D

        u: rem3 --instatiation tou rem3
            port map (
                a => a_sig,
                q => r(i+1)
            );
    end generate;

   
    Q <= r(6); --teliko ipoloipo

end Structural;
