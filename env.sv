class alu_env extends uvm_env;
  `uvm_component_utils(alu_env)

  scoreboard sco;
  agent ag;
  
  function new(string name = "alu_env",uvm_component parent = null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    sco = scoreboard::type_id::create("sco",this);
    ag = agent::type_id::create("ag",this);
  endfunction

 virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    ag.mon.send.connect(sco.recv);
  endfunction

endclass


