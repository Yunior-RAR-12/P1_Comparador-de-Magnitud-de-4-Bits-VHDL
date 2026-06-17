library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity comparador4bits is
    Port ( 
        A     : in  STD_LOGIC_VECTOR (3 downto 0); -- Bus de entrada A (Pines 7, 5, 3, 1)
        B     : in  STD_LOGIC_VECTOR (3 downto 0); -- Bus de entrada B (Pines 17, 15, 13, 9)
        mayor : out STD_LOGIC;                    -- Salida A > B (Pin 19 - LED Azul)
        menor : out STD_LOGIC;                    -- Salida A < B (Pin 23 - LED Rojo)
        igual : out STD_LOGIC                     -- Salida A = B (Pin 21 - LED Verde)
    );
end comparador4bits;

architecture Behavioral of comparador4bits is
begin
    
    mayor <= '1' when (A > B) else '0'; -- Se activa si A es superior a B [cite: 8]
    menor <= '1' when (A < B) else '0'; -- Se activa si A es inferior a B [cite: 8]
    igual <= '1' when (A = B) else '0'; -- Se activa si todos los bits son idénticos [cite: 9]
    
end Behavioral;