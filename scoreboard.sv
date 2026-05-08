class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard)

  uvm_analysis_imp #(transaction,scoreboard) recv;

  transaction tr;
  virtual alu_if aif;

  function new(string name = "scoreboard",uvm_component parent = null);
    super.new(name,parent);
    recv = new("recv",this);
  endfunction

  virtual function void write(input transaction tr);
  case(tr.mode) 
           2'b00 : 
                   if(tr.y == tr.a+tr.b)begin 
                    `uvm_info(get_name(),"ADD Passed",UVM_NONE);
                   end else begin 
                   `uvm_error(get_name(),"ADD FAILED");
                  end
           2'b01 : if(tr.y == tr.a-tr.b) begin
                    `uvm_info(get_name(),"SUB Passed",UVM_NONE);
                  end  else begin 
                  `uvm_error(get_name(),"SUB FAILED");
                  end
           2'b10 : if(tr.y == tr.a*tr.b)begin
                    `uvm_info(get_name(),"MUL Passed",UVM_NONE);
                   end else begin 
                   `uvm_error(get_name(),"MUL FAILED");
                   end
           2'b11 : if(tr.y == tr.a/tr.b)begin 
                    `uvm_info(get_name(),"DIV Passed",UVM_NONE);
                  end else begin
                 `uvm_error(get_name(),"DIV FAILED");
                  end
     endcase 
   $display("-----------------------------------------------------------------------------------");
    
  endfunction

endclass
