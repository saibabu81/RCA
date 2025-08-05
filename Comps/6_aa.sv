class a_agent extends uvm_agent;
  
    `uvm_component_utils(a_agent)
    
    function new(string name = "a_agent",uvm_component parent);
        super.new(name,parent);
    endfunction

    seqr1       sqr;
    driver      dri;
    monitor1    mon1;

    //build_phase
    function void build_phase(uvm_phase phase);
        sqr =   seqr1    ::type_id::create("sqr",this);
        dri =   driver   ::type_id::create("dri",this);
        mon1=   monitor1 ::type_id::create("mon1",this);
    endfunction

    //connect_phase
    function void connect_phase(uvm_phase phase);
        dri.seq_item_port.connect(sqr.seq_item_export);
        //dri.seq_item_port.connect(sqr.seq_item_import);
    endfunction
endclass
