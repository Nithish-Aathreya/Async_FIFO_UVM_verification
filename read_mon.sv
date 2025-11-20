class read_mon extends uvm_monitor;
    `uvm_component_utils(read_mon)
    `NEW_FUNCTION_COMP

    virtual async_intf vif;
    uvm_analysis_port#(rd_tx) ap_port;
    rd_tx tx;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

if(!    uvm_resource_db#(virtual async_intf)::read_by_name("global_scope","key",vif,this))
    `uvm_fatal("READ_MONITOR","resource DB not accessing")
ap_port = new("ap_port",this);
    endfunction

task run_phase(uvm_phase phase);
    forever begin
        @(vif.rd_mon_cb);
        if(vif.rd_mon_cb.rd_valid==1) begin
            tx = rd_tx::type_id::create("tx");
            fork
            begin
        @(vif.rd_mon_cb);
        @(vif.rd_mon_cb);

            tx.data_o = vif.rd_mon_cb.data_o;       
            ap_port.write(tx);
        end
    join_none

    end
    end
endtask

endclass

