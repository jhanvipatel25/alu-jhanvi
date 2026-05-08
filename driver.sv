class driver extends uvm_driver #(transaction);
  `uvm_component_utils(driver)

  transaction tr;
  virtual alu_if aif;

  function new(string name = "driver",uvm_component parent = null);
    super.new(name,parent);
  endfunction


  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    tr=transaction::type_id::create("tr"); 
    if(!uvm_config_db #(virtual alu_if)::get(this,"","aif",aif))
      `uvm_error(get_name(),"Get config fail");
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);

   forever begin
     seq_item_port.get_next_item(tr);
     aif.mode <= tr.mode;
     aif.a <= tr.a;
     aif.b <= tr.b;
     seq_item_port.item_done();
    `uvm_info(get_name(),$sformatf("mode = %0d  a = %0d  b = %0d ",tr.mode,tr.a,tr.b),UVM_NONE);
     #10;
     end
  endtask

endclass

