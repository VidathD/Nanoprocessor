# Nanoprocessor Synthesis Optimization Constraints
# XDC file for area and power optimization

# Disable shift register extraction for all modules
set_property STEPS.SYNTH_DESIGN.ARGS.SHREG_EXTRACT NO [get_runs synth_1]

# Enable LUT combining for area optimization
set_property STEPS.SYNTH_DESIGN.ARGS.LUT_COMBINE ON [get_runs synth_1]

# Minimize slice utilization
set_property STEPS.PLACE_DESIGN.ARGS.DIRECTIVE ExtraNetDelay_high [get_runs impl_1]

# Optimize for area (not timing)
set_property STEPS.ROUTE_DESIGN.ARGS.DIRECTIVE Explore [get_runs impl_1]

# Set max delay relaxation for better area optimization
create_waiver -type METHODOLOGY -id {SYNTH-2} -description "Area optimization" -scope

puts "XDC synthesis optimization applied"
