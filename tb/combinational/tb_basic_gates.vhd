--=============================================================================
-- Project  : combinational
-- File     : tb_basic_gates.vhd
-- Author   : ankit.g
-- Version  : 0.01
-- Abstract : Testbench for Basic gates 
-- 
-- Note : Wanted to use assert statement here
--
-- Modification History
--=============================================================================
-- Version | Change Description
--=============================================================================
-- 0.01    | Initial version
--=============================================================================
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_basic_gates is
end tb_basic_gates;

architecture tb_basic_gates_arch of tb_basic_gates is

    -- Testbench signals
    signal s_in1  : std_logic := '0';
    signal s_in2  : std_logic := '0';

    signal s_not  : std_logic;
    signal s_and  : std_logic;
    signal s_or   : std_logic;
    signal s_xor  : std_logic;
    signal s_xnor : std_logic;
    signal s_nand : std_logic;
    signal s_nor  : std_logic;

begin

    -- DUT Instantiation
    DUT : entity work.basic_gates
        port map (
            i_in1  => s_in1,
            i_in2  => s_in2,
            o_not  => s_not,
            o_and  => s_and,
            o_or   => s_or,
            o_xor  => s_xor,
            o_xnor => s_xnor,
            o_nand => s_nand,
            o_nor  => s_nor
        );

    -- Stimulus Process
    stim_proc : process
    begin

        -- Test Case 1: 00
        s_in1 <= '0';
        s_in2 <= '0';
        wait for 10 ns;

        assert (s_not  = '1' and
                s_and  = '0' and
                s_or   = '0' and
                s_xor  = '0' and
                s_xnor = '1' and
                s_nand = '1' and
                s_nor  = '1')
        report "Test Case 1 FAILED: Input = 00"
        severity error;

        -- Test Case 2: 01
        s_in1 <= '0';
        s_in2 <= '1';
        wait for 10 ns;

        assert (s_not  = '1' and
                s_and  = '0' and
                s_or   = '1' and
                s_xor  = '1' and
                s_xnor = '0' and
                s_nand = '1' and
                s_nor  = '0')
        report "Test Case 2 FAILED: Input = 01"
        severity error;

        -- Test Case 3: 10
        s_in1 <= '1';
        s_in2 <= '0';
        wait for 10 ns;

        assert (s_not  = '0' and
                s_and  = '0' and
                s_or   = '1' and
                s_xor  = '1' and
                s_xnor = '0' and
                s_nand = '1' and
                s_nor  = '0')
        report "Test Case 3 FAILED: Input = 10"
        severity error;

        -- Test Case 4: 11
        s_in1 <= '1';
        s_in2 <= '1';
        wait for 10 ns;

        assert (s_not  = '0' and
                s_and  = '1' and
                s_or   = '1' and
                s_xor  = '0' and
                s_xnor = '1' and
                s_nand = '0' and
                s_nor  = '0')
        report "Test Case 4 FAILED: Input = 11"
        severity error;

        report "All test cases PASSED!" severity note;

        wait;

    end process;

end tb_basic_gates_arch;
