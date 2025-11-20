`include "uvm_macros.svh"
//`include "uvm_pkg.sv"
import uvm_pkg::*;

`include"common.sv"
`include"async_design.sv"
`include"async_interface.sv"

`include"rd_tx.sv"
`include"wr_tx.sv"

`include"read_seq_lib.sv"
`include"write_seq_lib.sv"

`include"read_cov.sv"
`include"read_mon.sv"
`include"read_driver.sv"
`include"read_seqr.sv"

`include"write_cov.sv"
`include"write_mon.sv"
`include"write_driver.sv"
`include"write_seqr.sv"


`include"read_agent.sv"
`include"write_agent.sv"
`include"async_sbd.sv"

`include"top_seq_lib.sv"
`include"top_sqr.sv"

`include"async_env.sv"
`include"test_lib.sv"


module top;
reg wr_clk,rd_clk,rst;

initial begin
    wr_clk=0;
    forever #5 wr_clk = ~wr_clk;
end

initial begin
    rd_clk=0;
    forever #7 rd_clk = ~rd_clk;
end

async_intf pintf(rst,wr_clk,rd_clk );

initial begin
    uvm_resource_db#(virtual async_intf)::set("global_scope","key",pintf,null);
    reset();
end

task reset();
rst=1;
pintf.data_i=0;
pintf.wr_valid=0;
pintf.rd_valid=0;
#20;
rst=0;
endtask

async dut (
   . wr_clk,
   . rd_clk, 
   . rst, 
   . data_i(pintf.data_i), 
   . data_o(pintf.data_o), 
   . wr_valid(pintf.wr_valid), 
   . rd_valid(pintf.rd_valid), 
   . fifo_full(pintf.fifo_full), 
   . fifo_empty(pintf.fifo_empty), 
   . error(pintf.error));

   initial begin
       run_test("rd_emp_err");
//$finish;
end
initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
   end

endmodule
