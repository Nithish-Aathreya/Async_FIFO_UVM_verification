class read_driver extends uvm_driver#(rd_tx);
    `uvm_component_utils(read_driver)
    `NEW_FUNCTION_COMP
    uvm_analysis_port#(rd_tx) ap_port;

    virtual async_intf.rd_driv_mp vif;
    rd_tx tx;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

    if(!    uvm_resource_db#(virtual async_intf)::read_by_name("global_scope","key",vif,this))
        `uvm_fatal("DRIVER","resource DB not accessing")
    ap_port = new("ap_port",this);
    endfunction

   task run_phase(uvm_phase phase);
    forever begin
seq_item_port.get_next_item(req);
ap_port.write(req);
drive(req);
req.print();
seq_item_port.item_done();
    end

   endtask

   task drive(rd_tx tx);
       wait(vif.rst==0);
       repeat(tx.delay) @(vif.rd_driv_cb);
    @(vif.rd_driv_cb)
vif.rd_driv_cb.rd_valid=1;
tx.data_o=vif.rd_driv_cb.data_o ;

@(vif.rd_driv_cb)
vif.rd_driv_cb.rd_valid=0;
vif.rd_driv_cb.data_o=0;

   endtask
   endclass

