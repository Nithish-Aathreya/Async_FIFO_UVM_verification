class base_test extends uvm_test;
    `uvm_component_utils(base_test)
`NEW_FUNCTION_COMP

    async_env env;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env=async_env::type_id::create("env",this);
    endfunction

    function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_topology();
    endfunction

    function void report_phase(uvm_phase phase);
     if(common::num_matches==0 || common::num_mismatches>0)
         `uvm_error("RESULT",$psprintf("FAILED,num_mismatches=%0d,num_matches=%0d",common::num_mismatches,common::num_matches))
     else begin
         `uvm_info("RESULT","PASS",UVM_LOW)
         `uvm_info("RESULT",$psprintf("PASS,num_mismatches=%0d,num_matches=%0d",common::num_mismatches,common::num_matches),UVM_LOW)
     end
    endfunction
endclass

class wr_all_rd_all extends base_test;
    `uvm_component_utils(wr_all_rd_all)
    `NEW_FUNCTION_COMP

wr_all_loc wr_seq;
rd_all_loc rd_seq;
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
//        uvm_config_db#(int)::set(this,"*","count",`DEPTH);

        uvm_resource_db#(int)::set("scope","write_count",`DEPTH,this);
        uvm_resource_db#(int)::set("scope","read_count",`DEPTH,this);

        wr_seq = wr_all_loc::type_id::create("wr_seq",this);
        rd_seq = rd_all_loc::type_id::create("rd_seq",this);
    endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    
    wr_seq.start(env.wr_agent.wr_seqr);
    rd_seq.start(env.rd_agent.rd_seqr);

    phase.phase_done.set_drain_time(this,100 );
    phase.drop_objection(this);
  endtask



endclass

class wr_full_err extends base_test;
    `uvm_component_utils(wr_full_err)
    `NEW_FUNCTION_COMP

wr_all_loc wr_seq;
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        uvm_resource_db#(int)::set("scope","write_count",`DEPTH+1,this);

        wr_seq = wr_all_loc::type_id::create("wr_seq",this);
        //uvm_config_db#(int)::set(this,"*","count",`DEPTH+1);
    endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    
    wr_seq.start(env.wr_agent.wr_seqr);

    phase.phase_done.set_drain_time(this,100 );

    phase.drop_objection(this);
  endtask



endclass

class rd_emp_err extends base_test;
    `uvm_component_utils(rd_emp_err)
    `NEW_FUNCTION_COMP

wr_all_loc wr_seq;
rd_all_loc rd_seq;
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
//        uvm_config_db#(int)::set(this,"*","count",`DEPTH);

        uvm_resource_db#(int)::set("scope","write_count",`DEPTH,this);
        uvm_resource_db#(int)::set("scope","read_count",`DEPTH+1,this);

        wr_seq = wr_all_loc::type_id::create("wr_seq",this);
        rd_seq = rd_all_loc::type_id::create("rd_seq",this);
    endfunction
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    
    wr_seq.start(env.wr_agent.wr_seqr);
    rd_seq.start(env.rd_agent.rd_seqr);

    phase.phase_done.set_drain_time(this,100 );

    phase.drop_objection(this);
  endtask


endclass

class concurrent_wr_rd extends base_test;
    `uvm_component_utils(concurrent_wr_rd)
    `NEW_FUNCTION_COMP

wr_delay_seq wr_seq;
rd_delay_seq rd_seq;
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
//        uvm_config_db#(int)::set(this,"*","count",`DEPTH);

        uvm_resource_db#(int)::set("scope","write_count",16,this);
        uvm_resource_db#(int)::set("scope","read_count",16,this);

        wr_seq = wr_delay_seq::type_id::create("wr_seq",this);
        rd_seq = rd_delay_seq::type_id::create("rd_seq",this);
    endfunction
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    fork    
    wr_seq.start(env.wr_agent.wr_seqr);
    rd_seq.start(env.rd_agent.rd_seqr);
    join

    phase.phase_done.set_drain_time(this,100 );

    phase.drop_objection(this);
  endtask


endclass
//Testcases for virtual seq and virtual seqr

class wr_all_rd_all_virtual extends base_test;
    `uvm_component_utils(wr_all_rd_all_virtual)
    `NEW_FUNCTION_COMP

//wr_all_loc wr_seq;
//rd_all_loc rd_seq;

wr_all_rd_all_top_seq top_seq;  
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        uvm_resource_db#(int)::set("scope","write_count",`DEPTH,this);
        uvm_resource_db#(int)::set("scope","read_count",`DEPTH,this);

       // wr_seq = wr_all_loc::type_id::create("wr_seq",this);
       //rd_seq = rd_all_loc::type_id::create("rd_seq",this);
        top_seq = wr_all_rd_all_top_seq::type_id::create("top_seq");
    endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    
    //wr_seq.start(env.wr_agent.wr_seqr);
    //rd_seq.start(env.rd_agent.rd_seqr);
    top_seq.start(env.t_sqr);

    phase.phase_done.set_drain_time(this,100 );
    phase.drop_objection(this);
  endtask



endclass


class concurrent_wr_rd_virtual extends base_test;
    `uvm_component_utils(concurrent_wr_rd_virtual)
    `NEW_FUNCTION_COMP

concurrent_wr_rd_top_seq top_seq; 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
//        uvm_config_db#(int)::set(this,"*","count",`DEPTH);

        uvm_resource_db#(int)::set("scope","write_count",16,this);
        uvm_resource_db#(int)::set("scope","read_count",16,this);

        top_seq = concurrent_wr_rd_top_seq::type_id::create("top_seq");
    endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    //fork    
   // wr_seq.start(env.wr_agent.wr_seqr);
    //rd_seq.start(env.rd_agent.rd_seqr);
    //join
    top_seq.start(env.t_sqr);
    phase.phase_done.set_drain_time(this,100 );

    phase.drop_objection(this);
  endtask


endclass
