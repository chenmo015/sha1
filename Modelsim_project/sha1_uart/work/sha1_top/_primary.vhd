library verilog;
use verilog.vl_types.all;
entity sha1_top is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        SM_data_in      : in     vl_logic_vector(511 downto 0);
        SM_data_ready   : in     vl_logic;
        data_out_SM     : out    vl_logic_vector(159 downto 0);
        data_ready_SM   : out    vl_logic
    );
end sha1_top;
