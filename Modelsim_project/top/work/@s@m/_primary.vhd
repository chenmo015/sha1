library verilog;
use verilog.vl_types.all;
entity SM is
    generic(
        IDLE            : vl_logic := Hi0;
        FETCH           : vl_logic := Hi1
    );
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        start           : in     vl_logic;
        divide_data_ready: in     vl_logic;
        divide_data_in  : in     vl_logic_vector(31 downto 0);
        write_en        : out    vl_logic;
        write_data      : out    vl_logic_vector(31 downto 0);
        write_addr      : out    vl_logic_vector(5 downto 0);
        read_addr       : out    vl_logic_vector(5 downto 0);
        read_en         : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of IDLE : constant is 1;
    attribute mti_svvh_generic_type of FETCH : constant is 1;
end SM;
