; inherits: tcl

((simple_word) @keyword.repeat
  (#eq? @keyword.repeat "foreach_in_collection"))

(command
  name: (simple_word) @operator
  (#any-of? @operator
    ; object queries
    "get_clocks" "get_ports" "get_registers" "get_nets" "get_cells" "get_pins"
    ; object info
    "get_point_info" "get_node_info" "get_path_info" "get_timing_paths" "set_attribute"
    ; constraints
    "set_false_path" "set_clock_groups" "set_time_format"
    ; non-idealities
    "set_min_delay" "set_max_delay" "set_input_delay" "set_output_delay"
    "set_load" "set_min_capacitance" "set_max_capacitance" "set_multicycle_path"
    ; create operations
    "create_clock" "create_timing_netlist" "update_timing_netlist"
    "derive_pll_clocks" "derive_clock_uncertainty"))

; command flags, e.g. -from, -period
((simple_word) @string.special
  (#lua-match? @string.special "^%-%a"))
