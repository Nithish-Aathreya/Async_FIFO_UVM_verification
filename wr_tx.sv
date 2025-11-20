class wr_tx extends uvm_sequence_item;
    `NEW_FUNCTION_OBJ
rand bit [`WIDTH-1:0]data_i;
rand int delay;

`uvm_object_utils_begin(wr_tx)
`uvm_field_int(data_i,UVM_ALL_ON)
`uvm_field_int(delay,UVM_ALL_ON)
`uvm_object_utils_end

constraint delay_c {
soft delay inside {[1:10]};
    }

endclass
