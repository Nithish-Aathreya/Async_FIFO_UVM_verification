class write_base_seq extends uvm_sequence#(wr_tx);
    `uvm_object_utils(write_base_seq)
    `NEW_FUNCTION_OBJ

endclass

class wr_all_loc extends write_base_seq;
    `uvm_object_utils(wr_all_loc)
    `NEW_FUNCTION_OBJ
    int num_tx;

    task body();
//if( !    uvm_config_db#(int)::get(null,"","count",num_tx))
//    `uvm_fatal("@wr_all_loc","config DB not getting")
uvm_resource_db#(int)::read_by_name("scope","write_count",num_tx,null);

        repeat(num_tx) begin
        `uvm_do_with(req,{req.delay==0;})    
        end
    endtask

endclass

class wr_delay_seq extends write_base_seq;
    `uvm_object_utils(wr_delay_seq)
    `NEW_FUNCTION_OBJ
    int num_tx;
    int delay;

    task body();
//if( !    uvm_config_db#(int)::get(null,"","count",num_tx))
//    `uvm_fatal("@wr_all_loc","config DB not getting")
uvm_resource_db#(int)::read_by_name("scope","write_count",num_tx,null);

        repeat(num_tx) begin

        `uvm_do(req)
        end
    endtask

endclass

