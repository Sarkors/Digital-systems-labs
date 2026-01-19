LIBRARY ieee;
USE ieee.std_logic_1164.all;

Entity reg_file is
generic ( 
NUM_REG : integer := 8
);
        port(
            clk     : in  std_logic;
            rst     : in  std_logic;
            we      : in  std_logic;
            addr    : in  std_logic_vector(2 downto 0);
            din     : in  std_logic_vector(3 downto 0);
            dout    : out std_logic_vector(3 downto 0)
        );
        
        
    
    end reg_file;
    
    architecture structural of reg_file is
    
    component dec3to8 is
    port(
        addr              :in std_logic_vector(2 downto 0);
        en               :in std_logic;
        dout              :out std_logic_vector(7 downto 0)
        );
    end component;
    
    component reg is
    generic(N: INTEGER:=4); 
    PORT( clk, rst, we :IN std_logic;
          din          :IN std_logic_vector(N-1 downto 0); 
          reg_out         :OUT std_logic_vector(N-1 downto 0));
    END component;
    
    component mux8to1 is
generic(N: INTEGER:=4);
    port(
        w0, w1, w2, w3, w4, w5, w6, w7 :in std_logic_vector(N-1 downto 0);
        addr              :in std_logic_vector(2 downto 0);
        f               :out std_logic_vector(3 downto 0));
    end component; 
    
    Type array_8of4 is array(0 to 7) of std_logic_vector(3 downto 0); 
    signal reg_en : std_logic_vector(7 downto 0); 
    signal reg_out: array_8of4; 
    begin 
     
    dec1: dec3to8 PORT MAP (addr => addr, en => we, dout => reg_en);  
    
    
    R0: reg PORT MAP(clk, rst, reg_en(0), din, reg_out(0));
    R1: reg PORT MAP(clk, rst, reg_en(1), din, reg_out(1));
    R2: reg PORT MAP(clk, rst, reg_en(2), din, reg_out(2));
    R3: reg PORT MAP(clk, rst, reg_en(3), din, reg_out(3));
    R4: reg PORT MAP(clk, rst, reg_en(4), din, reg_out(4));
    R5: reg PORT MAP(clk, rst, reg_en(5), din, reg_out(5));
    R6: reg PORT MAP(clk, rst, reg_en(6), din, reg_out(6));
    R7: reg PORT MAP(clk, rst, reg_en(7), din, reg_out(7));
    
    mux: mux8to1 port map (
    w0 => reg_out(0),
    w1 => reg_out(1),
    w2 => reg_out(2),
    w3 => reg_out(3),
    w4 => reg_out(4),
    w5 => reg_out(5),
    w6 => reg_out(6),
    w7 => reg_out(7),
    addr => addr,
    f => dout
    ); 
                        
    end architecture; 