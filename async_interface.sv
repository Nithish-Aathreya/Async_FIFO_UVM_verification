interface async_intf(input bit rst,wr_clk,rd_clk );
bit[`WIDTH-1:0]data_i;
bit[`WIDTH-1:0]data_o;
bit wr_valid,rd_valid;
bit fifo_full,fifo_empty,error;


clocking wr_mon_cb@(posedge wr_clk);
    default input #1;
input data_i;
input data_o;
input wr_valid,rd_valid;
input fifo_full,fifo_empty,error;

endclocking

clocking rd_mon_cb@(posedge rd_clk);
    default input #1;
input data_i;
input data_o;
input wr_valid,rd_valid;
input fifo_full,fifo_empty,error;

endclocking

//modport wr_mon_mp(clocking wr_mon_cb);
//modport rd_mon_mp(clocking rd_mon_cb);
//modport rd_driv_mp(clocking rd_driv_cb);
endinterface
