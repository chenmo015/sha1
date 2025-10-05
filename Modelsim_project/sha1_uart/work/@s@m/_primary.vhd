library verilog;
use verilog.vl_types.all;
entity SM is
    generic(
        IDLE            : vl_logic_vector(0 to 1) := (Hi0, Hi0);
        TAKE            : vl_logic_vector(0 to 1) := (Hi0, Hi1);
        SHA1            : vl_logic_vector(0 to 1) := (Hi1, Hi0);
        UART            : vl_logic_vector(0 to 1) := (Hi1, Hi1);
        start_cnt_MAX   : integer := 9
    );
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        start_en        : in     vl_logic;
        SRAM_data_in    : in     vl_logic_vector(31 downto 0);
        SRAM_data_ready : in     vl_logic;
        sha1_data_in    : in     vl_logic_vector(159 downto 0);
        sha1_data_ready : in     vl_logic;
        uart_ready      : in     vl_logic;
        data_out_sha1   : out    vl_logic_vector(511 downto 0);
        data_ready_sha1 : out    vl_logic;
        read_en_SRAM    : out    vl_logic;
        read_addr_SRAM  : out    vl_logic_vector(5 downto 0);
        data_out_uart   : out    vl_logic_vector(7 downto 0);
        data_ready_uart : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of IDLE : constant is 1;
    attribute mti_svvh_generic_type of TAKE : constant is 1;
    attribute mti_svvh_generic_type of SHA1 : constant is 1;
    attribute mti_svvh_generic_type of UART : constant is 1;
    attribute mti_svvh_generic_type of start_cnt_MAX : constant is 1;
end SM;
