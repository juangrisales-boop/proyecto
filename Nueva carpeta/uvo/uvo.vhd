 library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity uvo is
    port (
        clk     : in std_logic;  -- reloj de 50mhz de la fpga
        btn     : in std_logic;  -- boton fisico  
        min     : out std_logic_vector(6 downto 0);
        dec     : out std_logic_vector(6 downto 0);
        uni     : out std_logic_vector(6 downto 0);
        dp      : out std_logic  -- punto decimal para separar minutos
    );
end uvo;

architecture b of uvo is

    signal clk_1s : std_logic;
    signal running : std_logic := '0'; -- bandera para play/pausa
    signal reset_interno : std_logic := '0'; -- señal de reset generada por software
    
    signal btn_ant : std_logic := '1'; -- guarda el estado anterior del boton
    signal cuenta_2s : integer range 0 to 100000000 := 0; -- contador de ciclos para los 2s

    signal m_uni : unsigned(3 downto 0) := (others => '0');
    signal s_dec : unsigned(3 downto 0) := (others => '0');
    signal s_uni : unsigned(3 downto 0) := (others => '0');

    -- componente para bajar la frecuencia a 1hz
    component divisor
    port ( clk, reset : in std_logic; slow_clk: out std_logic );
    end component;

begin

    -- encendemos el punto decimal permanentemente  
    dp <= '0';

    reloj_lento: divisor port map (clk => clk, reset => '0', slow_clk => clk_1s);

    -- proceso para detectar si el boton se pulsa o se mantiene presionado
    process(clk)
    begin
        if rising_edge(clk) then
        btn_ant <= btn; 

        -- logica para el reset  
        if btn = '0' then
         if cuenta_2s < 100000000 then
         cuenta_2s <= cuenta_2s + 1;
         reset_interno <= '0';
         else
         reset_interno <= '1'; -- activa el reset despues de 2 segundos
         running <= '0'; -- detiene el conteo al resetear
         end if;
         else
         cuenta_2s <= 0; -- si suelta el boton antes de los 2s, reinicia el contador
			reset_interno <= '0';
         end if;

         -- logica para start/stop  
         if btn = '0' and btn_ant = '1' then
         running <= not running; -- cambia de estado  
         end if;

        end if;
    end process;
 
    -- proceso de conteo de tiempo ( 
    process(clk_1s, reset_interno)
    begin
        if reset_interno = '1' then
            m_uni <= (others => '0');
            s_dec <= (others => '0');
            s_uni <= (others => '0');
            
        elsif rising_edge(clk_1s) then
            if running = '1' then -- solo cuenta si no esta en pausa
               if s_uni = 9 then
               s_uni <= (others => '0');
               if s_dec = 5 then
               s_dec <= (others => '0');
               if m_uni = 9 then
               m_uni <= (others => '0');
               else
               m_uni <= m_uni + 1;
               end if;
               else
               s_dec <= s_dec + 1;
               end if;
               else
               s_uni <= s_uni + 1;
               end if;
            end if;
        end if;
    end process;
 
    -- decodificadores para los displays de 7 segmentos  
    with m_uni select
        min <= "1000000" when "0000", "1111001" when "0001", "0100100" when "0010",
               "0110000" when "0011", "0011001" when "0100", "0010010" when "0101",
               "0000010" when "0110", "1111000" when "0111", "0000000" when "1000",
               "0010000" when "1001", "1111111" when others;

    with s_dec select
        dec <= "1000000" when "0000", "1111001" when "0001", "0100100" when "0010",
               "0110000" when "0011", "0011001" when "0100", "0010010" when "0101",
               "1111111" when others;

    with s_uni select
        uni <= "1000000" when "0000", "1111001" when "0001", "0100100" when "0010",
               "0110000" when "0011", "0011001" when "0100", "0010010" when "0101",
               "0000010" when "0110", "1111000" when "0111", "0000000" when "1000",
               "0010000" when "1001", "1111111" when others;

end b;