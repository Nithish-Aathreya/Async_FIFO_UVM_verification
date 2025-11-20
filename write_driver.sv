class write_driver extends uvm_driver#(wr_tx);
    `uvm_component_utils(write_driver)
    `NEW_FUNCTION_COMP
    uvm_analysis_port#(wr_tx) ap_port;
    int count;

    virtual async_intf vif;
    wr_tx tx;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

if(!    uvm_resource_db#(virtual async_intf)::read_by_name("global_scope","key",vif,this))
    `uvm_fatal("WRITE_DRIVER","resource DB not accessing")
    ap_port = new("ap_port",this);
    endfunction

   task run_phase(uvm_phase phase);
    forever begin
seq_item_port.get_next_item(req);
ap_port.write(tx);
drive(req);
req.print();
count++;
seq_item_port.item_done();
`uvm_info("ID-DRIVER",$sformatf("count=%0d",count),UVM_LOW)
    end

   endtask

   task drive(wr_tx tx);
       wait(vif.rst==0);
       repeat(tx.delay) @(posedge vif.wr_clk);

    @(posedge vif.wr_clk)
vif.wr_valid=1;
vif.data_i=tx.data_i;

@(posedge vif.wr_clk)
vif.wr_valid=0;
vif.data_i=0;

   endtask
   endclass
