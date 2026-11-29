--=============================================================================
-- Project  : combinational
-- File     : basic_gates.vhd
-- Author   : ankit.g
-- Version  : 0.01
-- Abstract : Basic gates 
--
-- Modification History
--=============================================================================
-- Version | Change Description
--=============================================================================
-- 0.01    | Initial version
--=============================================================================


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity basic_gates is
 Port ( 
    i_in1  : in std_logic; 
    i_in2  : in std_logic; 
    o_not  : out std_logic; 
    o_and  : out std_logic; 
    o_or   : out std_logic; 
    o_xor  : out std_logic; 
    o_xnor : out std_logic; 
    o_nand : out std_logic; 
    o_nor  : out std_logic
 );
end basic_gates;

architecture basic_gates_arch of basic_gates is

begin

o_and <= i_in1 and i_in2;
o_nand <= not (i_in1 and i_in2);
o_or <= i_in1 or i_in2;
o_nor <= not (i_in1 or i_in2);
o_xor <= i_in1 xor i_in2;
o_xnor <= not (i_in1 xor i_in2);
o_not <= not i_in1;


end basic_gates_arch;
