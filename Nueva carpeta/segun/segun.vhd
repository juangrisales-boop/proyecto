 library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity segun is
 port (
        clk     : in std_logic;  -- reloj fpga 
        reset   : in std_logic;  -- boton para 0:00 (enviar '0' para activar)
        start   : in std_logic;  -- boton para iniciar (enviar '0' para activar)
        stop    : in std_logic;  -- boton para pausar (enviar '0' para activar)
        min : out std_logic_vector(6 downto 0); 
        dec : out std_logic_vector(6 downto 0); 
        uni : out std_logic_vector(6 downto 0);  
        dp  : out std_logic  
    );
end segun;

architecture a of segun is

    signal clk_1s : std_logic;
    signal running : std_logic := '0'; 
     
    signal m_uni : unsigned(3 downto 0) := (others => '0');
    signal s_dec : unsigned(3 downto 0) := (others => '0');
    signal s_uni : unsigned(3 downto 0) := (others => '0');
     
    component divisor
    port ( clk, reset : in std_logic; slow_clk: out std_logic );
    end component;

begin
    dp <= '0';

    --  divisor usa reset '1', aqui lo invertimos para el boton
    reloj_lento: divisor port map (clk => clk, reset => not reset, slow_clk => clk_1s); 

    -- control de start y stop ajustado para botones (active-low)
    process(clk, reset) 
    begin
    if reset = '0' then -- boton presionado envia '0'
      running <= '0'; 
     elsif rising_edge(clk) then
     if start = '0' then -- boton presionado envia '0'
     running <= '1'; 
     elsif stop = '0' then -- boton presionado envia '0'
     running <= '0'; 
     end if;
    end if;
    end process;
     
    -- logica de conteo (se mantiene igual, solo cambia la activacion del reset)
    process(clk_1s, reset)
    begin
      if reset = '0' then 
            m_uni <= (others => '0');
            s_dec <= (others => '0');
            s_uni <= (others => '0');
            
        elsif rising_edge(clk_1s) then 
        if running = '1' then 
                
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

    -- decodificadores  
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
                        
end a;