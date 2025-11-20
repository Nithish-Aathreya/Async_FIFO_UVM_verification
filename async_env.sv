class async_env extends uvm_env;
    `uvm_component_utils(async_env)
`NEW_FUNCTION_COMP

write_agent wr_agent;
read_agent rd_agent;
async_sbd sbd;
top_sqr t_sqr; //virtual sequencer

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        wr_agent=write_agent::type_id::create("wr_agent",this);
        rd_agent=read_agent::type_id::create("rd_agent",this);
        sbd=async_sbd::type_id::create("sbd",this);
        t_sqr=top_sqr::type_id::create("t_sqr",this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        wr_agent.wr_mon.ap_port.connect(sbd.write_imp); 
        rd_agent.rd_mon.ap_port.connect(sbd.read_imp); 

        t_sqr.w_sqr = wr_agent.wr_seqr;
        t_sqr.r_sqr = rd_agent.rd_seqr;
    endfunction


endclass
