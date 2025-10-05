library verilog;
use verilog.vl_types.all;
entity top is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        start_en        : in     vl_logic;
        uart_tx         : out    vl_logic;
        uart_state      : out    vl_logic
    );
end top;
