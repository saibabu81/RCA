class p_agent extends uvm_agent;
  
    `uvm_component_utils(p_agent)
    
    function new(string name = "p_agent",uvm_component parent);
        super.new(name,parent);
    endfunction

    monitor2    mon2;


    //build_phase
    function void build_phase(uvm_phase phase);
        mon2=   monitor2 ::type_id::create("mon2",this);
    endfunction
endclass
