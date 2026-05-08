`include "uvm_macros.svh"
import uvm_pkg::*;

`include "interface.sv" 
`include "sequence_item.sv"
`include "sequence.sv"
`include "sequencer.sv"
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"

module top;

  alu_if aif();

  alu dut(aif.mode,aif.a,aif.b,aif.y);

  initial begin
    uvm_config_db #(virtual alu_if)::set(uvm_root::get(),"*","aif",aif);
  end

  initial begin
    run_test("test");
  end

endmodule
