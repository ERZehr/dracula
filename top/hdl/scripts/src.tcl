# For submodules, these are ignored
set design_name "dracula"
set part "xc7a35tcpg236-1"
set top_module "dracula"

# Any pure or altered vivado IPs used at this level in the design
set this_vivado_ip_files {

}

# Any block diagrams used at this level in the design
set this_vivado_bd_files {

}

# Any RTL files used at this level of the design
set this_rtl_files {
    {"../../top/hdl/dracula.vhd" "lib_dracula"}
}

# src.tcl files for direct submodules
set submodule_src_files {
    "../../modules/DDS_engine/top/hdl/scripts/src.tcl"
    "../../modules/pulse_shaper/top/hdl/scripts/src.tcl"
}

# ==== Pre-Synthesis Constraints ====
# Static: define clocks, input/output delays, false/multicycle paths, clock groups, case analysis, dont_touch/preserve, debug nets
# PR: define top-level clocks crossing into PR regions, case analysis for RM variants, global dont_touch/preserve on partition/interface pins
set pre_synth_constraints {

}

# ==== Pre-Place Constraints ====
# Static: pin LOCs, IO standards, package pin assignments, BUFG/MMCM/GT placement, Pblocks/area groups, SLR/CLOCK_REGION, prohibit sites
# PR: create Pblocks for each reconfigurable region, lock static logic outside PR regions, assign interface pins for static↔RM connections, prohibit placement/routing into PR regions
set pre_place_constraints {

}

# ==== Post-Place Constraints ====
# Static: path-specific max/min delays, hold/setup adjustments, skew/fanout limits, clock uncertainty, retiming enable/disable, Pblock legality
# PR: enforce timing exceptions at static↔RM boundaries, legalize RM Pblocks, check interface timing for partition pins, DFX decoupler placement
set post_place_constraints {

}

# ==== Post-Route Constraints ====
# Static: final timing exceptions, detailed hold/setup checks, CDC/DRC, bus skew reports, signal integrity (transition/load), bitstream/pr pin checks
# PR: enforce route containment (no static nets crossing into RM Pblocks), prohibit routing violations, validate isolation of static vs dynamic regions, final boundary timing checks
set post_route_constraints {

}

set sim_files {

}
