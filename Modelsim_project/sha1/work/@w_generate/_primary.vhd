library verilog;
use verilog.vl_types.all;
entity W_generate is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        data_in         : in     vl_logic_vector(511 downto 0);
        key_en          : in     vl_logic;
        W_out           : out    vl_logic_vector(31 downto 0)
    );
end W_generate;
