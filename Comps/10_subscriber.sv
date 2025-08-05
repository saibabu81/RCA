class subscriber extends uvm_subscriber #(seq_item);
    `uvm_component_utils(subscriber) 
 
 
    seq_item si;
    
    uvm_analysis_imp #(seq_item,subscriber) m2_imp;
    
    covergroup cg;
        cp_for_a:   coverpoint si.a;
        cp_for_b:   coverpoint si.b;
        cp_for_cin: coverpoint si.cin;        
    endgroup:cg
    

    function new(string name = "subscriber",uvm_component parent);
        super.new(name,parent);
        cg      =   new();
        m2_imp  =   new("m2_imp",this);
    endfunction
    
    function void write(seq_item t);
        si  =   t;
        cg.sample();
    endfunction
    

endclass
