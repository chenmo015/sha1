library verilog;
use verilog.vl_types.all;
entity top_2 is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        start           : in     vl_logic
    );
end top_2;
