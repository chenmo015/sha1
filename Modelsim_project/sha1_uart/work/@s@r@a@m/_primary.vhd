library verilog;
use verilog.vl_types.all;
entity SRAM is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        SM_write_en     : in     vl_logic;
        SM_write_data   : in     vl_logic_vector(31 downto 0);
        SM_write_addr   : in     vl_logic_vector(5 downto 0);
        SM_read_en      : in     vl_logic;
        SM_read_addr    : in     vl_logic_vector(5 downto 0);
        read_data_SM    : out    vl_logic_vector(31 downto 0);
        read_ready_SM   : out    vl_logic
    );
end SRAM;
