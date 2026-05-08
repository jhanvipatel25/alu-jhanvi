class transaction extends uvm_sequence_item;

`uvm_object_utils(transaction)

  rand bit [2:0]mode;
  rand bit [3:0]a,b;
  bit [7:0]y;

  function new(string name = "transaction");
    super.new(name);
  endfunction
 

  constraint valid_mode { mode inside { [0:3] };}
  
  constraint base_0 { if(mode == 3) {b != 0} ;}

endclass
