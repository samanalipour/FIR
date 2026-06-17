library ieee;
use ieee.std_logic_1164.all;
use IEEE.NUMERIC_STD.ALL;

entity myfilter is
    generic (
        NBIT : integer := 10);
      port (
        CLK     : in  std_logic;
        RST_n   : in  std_logic;
        VIN     : in  std_logic;
        VOUT    : out std_logic;
        DIN3k   : in  std_logic_vector(NBIT-1 downto 0);
        DIN3k1  : in  std_logic_vector(NBIT-1 downto 0);
        DIN3k2  : in  std_logic_vector(NBIT-1 downto 0);
        DOUT3k  : out std_logic_vector(NBIT-1 downto 0);
        DOUT3k1 : out std_logic_vector(NBIT-1 downto 0);
        DOUT3k2 : out std_logic_vector(NBIT-1 downto 0);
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
end entity myfilter;

architecture Behavioral of myfilter is
  type FF_array1 is array  (0 to 2)  of std_logic_vector(NBIT-1 downto 0);
  type FF_array2 is array  (0 to 3)  of std_logic_vector(NBIT-1 downto 0);
  type M_array   is array  (0 to 10) of signed((2*NBIT)-1 downto 0); 
  type A_array   is array  (0 to 9)  of signed((2*NBIT)-1 downto 0);
  signal DIN_FF  : FF_array1;
  signal FF_3K   : FF_array1;
  signal FF_3K_1 : FF_array1;
  signal FF_3K_2 : FF_array2;
  signal temp_dout_1, temp_dout_2, temp_dout_3 : std_logic:='0';
  signal M_3K           : M_array;
  signal M_3K_result    : M_array;
  signal M_3K_1         : M_array;
  signal M_3K_1_result  : M_array;
  signal M_3K_2         : M_array;
  signal M_3K_2_result  : M_array;

  signal Shift_3K           : M_array;
  signal Shift_3K_result    : M_array;
  signal Shift_3K_1         : M_array;
  signal Shift_3K_1_result  : M_array;
  signal Shift_3K_2         : M_array;
  signal Shift_3K_2_result  : M_array;


  signal A_3K   : A_array;
  signal A_3K_1 : A_array;
  signal A_3K_2 : A_array;
begin
 
  M_3K_result(0)  <= signed(B0)  * signed(DIN_FF(0));
  M_3K_result(1)  <= signed(B1)  * signed(FF_3K_2(0));          
  M_3K_result(2)  <= signed(B2)  * signed(FF_3K_1(0));
  M_3K_result(3)  <= signed(B3)  * signed(FF_3K(0));
  M_3K_result(4)  <= signed(B4)  * signed(FF_3K_2(1));
  M_3K_result(5)  <= signed(B5)  * signed(FF_3K_1(1));
  M_3K_result(6)  <= signed(B6)  * signed(FF_3K(1));
  M_3K_result(7)  <= signed(B7)  * signed(FF_3K_2(2));
  M_3K_result(8)  <= signed(B8)  * signed(FF_3K_1(2));
  M_3K_result(9)  <= signed(B9)  * signed(FF_3K(2));
  M_3K_result(10) <= signed(B10) * signed(FF_3K_2(3)); 
  Shift_3K_result(0) <= shift_left(shift_right(M_3K(0) , 11) , 2);
  Shift_3K_result(1) <= shift_left(shift_right(M_3K(1) , 11) , 2);
  Shift_3K_result(2) <= shift_left(shift_right(M_3K(2) , 11) , 2);
  Shift_3K_result(3) <= shift_left(shift_right(M_3K(3) , 11) , 2);
  Shift_3K_result(4) <= shift_left(shift_right(M_3K(4) , 11) , 2);
  Shift_3K_result(5) <= shift_left(shift_right(M_3K(5) , 11) , 2);
  Shift_3K_result(6) <= shift_left(shift_right(M_3K(6) , 11) , 2);
  Shift_3K_result(7) <= shift_left(shift_right(M_3K(7) , 11) , 2);
  Shift_3K_result(8) <= shift_left(shift_right(M_3K(8) , 11) , 2);
  Shift_3K_result(9) <= shift_left(shift_right(M_3K(9) , 11) , 2);
  Shift_3K_result(10)<= shift_left(shift_right(M_3K(10), 11) , 2);         
  A_3K(0)  <= (Shift_3K(0)  + Shift_3K(1));
  A_3K(1)  <= (A_3K(0)      + Shift_3K(2));
  A_3K(2)  <= (A_3K(1)      + Shift_3K(3));
  A_3K(3)  <= (A_3K(2)      + Shift_3K(4));
  A_3K(4)  <= (A_3K(3)      + Shift_3K(5));
  A_3K(5)  <= (A_3K(4)      + Shift_3K(6));
  A_3K(6)  <= (A_3K(5)      + Shift_3K(7));
  A_3K(7)  <= (A_3K(6)      + Shift_3K(8));
  A_3K(8)  <= (A_3K(7)      + Shift_3K(9));
  A_3K(9)  <= (A_3K(8)      + Shift_3K(10));

  M_3K_1_result(0)  <= signed(B0)  * signed(DIN_FF(1));
  M_3K_1_result(1)  <= signed(B1)  * signed(DIN_FF(0));
  M_3K_1_result(2)  <= signed(B2)  * signed(FF_3K_2(0));
  M_3K_1_result(3)  <= signed(B3)  * signed(FF_3K_1(0));
  M_3K_1_result(4)  <= signed(B4)  * signed(FF_3K(0));
  M_3K_1_result(5)  <= signed(B5)  * signed(FF_3K_2(1));
  M_3K_1_result(6)  <= signed(B6)  * signed(FF_3K_1(1));
  M_3K_1_result(7)  <= signed(B7)  * signed(FF_3K(1));
  M_3K_1_result(8)  <= signed(B8)  * signed(FF_3K_2(2));
  M_3K_1_result(9)  <= signed(B9)  * signed(FF_3K_1(2));
  M_3K_1_result(10) <= signed(B10) * signed(FF_3K(2)); 
  Shift_3K_1_result(0) <= shift_left(shift_right(M_3K_1(0) , 11) , 2);
  Shift_3K_1_result(1) <= shift_left(shift_right(M_3K_1(1) , 11) , 2);
  Shift_3K_1_result(2) <= shift_left(shift_right(M_3K_1(2) , 11) , 2);
  Shift_3K_1_result(3) <= shift_left(shift_right(M_3K_1(3) , 11) , 2);
  Shift_3K_1_result(4) <= shift_left(shift_right(M_3K_1(4) , 11) , 2);
  Shift_3K_1_result(5) <= shift_left(shift_right(M_3K_1(5) , 11) , 2);
  Shift_3K_1_result(6) <= shift_left(shift_right(M_3K_1(6) , 11) , 2);
  Shift_3K_1_result(7) <= shift_left(shift_right(M_3K_1(7) , 11) , 2);
  Shift_3K_1_result(8) <= shift_left(shift_right(M_3K_1(8) , 11) , 2);
  Shift_3K_1_result(9) <= shift_left(shift_right(M_3K_1(9) , 11) , 2);
  Shift_3K_1_result(10)<= shift_left(shift_right(M_3K_1(10), 11) , 2);
  A_3K_1(0)  <= (Shift_3K_1(0)  + Shift_3K_1(1));
  A_3K_1(1)  <= (A_3K_1(0)      + Shift_3K_1(2));
  A_3K_1(2)  <= (A_3K_1(1)      + Shift_3K_1(3));
  A_3K_1(3)  <= (A_3K_1(2)      + Shift_3K_1(4));
  A_3K_1(4)  <= (A_3K_1(3)      + Shift_3K_1(5));
  A_3K_1(5)  <= (A_3K_1(4)      + Shift_3K_1(6));
  A_3K_1(6)  <= (A_3K_1(5)      + Shift_3K_1(7));
  A_3K_1(7)  <= (A_3K_1(6)      + Shift_3K_1(8));
  A_3K_1(8)  <= (A_3K_1(7)      + Shift_3K_1(9));
  A_3K_1(9)  <= (A_3K_1(8)      + Shift_3K_1(10));


  M_3K_2_result(0)  <= signed(B0)  * signed(DIN_FF(2));
  M_3K_2_result(1)  <= signed(B1)  * signed(DIN_FF(1));
  M_3K_2_result(2)  <= signed(B2)  * signed(DIN_FF(0));
  M_3K_2_result(3)  <= signed(B3)  * signed(FF_3K_2(0));
  M_3K_2_result(4)  <= signed(B4)  * signed(FF_3K_1(0));
  M_3K_2_result(5)  <= signed(B5)  * signed(FF_3K(0));
  M_3K_2_result(6)  <= signed(B6)  * signed(FF_3K_2(1));
  M_3K_2_result(7)  <= signed(B7)  * signed(FF_3K_1(1));
  M_3K_2_result(8)  <= signed(B8)  * signed(FF_3K(1));
  M_3K_2_result(9)  <= signed(B9)  * signed(FF_3K_2(2));
  M_3K_2_result(10) <= signed(B10) * signed(FF_3K_1(2)); 
  Shift_3K_2_result(0) <= shift_left(shift_right(M_3K_2(0) , 11) , 2);
  Shift_3K_2_result(1) <= shift_left(shift_right(M_3K_2(1) , 11) , 2);
  Shift_3K_2_result(2) <= shift_left(shift_right(M_3K_2(2) , 11) , 2);
  Shift_3K_2_result(3) <= shift_left(shift_right(M_3K_2(3) , 11) , 2);
  Shift_3K_2_result(4) <= shift_left(shift_right(M_3K_2(4) , 11) , 2);
  Shift_3K_2_result(5) <= shift_left(shift_right(M_3K_2(5) , 11) , 2);
  Shift_3K_2_result(6) <= shift_left(shift_right(M_3K_2(6) , 11) , 2);
  Shift_3K_2_result(7) <= shift_left(shift_right(M_3K_2(7) , 11) , 2);
  Shift_3K_2_result(8) <= shift_left(shift_right(M_3K_2(8) , 11) , 2);
  Shift_3K_2_result(9) <= shift_left(shift_right(M_3K_2(9) , 11) , 2);
  Shift_3K_2_result(10)<= shift_left(shift_right(M_3K_2(10), 11) , 2);
  A_3K_2(0)  <= (Shift_3K_2(0)  + Shift_3K_2(1));
  A_3K_2(1)  <= (A_3K_2(0)      + Shift_3K_2(2));
  A_3K_2(2)  <= (A_3K_2(1)      + Shift_3K_2(3));
  A_3K_2(3)  <= (A_3K_2(2)      + Shift_3K_2(4));
  A_3K_2(4)  <= (A_3K_2(3)      + Shift_3K_2(5));
  A_3K_2(5)  <= (A_3K_2(4)      + Shift_3K_2(6));
  A_3K_2(6)  <= (A_3K_2(5)      + Shift_3K_2(7));
  A_3K_2(7)  <= (A_3K_2(6)      + Shift_3K_2(8));
  A_3K_2(8)  <= (A_3K_2(7)      + Shift_3K_2(9));
  A_3K_2(9)  <= (A_3K_2(8)      + Shift_3K_2(10));




  process(CLK, RST_n)
  begin
      if RST_n = '0' then
        DIN_FF      <= (others => (others => '0'));
        FF_3K       <= (others => (others => '0'));
        FF_3K_1     <= (others => (others => '0'));
        FF_3K_2     <= (others => (others => '0'));
        DOUT3k      <= (others => '0');
        DOUT3k1     <= (others => '0');
        DOUT3k2     <= (others => '0');
        temp_dout_1 <= '0';
        temp_dout_2 <= '0';
        temp_dout_3 <= '0';
        VOUT        <= '0';
    end if;
    if CLK'event and CLK = '1' then
      if VIN = '1' then
          DIN_FF(0)   <= DIN3k;
          DIN_FF(1)   <= DIN3k1;
          DIN_FF(2)   <= DIN3k2;
          FF_3K(0)    <= DIN_FF(0);
          FF_3K(1)    <= FF_3K(0);
          FF_3K(2)    <= FF_3K(1);
          FF_3K_1(0)  <= DIN_FF(1);
          FF_3K_1(1)  <= FF_3K_1(0);
          FF_3K_1(2)  <= FF_3K_1(1);
          FF_3K_2(0)  <= DIN_FF(2);
          FF_3K_2(1)  <= FF_3K_2(0);
          FF_3K_2(2)  <= FF_3K_2(1);
          FF_3K_2(3)  <= FF_3K_2(2);

          M_3K(0)  <= M_3K_result(0);
          M_3K(1)  <= M_3K_result(1);
          M_3K(2)  <= M_3K_result(2);
          M_3K(3)  <= M_3K_result(3);
          M_3K(4)  <= M_3K_result(4);
          M_3K(5)  <= M_3K_result(5);
          M_3K(6)  <= M_3K_result(6);
          M_3K(7)  <= M_3K_result(7);
          M_3K(8)  <= M_3K_result(8);
          M_3K(9)  <= M_3K_result(9);
          M_3K(10) <= M_3K_result(10);

          M_3K_1(0)  <= M_3K_1_result(0);
          M_3K_1(1)  <= M_3K_1_result(1);
          M_3K_1(2)  <= M_3K_1_result(2);
          M_3K_1(3)  <= M_3K_1_result(3);
          M_3K_1(4)  <= M_3K_1_result(4);
          M_3K_1(5)  <= M_3K_1_result(5);
          M_3K_1(6)  <= M_3K_1_result(6);
          M_3K_1(7)  <= M_3K_1_result(7);
          M_3K_1(8)  <= M_3K_1_result(8);
          M_3K_1(9)  <= M_3K_1_result(9);
          M_3K_1(10) <= M_3K_1_result(10);

          M_3K_2(0)  <= M_3K_2_result(0);
          M_3K_2(1)  <= M_3K_2_result(1);
          M_3K_2(2)  <= M_3K_2_result(2);
          M_3K_2(3)  <= M_3K_2_result(3);
          M_3K_2(4)  <= M_3K_2_result(4);
          M_3K_2(5)  <= M_3K_2_result(5);
          M_3K_2(6)  <= M_3K_2_result(6);
          M_3K_2(7)  <= M_3K_2_result(7);
          M_3K_2(8)  <= M_3K_2_result(8);
          M_3K_2(9)  <= M_3K_2_result(9);
          M_3K_2(10) <= M_3K_2_result(10);


          Shift_3K(0)  <= Shift_3K_result(0);
          Shift_3K(1)  <= Shift_3K_result(1);
          Shift_3K(2)  <= Shift_3K_result(2);
          Shift_3K(3)  <= Shift_3K_result(3);
          Shift_3K(4)  <= Shift_3K_result(4);
          Shift_3K(5)  <= Shift_3K_result(5);
          Shift_3K(6)  <= Shift_3K_result(6);
          Shift_3K(7)  <= Shift_3K_result(7);
          Shift_3K(8)  <= Shift_3K_result(8);
          Shift_3K(9)  <= Shift_3K_result(9);
          Shift_3K(10) <= Shift_3K_result(10);

          Shift_3K_1(0)  <= Shift_3K_1_result(0);
          Shift_3K_1(1)  <= Shift_3K_1_result(1);
          Shift_3K_1(2)  <= Shift_3K_1_result(2);
          Shift_3K_1(3)  <= Shift_3K_1_result(3);
          Shift_3K_1(4)  <= Shift_3K_1_result(4);
          Shift_3K_1(5)  <= Shift_3K_1_result(5);
          Shift_3K_1(6)  <= Shift_3K_1_result(6);
          Shift_3K_1(7)  <= Shift_3K_1_result(7);
          Shift_3K_1(8)  <= Shift_3K_1_result(8);
          Shift_3K_1(9)  <= Shift_3K_1_result(9);
          Shift_3K_1(10) <= Shift_3K_1_result(10);


          Shift_3K_2(0)  <= Shift_3K_2_result(0);
          Shift_3K_2(1)  <= Shift_3K_2_result(1);
          Shift_3K_2(2)  <= Shift_3K_2_result(2);
          Shift_3K_2(3)  <= Shift_3K_2_result(3);
          Shift_3K_2(4)  <= Shift_3K_2_result(4);
          Shift_3K_2(5)  <= Shift_3K_2_result(5);
          Shift_3K_2(6)  <= Shift_3K_2_result(6);
          Shift_3K_2(7)  <= Shift_3K_2_result(7);
          Shift_3K_2(8)  <= Shift_3K_2_result(8);
          Shift_3K_2(9)  <= Shift_3K_2_result(9);
          Shift_3K_2(10) <= Shift_3K_2_result(10);


          DOUT3k      <= std_logic_vector(A_3K(9)(9 downto 0));
          DOUT3k1     <= std_logic_vector(A_3K_1(9)(9 downto 0));
          DOUT3k2     <= std_logic_vector(A_3K_2(9)(9 downto 0));
          temp_dout_1 <= VIN;
          temp_dout_2 <= temp_dout_1;
          temp_dout_3 <= temp_dout_2;  
          VOUT        <= temp_dout_3;
      else
          M_3K(0)  <= M_3K_result(0);
          M_3K(1)  <= M_3K_result(1);
          M_3K(2)  <= M_3K_result(2);
          M_3K(3)  <= M_3K_result(3);
          M_3K(4)  <= M_3K_result(4);
          M_3K(5)  <= M_3K_result(5);
          M_3K(6)  <= M_3K_result(6);
          M_3K(7)  <= M_3K_result(7);
          M_3K(8)  <= M_3K_result(8);
          M_3K(9)  <= M_3K_result(9);
          M_3K(10) <= M_3K_result(10);

          M_3K_1(0)  <= M_3K_1_result(0);
          M_3K_1(1)  <= M_3K_1_result(1);
          M_3K_1(2)  <= M_3K_1_result(2);
          M_3K_1(3)  <= M_3K_1_result(3);
          M_3K_1(4)  <= M_3K_1_result(4);
          M_3K_1(5)  <= M_3K_1_result(5);
          M_3K_1(6)  <= M_3K_1_result(6);
          M_3K_1(7)  <= M_3K_1_result(7);
          M_3K_1(8)  <= M_3K_1_result(8);
          M_3K_1(9)  <= M_3K_1_result(9);
          M_3K_1(10) <= M_3K_1_result(10);

          M_3K_2(0)  <= M_3K_2_result(0);
          M_3K_2(1)  <= M_3K_2_result(1);
          M_3K_2(2)  <= M_3K_2_result(2);
          M_3K_2(3)  <= M_3K_2_result(3);
          M_3K_2(4)  <= M_3K_2_result(4);
          M_3K_2(5)  <= M_3K_2_result(5);
          M_3K_2(6)  <= M_3K_2_result(6);
          M_3K_2(7)  <= M_3K_2_result(7);
          M_3K_2(8)  <= M_3K_2_result(8);
          M_3K_2(9)  <= M_3K_2_result(9);
          M_3K_2(10) <= M_3K_2_result(10);


          Shift_3K(0)  <= Shift_3K_result(0);
          Shift_3K(1)  <= Shift_3K_result(1);
          Shift_3K(2)  <= Shift_3K_result(2);
          Shift_3K(3)  <= Shift_3K_result(3);
          Shift_3K(4)  <= Shift_3K_result(4);
          Shift_3K(5)  <= Shift_3K_result(5);
          Shift_3K(6)  <= Shift_3K_result(6);
          Shift_3K(7)  <= Shift_3K_result(7);
          Shift_3K(8)  <= Shift_3K_result(8);
          Shift_3K(9)  <= Shift_3K_result(9);
          Shift_3K(10) <= Shift_3K_result(10);

          Shift_3K_1(0)  <= Shift_3K_1_result(0);
          Shift_3K_1(1)  <= Shift_3K_1_result(1);
          Shift_3K_1(2)  <= Shift_3K_1_result(2);
          Shift_3K_1(3)  <= Shift_3K_1_result(3);
          Shift_3K_1(4)  <= Shift_3K_1_result(4);
          Shift_3K_1(5)  <= Shift_3K_1_result(5);
          Shift_3K_1(6)  <= Shift_3K_1_result(6);
          Shift_3K_1(7)  <= Shift_3K_1_result(7);
          Shift_3K_1(8)  <= Shift_3K_1_result(8);
          Shift_3K_1(9)  <= Shift_3K_1_result(9);
          Shift_3K_1(10) <= Shift_3K_1_result(10);


          Shift_3K_2(0)  <= Shift_3K_2_result(0);
          Shift_3K_2(1)  <= Shift_3K_2_result(1);
          Shift_3K_2(2)  <= Shift_3K_2_result(2);
          Shift_3K_2(3)  <= Shift_3K_2_result(3);
          Shift_3K_2(4)  <= Shift_3K_2_result(4);
          Shift_3K_2(5)  <= Shift_3K_2_result(5);
          Shift_3K_2(6)  <= Shift_3K_2_result(6);
          Shift_3K_2(7)  <= Shift_3K_2_result(7);
          Shift_3K_2(8)  <= Shift_3K_2_result(8);
          Shift_3K_2(9)  <= Shift_3K_2_result(9);
          Shift_3K_2(10) <= Shift_3K_2_result(10);
          DOUT3k      <= std_logic_vector(A_3K(9)(9 downto 0));
          DOUT3k1     <= std_logic_vector(A_3K_1(9)(9 downto 0));
          DOUT3k2     <= std_logic_vector(A_3K_2(9)(9 downto 0));
          temp_dout_1 <= VIN;
          temp_dout_2 <= temp_dout_1;
          temp_dout_3 <= temp_dout_2;  
          VOUT        <= temp_dout_3;             
      end if;
  end if;
  end process;
    
    
end architecture Behavioral;