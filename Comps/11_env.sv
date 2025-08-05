class environment extends uvm_env;

    `uvm_component_utils(environment)
    
    function new(string name = "environment",uvm_component parent);
        super.new(name,parent);
    endfunction
    
    a_agent     aa;
    p_agent     pa;
    scoreboard  sb;
    subscriber  sub;

    //build_phase
    function void build_phase(uvm_phase phase);
        aa  =   a_agent     ::type_id::create("aa",this);
        pa  =   p_agent     ::type_id::create("pa",this);
        sb  =   scoreboard  ::type_id::create("sb",this);
        sub =   subscriber  ::type_id::create("sub",this);
    endfunction
    
    //connect_phase
    function void connect_phase(uvm_phase phase);
        
        aa.mon1.m1.connect(sb.m1_imp);
        pa.mon2.m2_put_port.connect(sb.m2_put_imp);
        aa.mon1.m1.connect(sub.m2_imp);
    endfunction
    
endclass:environment
