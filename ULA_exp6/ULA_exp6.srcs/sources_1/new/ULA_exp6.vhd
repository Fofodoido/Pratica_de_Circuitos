library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ULA_exp6 is
    Port ( A : in STD_LOGIC_VECTOR(3 downto 0);
           B : in STD_LOGIC_VECTOR(3 downto 0);
           SS : in STD_LOGIC_VECTOR(1 downto 0);
           F : out STD_LOGIC_VECTOR(3 downto 0);
           
           
           over : out STD_LOGIC;
           c_out : out STD_LOGIC);
           
end ULA_exp6;

architecture Behavioral of ULA_exp6 is

    begin

    Process(A,B,SS)

        variable TEMP : STD_LOGIC_VECTOR(4 DOWNTO 0);
        variable RS : STD_LOGIC_VECTOR (3 DOWNTO 0);
        variable CFV: STD_LOGIC;
        variable TEMP_B : STD_LOGIC_VECTOR(3 DOWNTO 0);
        
        

        begin

        c_out <= '0';
        over <= '0';
        TEMP := "00000";

        case SS is

            when "00" =>
                TEMP := ('0' & A ) + ('0' & B);
                RS := TEMP(3 downto 0);
                CFV := TEMP(4);                
                c_out <= CFV;
                F <= RS;
                if (A(3) = B(3)) and (TEMP(3) /= A(3)) then
                    over <= '1';
                else
                over <= '0';
                end if;

            when "01" => 
                        TEMP_B(0) := not(B(0));
                        TEMP_B(1) := not(B(1));
                        TEMP_B(2) := not(B(2));
                        TEMP_B(3) := not(B(3));
                        TEMP_B := TEMP_B + "0001";
                                                
                       
                                            
                TEMP := ('0' & A ) + ('0' & TEMP_B);
                
                c_out <= TEMP(4);
                
                RS := TEMP(3 downto 0);
                CFV := TEMP(4);                
               
                F <= RS;
                if (A(3) = TEMP_B(3)) and (A(3) /= TEMP(3)) then
                    over <= '1';
                else
                over <= '0';
                end if;

            when "10" => 
                RS := A AND B;

            when "11" =>
                RS := A OR B;

            when others => NULL;
        end case; 
      F <= RS;   
    
    end process;

end Behavioral;