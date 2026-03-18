 LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY divisor IS
PORT (
clk : IN std_logic;
reset : IN std_logic;
slow_clk: OUT std_logic
);
END divisor;

ARCHITECTURE Behavioral OF divisor IS
SIGNAL div : UNSIGNED(25 DOWNTO 0) := (others => '0');
BEGIN

PROCESS(clk, reset)
BEGIN
IF reset = '1' THEN
div <= (others => '0');
ELSIF rising_edge(clk) THEN
div <= div + 1;
END IF;
END PROCESS;

slow_clk <= div(25); -- este es pa la frecuencia deseada

END Behavioral;