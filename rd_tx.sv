class rd_tx extends uvm_sequence_item;
    `NEW_FUNCTION_OBJ
bit [`WIDTH-1:0]data_o;
rand int delay;

`uvm_object_utils_begin(rd_tx)
`uvm_field_int(data_o,UVM_ALL_ON)
`uvm_field_int(delay,UVM_ALL_ON)
`uvm_object_utils_end

constraint delay_c {
   soft delay inside {[15:30]};
    }
endclass

