library verilog;
use verilog.vl_types.all;
entity SM_2 is
    generic(
        IDLE            : vl_logic_vector(0 to 1) := (Hi0, Hi0);
        TAKE            : vl_logic_vector(0 to 1) := (Hi0, Hi1);
        SHA1            : vl_logic_vector(0 to 1) := (Hi1, Hi0);
        SAVE            : vl_logic_vector(0 to 1) := (Hi1, Hi1)
    );
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        start           : in     vl_logic;
        SRAM_data_in    : in     vl_logic_vector(31 downto 0);
        SRAM_data_ready : in     vl_logic;
        sha1_data_in    : in     vl_logic_vector(159 downto 0);
        sha1_data_ready : in     vl_logic;
        data_out_sha1   : out    vl_logic_vector(511 downto 0);
        data_ready_sha1 : out    vl_logic;
        write_data_SRAM : out    vl_logic_vector(31 downto 0);
        write_addr_SRAM : out    vl_logic_vector(5 downto 0);
        write_en_SRAM   : out    vl_logic;
        read_en_SRAM    : out    vl_logic;
        read_addr_SRAM  : out    vl_logic_vector(5 downto 0)
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of IDLE : constant is 1;
    attribute mti_svvh_generic_type of TAKE : constant is 1;
    attribute mti_svvh_generic_type of SHA1 : constant is 1;
    attribute mti_svvh_generic_type of SAVE : constant is 1;
end SM_2;
