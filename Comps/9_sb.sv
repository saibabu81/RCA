`uvm_blocking_put_imp_decl(_m_1)    //monitor1
`uvm_blocking_put_imp_decl(_m_2)    //monitor2

class scoreboard extends uvm_scoreboard;
 
    `uvm_component_utils(scoreboard)
    
    function new(string name = "scoreboard",uvm_component parent);
        super.new(name,parent);
    endfunction
    
    seq_item ref_si;
    seq_item act_si;
    
    int t_pass,t_fail;

    //uvm_blocking_put_imp_m_1#(seq_item,scoreboard) m1_put_imp;
    uvm_blocking_put_imp_m_2#(seq_item,scoreboard) m2_put_imp;
    uvm_analysis_imp #(seq_item,scoreboard) m1_imp;
    //build_phase
    function void build_phase(uvm_phase phase);
            m1_imp  =   new("m1_imp",this);
            m2_put_imp  =   new("m2_put_imp",this);
    endfunction

    //run_phase
    task run_phase(uvm_phase phase);
        act_si  =   seq_item::type_id::create("act_si");
        ref_si  =   seq_item::type_id::create("ref_si");
        
        forever begin
            @(act_si.sum , act_si.cout , ref_si.sum , ref_si.cout , ref_si.a)
            //@(act_si.sum , act_si.cout , act_si.cin , act_si.b , act_si.a)
            //@(ref_si.sum , ref_si.cout , ref_si.cin , ref_si.b , ref_si.a)
            if(ref_si.compare(act_si))
                begin
                    `uvm_info("[SCB]","**********************************TEST PASSED************************************",UVM_NONE)
                    `uvm_info("REF DATA","REFERENCE DATA",UVM_NONE)
                    ref_si.print();
                    `uvm_info("ACT DATA","ACTUAL DATA",UVM_NONE)
                    act_si.print();
                    t_pass  =   t_pass + 1;
                end
            else
                begin
                    `uvm_warning("[SCB]","**********************************TEST FAILED************************************")
                    `uvm_info("REF DATA","REFERENCE DATA",UVM_NONE)
                    ref_si.print();
                    `uvm_info("ACT DATA","ACTUAL DATA",UVM_NONE)
                    act_si.print();
                    t_fail  =   t_fail  +   1;
                end

        end
    endtask
    
    function void final_phase(uvm_phase phase);
        `uvm_info("[SCB]",$psprintf("TEST PASSED -->  %0d",t_pass),UVM_NONE)
        `uvm_info("[SCB]",$psprintf("TEST FAILED -->  %0d",t_fail),UVM_NONE)
    endfunction
    /*
    //put () for mon1 to sc
    task put_m_1(input seq_item s1);
        ref_si  =   s1;
        //`uvm_info("[SCB_PUT_M_1]","DATA RECEIVED FROM MON1",UVM_NONE)
        //ref_si.print();
    endtask
    */
    function void write(seq_item s);
        ref_si  =   s;
    endfunction
    //put () for mon2 to sc
    task put_m_2(input seq_item s2);
        act_si  =   s2;
        //`uvm_info("[SCB_PUT_M_2]","DATA RECEIVED FROM MON2",UVM_NONE)
        //act_si.print();
    endtask

endclass:scoreboard
