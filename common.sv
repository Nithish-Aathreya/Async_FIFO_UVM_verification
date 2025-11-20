`define WIDTH 8
`define DEPTH 16 
`define PTR_WIDTH $clog2(`DEPTH) 

`define NEW_FUNCTION_COMP\
function new (string name,uvm_component parent);\
    super.new(name,parent);\
endfunction

`define NEW_FUNCTION_OBJ\
function new (string name="");\
    super.new(name);\
endfunction

class common;
static int num_matches;
static int num_mismatches;
endclass
