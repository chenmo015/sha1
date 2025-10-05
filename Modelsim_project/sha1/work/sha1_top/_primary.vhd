library verilog;
use verilog.vl_types.all;
entity sha1_top is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        spell_data_in   : in     vl_logic_vector(511 downto 0);
        spell_data_ready: in     vl_logic;
        data_out        : out    vl_logic_vector(159 downto 0);
        data_ready      : out    vl_logic
    );
end sha1_top;
