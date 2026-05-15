#Follow the below steps which are commented for Physical Verification lab

#Open the falcon directory in linux terminal

#Open the Library "open_lib lib"
open_lib lib

#To see the blocks present in the library,by using "list_blocks" command
list_blocks

#Now, open the routing_done block created in the previous lab, by using "open_block eco_done"
open_block eco_done

#Open the Graphical User Interface (GUI), by using start_gui command
start_gui

#Now Lets insert the filler cells 
create_stdcell_fillers  -lib_cells { */SHFILL64_LVT */SHFILL3_LVT */SHFILL2_LVT */SHFILL1_LVT } 

#Perform Logical Connections
connect_pg_net -net VSS [get_pins */VSS]
connect_pg_net -net VDD [get_pins */VDD]

# Delete the filler cells that have routing DRC violations
remove_stdcell_fillers_with_violation


#Let us verify and report routing design rule checking (DRC) violations, by using "check_routes" command
check_routes

# Set the DRC runset file.
set_app_options -name signoff.check_drc.runset -value ./saed32nm_1p9m_drc_rules.rs

set_app_options -name signoff.check_drc.max_errors_per_rule -value 1000

set_app_options -name signoff.check_drc.run_dir -value "icvDRC_run"

setenv _ICV_RSH_COMMAND ssh

signoff_check_drc

  
# Fixing the DRC using Commands 

#set_app_options -list {signoff.fix_drc.init_drc_error_db "icvDRC_run"}

#signoff_fix_drc

#Run the command to check the LVS,by using "check_lvs" command
check_lvs 

#Metal fill 

set_app_options  -name signoff.create_metal_fill.runset -value ./saed32nm_1p9m_mfill_rules.rs

signoff_create_metal_fill

create_utilization_configuration -scope block core_utilization -include {all}
report_utilization -config core_utilization

save_block -as final

#close_block -f
#close_lib



