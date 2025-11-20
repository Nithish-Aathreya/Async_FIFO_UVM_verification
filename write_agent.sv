class write_agent extends uvm_agent;
    `uvm_component_utils(write_agent)
    `NEW_FUNCTION_COMP

    write_seqr wr_seqr;
    write_driver wr_driv;
    write_mon wr_mon;
    write_cov wr_cov;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        wr_seqr=write_seqr::type_id::create("wr_seqr",this);
        wr_driv=write_driver::type_id::create("wr_driv",this);
        wr_mon=write_mon::type_id::create("wr_mon",this);
        wr_cov=write_cov::type_id::create("wr_cov",this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        
        wr_driv.seq_item_port.connect(wr_seqr.seq_item_export);

        wr_mon.ap_port.connect(wr_cov.analysis_export);
        //wr_driv.ap_port.connect(wr_cov.analysis_export);
    endfunction

endclass

