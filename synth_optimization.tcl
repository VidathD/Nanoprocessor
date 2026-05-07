# Nanoprocessor Synthesis Optimization Script
# Minimizes gate count and LUT usage in Vivado

# Enable carry chain propagation for arithmetic units
set_property STEPS.SYNTH_DESIGN.ARGS.DIRECTIVE AlternateRoutability [get_runs synth_1]

# Minimize shift register extraction (not needed for this design)
set_property STEPS.SYNTH_DESIGN.ARGS.SHREG_MIN_SIZE 5 [get_runs synth_1]

# Enable logic optimization
set_property STEPS.SYNTH_DESIGN.ARGS.KEEP_EQUIVALENT_REGISTERS 0 [get_runs synth_1]

# Flatten hierarchy for better optimization
set_property STEPS.SYNTH_DESIGN.ARGS.FLATTEN_HIERARCHY rebuilt [get_runs synth_1]

# Optimize for area instead of speed
set_property STEPS.SYNTH_DESIGN.ARGS.RESOURCE_SHARING on [get_runs synth_1]

# Enable constant propagation
set_property STEPS.SYNTH_DESIGN.ARGS.RETIMING 0 [get_runs synth_1]

# Place and Route optimization
set_property STEPS.PLACE_DESIGN.ARGS.DIRECTIVE Explore [get_runs impl_1]
set_property STEPS.ROUTE_DESIGN.ARGS.DIRECTIVE NoTimingRelaxation [get_runs impl_1]

puts "Synthesis optimization settings applied"
