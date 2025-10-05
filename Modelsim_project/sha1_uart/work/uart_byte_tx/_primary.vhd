library verilog;
use verilog.vl_types.all;
entity uart_byte_tx is
    generic(
        bps_DR          : integer := 19
    );
    port(
        clk             : in     vl_logic;
        reset_n         : in     vl_logic;
        data_byte       : in     vl_logic_vector(7 downto 0);
        send_en         : in     vl_logic;
        uart_tx         : out    vl_logic;
        tx_done         : out    vl_logic;
        uart_state      : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of bps_DR : constant is 1;
end uart_byte_tx;
