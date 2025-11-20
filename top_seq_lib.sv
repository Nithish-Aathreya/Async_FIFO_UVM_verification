class top_base_seq extends uvm_sequence;
    `uvm_object_utils(top_base_seq)
    `NEW_FUNCTION_OBJ

endclass

class wr_all_rd_all_top_seq  extends top_base_seq;
    `uvm_object_utils(wr_all_rd_all_top_seq)
    `NEW_FUNCTION_OBJ
wr_all_loc wr_seq_top;
rd_all_loc rd_seq_top;

`uvm_declare_p_sequencer(top_sqr)
    task body();
    `uvm_do_on(wr_seq_top,p_sequencer.w_sqr)
    `uvm_do_on(rd_seq_top,p_sequencer.r_sqr)
    endtask

endclass

class concurrent_wr_rd_top_seq  extends top_base_seq;
    `uvm_object_utils(concurrent_wr_rd_top_seq)
    `NEW_FUNCTION_OBJ

wr_delay_seq wr_delay_seq_top;
rd_delay_seq rd_delay_seq_top;

`uvm_declare_p_sequencer(top_sqr)
    task body();
    `uvm_do_on(wr_delay_seq_top,p_sequencer.w_sqr)
    `uvm_do_on(rd_delay_seq_top,p_sequencer.r_sqr)
    endtask

endclass
