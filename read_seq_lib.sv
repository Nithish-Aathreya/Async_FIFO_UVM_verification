class read_base_seq extends uvm_sequence#(rd_tx);
    `uvm_object_utils(read_base_seq)
    `NEW_FUNCTION_OBJ

endclass

class rd_all_loc extends read_base_seq;
    `uvm_object_utils(rd_all_loc)
    `NEW_FUNCTION_OBJ
    int num_tx;

    task body();
//if( !    uvm_config_db#(int)::get(null,"","count",num_tx))
//    `uvm_fatal("@rd_all_loc","config DB not getting")
uvm_resource_db#(int)::read_by_name("scope","read_count",num_tx,null);
        repeat(num_tx) begin

        `uvm_do_with(req,{req.delay == 0;})    
        end
    endtask

endclass

class rd_delay_seq extends read_base_seq;
    `uvm_object_utils(rd_delay_seq)
    `NEW_FUNCTION_OBJ
    int num_tx;
    int delay;

    task body();
//if( !    uvm_config_db#(int)::get(null,"","count",num_tx))
//    `uvm_fatal("@rd_all_loc","config DB not getting")
uvm_resource_db#(int)::read_by_name("scope","read_count",num_tx,null);
        repeat(num_tx) begin

        `uvm_do(req)
        end
    endtask

endclass


