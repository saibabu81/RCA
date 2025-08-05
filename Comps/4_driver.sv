class driver extends uvm_driver #(seq_item);
  
    `uvm_component_utils(driver)
    
    function new(string name = "driver",uvm_component parent);
        super.new(name,parent);
    endfunction

    seq_item si;
    virtual my_int vif;

    function void connect_phase(uvm_phase phase);
            if(!uvm_config_db#(virtual my_int)::get(this,"*","Interface",vif))
                begin
                    `uvm_fatal("[CONFIGERR_DRV]","VIRTUAL INTERFACE NOT RETRIVED")
                    uvm_report_error("[CONFIGERR_DRV]","UNABLE RETRIVE THE VIRTUAL INTERFACE");
                end
            else
                `uvm_info(get_full_name(),"CONFIG RETRIVED SUCCESSFULLY",UVM_NONE)
    endfunction

    task run_phase(uvm_phase phase);
            si  =   seq_item::type_id::create("si");
            
            forever begin
                seq_item_port.get_next_item(si); 
                `uvm_info("DRI","DRIVER DATA",UVM_NONE)
                //converting packet level data into pin level data
                
                drive();
                
                seq_item_port.item_done();
                
                si.print();
            end
    endtask

    task drive();
                vif.a   <=   si.a;
                vif.b   <=   si.b;
                vif.cin <=   si.cin;
    endtask
endclass
