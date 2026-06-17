library ieee;
use ieee.std_logic_1164.all;
use IEEE.NUMERIC_STD.ALL;
entity myfir is
    generic (
        NBIT : integer := 10);
      port (
        CLK     : in  std_logic;
        RST_n   : in  std_logic;
        VIN     : in  std_logic;
        VOUT    : out std_logic;
        DIN     : in  std_logic_vector(NBIT-1 downto 0);
        DOUT    : out std_logic_vector(NBIT-1 downto 0);
        B0      : in  std_logic_vector(NBIT-1 downto 0);
        B1      : in  std_logic_vector(NBIT-1 downto 0);
        B2      : in  std_logic_vector(NBIT-1 downto 0);
        B3      : in  std_logic_vector(NBIT-1 downto 0);
        B4      : in  std_logic_vector(NBIT-1 downto 0);
        B5      : in  std_logic_vector(NBIT-1 downto 0);
        B6      : in  std_logic_vector(NBIT-1 downto 0);
        B7      : in  std_logic_vector(NBIT-1 downto 0);
        B8      : in  std_logic_vector(NBIT-1 downto 0);
        B9      : in  std_logic_vector(NBIT-1 downto 0);
        B10     : in  std_logic_vector(NBIT-1 downto 0)
        );
end myfir;

architecture Behavioral of myfir is
    subtype Num_Of_FF is natural range 0 to NBIT-1;
	type FF_array is array(Num_Of_FF) of std_logic_vector(NBIT-1 downto 0); 
    subtype Num_Of_M is natural range 0 to NBIT;
    type M_array is array(Num_Of_M) of signed((2*NBIT)-1 downto 0); 
    subtype Num_Of_A is natural range 0 to NBIT-1;
    type A_array is array(Num_Of_A) of signed((2*NBIT)-1 downto 0);
    signal DIN_FF  : std_logic_vector(NBIT-1 downto 0);
    signal temp_dout : std_logic:='0';
	signal FF : FF_array;
    signal M : M_array;
    signal Temp : M_array;
    signal A : A_array;
begin

    M(0)  <= signed(B0)  * signed(DIN_FF);
    M(1)  <= signed(B1)  * signed(FF(0));
    M(2)  <= signed(B2)  * signed(FF(1));
    M(3)  <= signed(B3)  * signed(FF(2));
    M(4)  <= signed(B4)  * signed(FF(3));
    M(5)  <= signed(B5)  * signed(FF(4));
    M(6)  <= signed(B6)  * signed(FF(5));
    M(7)  <= signed(B7)  * signed(FF(6));
    M(8)  <= signed(B8)  * signed(FF(7));
    M(9)  <= signed(B9)  * signed(FF(8));
    M(10) <= signed(B10) * signed(FF(9));

    Temp(0) <= shift_left(shift_right(M(0) , 11) , 2);
    Temp(1) <= shift_left(shift_right(M(1) , 11) , 2);
    Temp(2) <= shift_left(shift_right(M(2) , 11) , 2);
    Temp(3) <= shift_left(shift_right(M(3) , 11) , 2);
    Temp(4) <= shift_left(shift_right(M(4) , 11) , 2);
    Temp(5) <= shift_left(shift_right(M(5) , 11) , 2);
    Temp(6) <= shift_left(shift_right(M(6) , 11) , 2);
    Temp(7) <= shift_left(shift_right(M(7) , 11) , 2);
    Temp(8) <= shift_left(shift_right(M(8) , 11) , 2);
    Temp(9) <= shift_left(shift_right(M(9) , 11) , 2);
    Temp(10)<= shift_left(shift_right(M(10), 11) , 2);

    A(0)  <= (Temp(0)  + Temp(1));
    A(1)  <= (A(0)     + Temp(2));
    A(2)  <= (A(1)     + Temp(3));
    A(3)  <= (A(2)     + Temp(4));
    A(4)  <= (A(3)     + Temp(5));
    A(5)  <= (A(4)     + Temp(6));
    A(6)  <= (A(5)     + Temp(7));
    A(7)  <= (A(6)     + Temp(8));
    A(8)  <= (A(7)     + Temp(9));
    A(9)  <= (A(8)     + Temp(10));

    process(CLK, RST_n)
    begin
        if RST_n = '0' then
            DIN_FF     <= (others => '0');
            FF(0)      <= (others => '0');
            FF(1)      <= (others => '0');
            FF(2)      <= (others => '0');
            FF(3)      <= (others => '0');
            FF(4)      <= (others => '0');
            FF(5)      <= (others => '0');
            FF(6)      <= (others => '0');
            FF(7)      <= (others => '0');
            FF(8)      <= (others => '0');
            FF(9)      <= (others => '0');
            DOUT       <= (others => '0');
            VOUT       <= '0';
        end if;
        if CLK'event and CLK = '1' then
            if VIN = '1' then
                DIN_FF    <= DIN;
                FF(0)     <= DIN_FF;
                FF(1)     <= FF(0);
                FF(2)     <= FF(1);
                FF(3)     <= FF(2);
                FF(4)     <= FF(3);
                FF(5)     <= FF(4);
                FF(6)     <= FF(5);
                FF(7)     <= FF(6);
                FF(8)     <= FF(7);
                FF(9)     <= FF(8);
                DOUT      <= std_logic_vector(A(9)(9 downto 0));  
                temp_dout <= VIN;  
                VOUT      <= temp_dout;
            else
                DOUT      <= std_logic_vector(A(9)(9 downto 0));
                temp_dout <= VIN;  
                VOUT      <= temp_dout;                
            end if;

        end if;
    end process;
end Behavioral;