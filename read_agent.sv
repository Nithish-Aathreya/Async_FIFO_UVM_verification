class read_agent extends uvm_agent;
    `uvm_component_utils(read_agent)
    `NEW_FUNCTION_COMP

    read_seqr rd_seqr;
    read_driver rd_driv;
    read_mon rd_mon;
    read_cov rd_cov;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        rd_seqr=read_seqr::type_id::create("rd_seqr",this);
        rd_driv=read_driver::type_id::create("rd_driv",this);
        rd_mon=read_mon::type_id::create("rd_mon",this);
        rd_cov=read_cov::type_id::create("rd_cov",this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        
        rd_driv.seq_item_port.connect(rd_seqr.seq_item_export);

        rd_mon.ap_port.connect(rd_cov.analysis_export);
       // rd_driv.ap_port.connect(rd_cov.analysis_export);
    endfunction

endclass

