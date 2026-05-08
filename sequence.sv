class base_seq extends uvm_sequence #(transaction);
  `uvm_object_utils(base_seq)

  transaction tr;

  function new(string name = "base_seq");
    super.new(name);
  endfunction


  virtual task body(); 
  repeat(10) begin
    tr = transaction::type_id::create("tr");
    start_item(tr);
    tr.randomize();
    `uvm_info(get_name(),$sformatf("mode = %0d  a = %0d  b = %0d ",tr.mode,tr.a,tr.b),UVM_NONE);
    finish_item(tr);
  end
  
  endtask

endclass
 
