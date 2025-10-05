library verilog;
use verilog.vl_types.all;
entity update is
    generic(
        K1              : integer := 1518500249;
        K2              : integer := 1859775393;
        K3              : vl_logic_vector(31 downto 0) := (Hi1, Hi0, Hi0, Hi0, Hi1, Hi1, Hi1, Hi1, Hi0, Hi0, Hi0, Hi1, Hi1, Hi0, Hi1, Hi1, Hi1, Hi0, Hi1, Hi1, Hi1, Hi1, Hi0, Hi0, Hi1, Hi1, Hi0, Hi1, Hi1, Hi1, Hi0, Hi0);
        K4              : vl_logic_vector(31 downto 0) := (Hi1, Hi1, Hi0, Hi0, Hi1, Hi0, Hi1, Hi0, Hi0, Hi1, Hi1, Hi0, Hi0, Hi0, Hi1, Hi0, Hi1, Hi1, Hi0, Hi0, Hi0, Hi0, Hi0, Hi1, Hi1, Hi1, Hi0, Hi1, Hi0, Hi1, Hi1, Hi0)
    );
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        W_in            : in     vl_logic_vector(31 downto 0);
        key_en          : in     vl_logic;
        data_out        : out    vl_logic_vector(159 downto 0);
        data_ready      : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of K1 : constant is 1;
    attribute mti_svvh_generic_type of K2 : constant is 1;
    attribute mti_svvh_generic_type of K3 : constant is 1;
    attribute mti_svvh_generic_type of K4 : constant is 1;
end update;
