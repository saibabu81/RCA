class monitor2 extends uvm_monitor;
  
    `uvm_component_utils(monitor2)
    
    function new(string name = "monitor2",uvm_component parent);
        super.new(name,parent);
    endfunction

    seq_item si;

    virtual my_int vif;
    
    //uvm_blocking_get_imp #(seq_item) m2_get_imp;//monitor2 to sb port
    uvm_blocking_put_port #(seq_item) m2_put_port;//monitor2 to sb port

    //build_phase
    function void build_phase(uvm_phase phase);
            //m2_get_imp =   new("m2_get_imp",this);
            m2_put_port =   new("m2_put_port",this);
    
    endfunction

    //connect_phase
    function void connect_phase(uvm_phase phase);
            if(!uvm_config_db#(virtual my_int)::get(this,"*","Interface",vif))
                begin
                    `uvm_fatal("[CONFIGERR_MON_2]","VIRTUAL INTERFACE NOT RETRIVED")
                    uvm_report_error("[CONFIGERR_MON_2]","UNABLE RETRIVE THE VIRTUAL INTERFACE");
                end
            else
                `uvm_info(get_full_name(),"CONFIG RETRIVED SUCCESSFULLY",UVM_NONE)

    endfunction

    //run_phase
    task run_phase(uvm_phase phase);
            si  =   seq_item::type_id::create("si");
            
            forever begin
                @(vif.a,vif.b,vif.cin);
                    convert();
                    m2_put_port.put(si);
                    `uvm_info("MON2","MONITOR2 DATA READY TO TAKE OFF",UVM_NONE)
                    si.print();

            end
    endtask
    
    task convert();
////////////////////////////////////////////convert pin level -> packet leve/////////////////////////////////////////////////////////////////
                    si.a    =   vif.a;
                    si.b    =   vif.b;
                    si.cin  =   vif.cin;
                    si.sum  =   vif.sum;
                    si.cout =   vif.cout;
   
    endtask

endclass
