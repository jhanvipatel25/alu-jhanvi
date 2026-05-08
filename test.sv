class test extends uvm_test;
  `uvm_component_utils(test)

  alu_env env;
  base_seq seq;
 
  function new(string name = "test",uvm_component parent = null);
    super.new(name,parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = alu_env::type_id::create("env",this);
    seq = base_seq::type_id::create("seq");
  endfunction


  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    
    phase.raise_objection(this);
      seq.start(env.ag.seqr);
    #10;
    phase.drop_objection(this);

  endtask

endclass
