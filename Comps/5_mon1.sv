class monitor1 extends uvm_monitor;
  
    `uvm_component_utils(monitor1)
    
    function new(string name = "monitor1",uvm_component parent);
        super.new(name,parent);
    endfunction

    seq_item si;
    virtual my_int vif;
    
    //uvm_blocking_put_port #(seq_item) m1_put_port;//monitor1 to sb port
    uvm_analysis_port #(seq_item) m1;
    //build_phase
    function void build_phase(uvm_phase phase);
            m1 =   new("m1",this);
    
    endfunction

    //connect_phase
    function void connect_phase(uvm_phase phase);
            if(!uvm_config_db#(virtual my_int)::get(this,"*","Interface",vif))
                begin
                    `uvm_fatal("[CONFIGERR_MON_1]","VIRTUAL INTERFACE NOT RETRIVED")
                    uvm_report_error("[CONFIGERR_MON_1]","UNABLE RETRIVE THE VIRTUAL INTERFACE");
                end
            else
                `uvm_info(get_full_name(),"CONFIG RETRIVED SUCCESSFULLY",UVM_NONE)

    endfunction

    //run_phase
    task run_phase(uvm_phase phase);
            si  =   seq_item::type_id::create("si");
            
            forever begin
                @(vif.a,vif.b,vif.cin);
                si.a    =   vif.a;
                si.b    =   vif.b;
                si.cin  =   vif.cin;
                
                bfm();
                m1.write(si);
                `uvm_info("MON1","MONITOR1 DATA READY TO TAKE OFF",UVM_NONE)
                si.print();
            end
    endtask
    
    task bfm();
        
                //bfm logic  
                {si.cout,si.sum} = si.a + si.b + si.cin;
    endtask
endclass:monitor1
