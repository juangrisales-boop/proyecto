 library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity micro is
    port (
        clk      : in std_logic;  -- reloj maestro de la fpga
        reset    : in std_logic;  -- reset general del sistema
        sensor   : in std_logic;  -- entrada del sensor (detecta presencia)
        alarma   : out std_logic; -- se activa al pasar los 35 segundos
        exito    : out std_logic; -- se activa si se sale antes de los 35 segundos
        t_base   : out std_logic_vector(13 downto 0); -- displays para tiempo base
        t_extra  : out std_logic_vector(13 downto 0)  -- displays para tiempo extra
    );
end micro;

architecture m of micro is

    signal clk_1s : std_logic; -- señal de reloj de 1 segundo
    
    -- señales para los digitos del tiempo base  
    signal b_unid : unsigned(3 downto 0) := (others => '0');
    signal b_dec  : unsigned(3 downto 0) := (others => '0');
    
    -- señales para los digitos del tiempo extra  
    signal e_unid : unsigned(3 downto 0) := (others => '0');
    signal e_dec  : unsigned(3 downto 0) := (others => '0');

    -- componente para reducir la frecuencia del reloj
    component divisor
        port ( clk, reset : in std_logic; slow_clk: out std_logic );
    end component;

begin

    -- instancia del divisor para obtener el pulso de 1 segundo
    reloj_lento: divisor port map (clk => clk, reset => reset, slow_clk => clk_1s);

    -- proceso principal de conteo y control de estados
    process(clk_1s, reset)
    begin
        if reset = '1' then
            -- reinicio de todas las señales en caso de reset hardware
            b_unid <= (others => '0');
            b_dec  <= (others => '0');
            e_unid <= (others => '0');
            e_dec  <= (others => '0');
            alarma <= '0';
            exito <= '0';
        elsif rising_edge(clk_1s) then
            if sensor = '1' then
            -- mientras el sensor detecte algo, el exito se mantiene apagado
             exito <= '0';
                
            -- comprobacion del limite de tiempo base  
            if (b_dec = 3 and b_unid = 5) then
             alarma <= '1'; -- activacion de alarma al llegar a 35s
                    
                    -- incremento manual de los digitos del tiempo extra
             if e_unid = 9 then
             e_unid <= (others => '0');
             if e_dec = 9 then
             e_dec <= (others => '0');
             else
             e_dec <= e_dec + 1;
             end if;
             else
             e_unid <= e_unid + 1;
             end if;
             else
             alarma <= '0';
             -- incremento manual de los digitos del tiempo base
             if b_unid = 9 then
              b_unid <= (others => '0');
              b_dec <= b_dec + 1;
              else
              b_unid <= b_unid + 1;
              end if;
             end if;
            else
              -- si el sensor se apaga, verificamos si fue antes de los 35s para marcar exito
              if (b_dec > 0 or b_unid > 0) and not (b_dec = 3 and b_unid = 5) then 
              exito <= '1'; 
              else 
              exito <= '0'; 
              end if;
                
                -- limpieza de contadores y alarma al retirar el sensor
                b_unid <= (others => '0');
                b_dec  <= (others => '0');
                e_unid <= (others => '0');
                e_dec  <= (others => '0');
                alarma <= '0';
            end if;
        end if;
    end process;

    -- decodificadores para mostrar el tiempo base en los displays  
    
    with b_unid select
        t_base(6 downto 0) <= "1000000" when "0000", "1111001" when "0001", "0100100" when "0010",
                               "0110000" when "0011", "0011001" when "0100", "0010010" when "0101",
                               "0000010" when "0110", "1111000" when "0111", "0000000" when "1000",
                               "0010000" when "1001", "1111111" when others;

    with b_dec select
        t_base(13 downto 7) <= "1000000" when "0000", "1111001" when "0001", "0100100" when "0010",
                                "0110000" when "0011", "1111111" when others;

    -- decodificadores para mostrar el tiempo extra en los displays
     
    with e_unid select
        t_extra(6 downto 0) <= "1000000" when "0000", "1111001" when "0001", "0100100" when "0010",
                                "0110000" when "0011", "0011001" when "0100", "0010010" when "0101",
                                "0000010" when "0110", "1111000" when "0111", "0000000" when "1000",
                                "0010000" when "1001", "1111111" when others;

    with e_dec select
        t_extra(13 downto 7) <= "1000000" when "0000", "1111001" when "0001", "0100100" when "0010",
                                 "0110000" when "0011", "0011001" when "0100", "0010010" when "0101",
                                 "0000010" when "0110", "1111000" when "0111", "0000000" when "1000",
                                 "0010000" when "1001", "1111111" when others;

end m;