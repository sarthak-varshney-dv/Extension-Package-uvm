`ifndef SV_EXT_AGENT_CONGIG_SV
 `define SV_EXT_AGENT_CONGIG_SV

class sv_ext_agent_config#(type VIRT_INTF = int) extends uvm_component;

 typedef virtual VIRT_INTF sv_ext_vif;
  
  Protected sv_ext_vif vif;

  Protected uvm_active_passive_enum active_passive;

  Protected bit has_checks;

  Protected bit has_coverage;
  
  `uvm_component_param_utils(sv_ext_agent_config)
  
  function new(string name="" , uvm_component parent);
      super.new(name,parent);

      active_passive = UVM_ACTIVE;
      has_checks=1;
      has_coverage=1;
      
   endfunction
  
 virtual function void set_vif(sv_ext_vif value);
    if(vif==null) begin
    vif=value;

    end
    else begin
      `uvm_fatal("ALGORITHM_ISSUE","trying to set interface more than once")
    end
  endfunction
  
  virtual function sv_apb_vif get_vif();
     return vif;
  endfunction

  virtual function uvm_active_passive_enum get_active_passive()
     return active_passive;
  endfunction

  virtual function void set_active_passive(uvm_active_passive_enum value);
     active_passive=value;
  endfunction

  virtual function void set_has_checks(bit value);
  has_checks=value;
  endfunction

  virtual function bit get_has_checks()
  return has_checks;
  endfunction

  virtual function void set_has_coverage(bit value);
  has_coverage=value;
  
  endfunction

  virtual function bit get_has_coverage()
  return has_coverage;
  endfunction


  virtual task wait_reset_start() 
  
  `uvm_fatal("ALGORITHM_ISSUE","Implment wait_reset_start task in agent config") 
  endtask

  virtual task wait_reset_end() 

  `uvm_fatal("ALGORITHM_ISSUE","Implment wait_reset_end task in agent config") 
  
  endtask

endclass

`endif