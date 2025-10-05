library verilog;
use verilog.vl_types.all;
entity spell is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        SRAM_data_in    : in     vl_logic_vector(31 downto 0);
        SRAM_data_ready : in     vl_logic;
        data_out        : out    vl_logic_vector(511 downto 0);
        data_ready      : out    vl_logic
    );
end spell;
