library IEEE;
    use IEEE.STD_LOGIC_1164.ALL;
    use IEEE.NUMERIC_STD.ALL;
    use IEEE.fixed_pkg.all;
library lib_DDS;
    use lib_DDS.all;
library lib_pulse_shaper;
    use lib_pulse_shaper.all;

entity dracula is
    port (
        clk     : in  std_logic;
        reset_n : in  std_logic
    );
end entity dracula;

architecture rtl of dracula is

component DDS_engine is
    port (
        -- Clocks and Resets
        clk     : in  std_logic;
        reset_n : in  std_logic;

        -- GLobal Symaphore Signals
        dds_busy   : out std_logic;
        dds_engage : in std_logic;

        -- AXIS slave interface to waveform construction module
        upstream_tready : out std_logic;
        upstream_tdata  : in  std_logic_vector(31 downto 0);
        upstream_tvalid : in  std_logic;
        upstream_tlast  : in  std_logic;

        -- AXIS master interface to pulse shaping filters
        downstream_tready : in  std_logic;
        downstream_tdata  : out std_logic_vector(31 downto 0);
        downstream_tvalid : out std_logic;
        downstream_tlast  : out std_logic
    );
end component DDS_engine;

component pulse_shaper is
    port (
        clk_inbuf     : in  std_logic;
        clk_outbuf    : in  std_logic;
        reset_n       : in  std_logic;

        -- GLobal Symaphore Signals
        pulse_shaper_busy   : out std_logic;
        pulse_shaper_engage : in std_logic;

        -- AXIS slave interface to DDS engine
        upstream_tready : out std_logic;
        upstream_tdata  : in  std_logic_vector(31 downto 0);
        upstream_tvalid : in  std_logic;
        upstream_tlast  : in  std_logic;

        -- AXIS master interface to priority mux nstream
        downstream_tready : in  std_logic;
        downstream_tdata  : out std_logic_vector(31 downto 0);
        downstream_tvalid : out std_logic;
        downstream_tlast  : out std_logic
    );
end component pulse_shaper;

type dds_tdata_array_t is array (3 downto 0) of std_logic_vector(31 downto 0);
signal dds_busy              : std_logic_vector(3 downto 0);
signal dds_engage            : std_logic_vector(3 downto 0);
signal dds_upstream_tready   : std_logic_vector(3 downto 0);
signal dds_upstream_tdata    : dds_tdata_array_t;
signal dds_upstream_tvalid   : std_logic_vector(3 downto 0);
signal dds_upstream_tlast    : std_logic_vector(3 downto 0);
signal dds_downstream_tready : std_logic_vector(3 downto 0);
signal dds_downstream_tdata  : dds_tdata_array_t;
signal dds_downstream_tvalid : std_logic_vector(3 downto 0);
signal dds_downstream_tlast  : std_logic_vector(3 downto 0);

type pulse_shaper_tdata_array_t is array (3 downto 0) of std_logic_vector(31 downto 0);
signal pulse_shaper_busy              : std_logic_vector(3 downto 0);
signal pulse_shaper_engage            : std_logic_vector(3 downto 0);
signal pulse_shaper_upstream_tready   : std_logic_vector(3 downto 0);
signal pulse_shaper_upstream_tdata    : pulse_shaper_tdata_array_t;
signal pulse_shaper_upstream_tvalid   : std_logic_vector(3 downto 0);
signal pulse_shaper_upstream_tlast    : std_logic_vector(3 downto 0);
signal pulse_shaper_downstream_tready : std_logic_vector(3 downto 0);
signal pulse_shaper_downstream_tdata  : pulse_shaper_tdata_array_t;
signal pulse_shaper_downstream_tvalid : std_logic_vector(3 downto 0);
signal pulse_shaper_downstream_tlast  : std_logic_vector(3 downto 0);


begin

gen_dds : for i in 0 to 3 generate
begin
    u_dds : DDS_engine
        port map (
            clk                => clk,
            reset_n            => reset_n,

            -- GLobal Symaphore Signals
            dds_busy           => dds_busy(i),
            dds_engage         => dds_engage(i),

            -- AXIS slave interface to Waveform Construction Module
            upstream_tready    => dds_upstream_tready(i),
            upstream_tdata     => dds_upstream_tdata(i), 
            upstream_tvalid    => dds_upstream_tvalid(i),
            upstream_tlast     => dds_upstream_tlast(i),

            -- AXIS master interface to DDS engine
            downstream_tready  => dds_downstream_tready(i),
            downstream_tdata   => dds_downstream_tdata(i),
            downstream_tvalid  => dds_downstream_tvalid(i),
            downstream_tlast   => dds_downstream_tlast(i)
        );
end generate gen_dds;

gen_pulse_shaper : for i in 0 to 3 generate
begin
    u_pulse_shaper : pulse_shaper
        port map (
            clk_inbuf     => clk,
            clk_outbuf    => clk,
            reset_n       => reset_n,

            -- GLobal Symaphore Signals
            pulse_shaper_busy           => pulse_shaper_busy(i),
            pulse_shaper_engage         => pulse_shaper_engage(i),

            -- AXIS slave interface to DDS engine
            upstream_tready => pulse_shaper_downstream_tready(i),
            upstream_tdata  => pulse_shaper_downstream_tdata(i),
            upstream_tvalid => pulse_shaper_downstream_tvalid(i),
            upstream_tlast  => pulse_shaper_downstream_tlast(i),

            -- AXIS master interface to priority mux nstream
            downstream_tready => pulse_shaper_upstream_tready(i),
            downstream_tdata  => pulse_shaper_upstream_tdata(i),
            downstream_tvalid => pulse_shaper_upstream_tvalid(i),
            downstream_tlast  => pulse_shaper_upstream_tlast(i)
        );
end generate gen_pulse_shaper;

end architecture rtl;