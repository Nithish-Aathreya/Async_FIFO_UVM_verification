class write_cov extends uvm_subscriber#(wr_tx);
    `uvm_component_utils(write_cov)
    wr_tx tx;
    covergroup wr_cg;
        coverpoint tx.delay {
          bins lower = {[1:5]};    
          bins higher = {[6:10]};    
            }

    endgroup

    function new(string name,uvm_component parent);
        super.new(name,parent);
    wr_cg = new();
    endfunction

    function void write(wr_tx t);
        $cast(tx,t);
    wr_cg.sample(); 
    endfunction
endclass
