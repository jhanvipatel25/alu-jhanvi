class monitor extends uvm_monitor;
 `uvm_component_utils(monitor)
    
  uvm_analysis_port#(transaction)send;

  transaction tr;
  virtual alu_if aif;
 
  function new(string name = "monitor",uvm_component parent = null);
    super.new(name,parent);
    send = new("send",this);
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
      #10;
      tr.a = aif.a ;
      tr.b = aif.b ;
      tr.mode = aif.mode;
      tr.y = aif.y;
      `uvm_info(get_name(),$sformatf("mode = %0d  a = %0d  b = %0d  y = %0d ",aif.mode,aif.a,aif.b,aif.y),UVM_NONE);
      send.write(tr);
    end
  endtask
endclass

    
