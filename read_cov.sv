class read_cov extends uvm_subscriber#(rd_tx);
    `uvm_component_utils(read_cov)
    rd_tx tx;
    covergroup rd_cg;
        coverpoint tx.delay {
          bins lower = {[15:22]};    
          bins higher = {[23:30]};    
            }

    endgroup

    function new(string name,uvm_component parent);
        super.new(name,parent);
    rd_cg = new();
    endfunction

    function void write(rd_tx t);
        $cast(tx,t);
    rd_cg.sample(); 
    endfunction
endclass

