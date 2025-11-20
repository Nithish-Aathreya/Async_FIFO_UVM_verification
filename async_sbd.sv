`uvm_analysis_imp_decl(_write)
`uvm_analysis_imp_decl(_read)
class async_sbd extends uvm_scoreboard;
    `uvm_component_utils(async_sbd)

uvm_analysis_imp_write#(wr_tx,async_sbd) write_imp;    
uvm_analysis_imp_read#(rd_tx,async_sbd) read_imp;    

wr_tx wr_txq[$];
rd_tx rd_txq[$];

wr_tx tx_w;
rd_tx tx_r;

`NEW_FUNCTION_COMP

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    write_imp = new("write_imp",this);
    read_imp = new("read_imp",this);
    endfunction

function void write_write(wr_tx tx);
    $display("%0t: data getting stored in wr_txq %0h",$time,tx.data_i);
    wr_txq.push_back(tx);

endfunction

function void write_read(rd_tx tx);
    $display("%0t: data getting stored in rd_txq %0h",$time,tx.data_o);
    rd_txq.push_back(tx);

endfunction

task run_phase(uvm_phase phase);
    forever begin
        wait(wr_txq.size()>0 && rd_txq.size()>0); 
                tx_w = wr_txq.pop_front();
                tx_r = rd_txq.pop_front();
                if(tx_w.data_i == tx_r.data_o) begin
                 common::num_matches++;   
                end
                else begin
                common::num_mismatches++;
                end
                end
endtask
endclass
