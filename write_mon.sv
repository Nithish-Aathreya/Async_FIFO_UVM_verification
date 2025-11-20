class write_mon extends uvm_monitor;
    `uvm_component_utils(write_mon)
    `NEW_FUNCTION_COMP

    virtual async_intf vif;
    uvm_analysis_port#(wr_tx) ap_port;
    wr_tx tx;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

if(!    uvm_resource_db#(virtual async_intf)::read_by_name("global_scope","key",vif,this))
    `uvm_fatal("WRITE_MONITOR","resource DB not accessing")
ap_port = new("ap_port",this);
    endfunction

task run_phase(uvm_phase phase);
    forever begin
        @(vif.wr_mon_cb);
        if(vif.wr_mon_cb.wr_valid==1) begin
            tx = wr_tx::type_id::create("tx");
            tx.data_i = vif.wr_mon_cb.data_i;       
            ap_port.write(tx);
    end
    end
endtask

endclass
