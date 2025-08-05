class test1 extends uvm_test;

    `uvm_component_utils(test1)
          
    function new(string name = "test1",uvm_component parent);
        super.new(name,parent);
    endfunction
       
    environment env;
    sequence1 seq1;
    
    //build_phase
    function void build_phase(uvm_phase phase);
        //env =   environment::type_id::create("env",this);
        env   =  environment::type_id::create("env",this);
            
        //factory.set_type_override_by_name("seq_item","odd_seq_item");

        set_type_override_by_type(seq_item::get_type(),even_seq_item::get_type());
        //set_type_override_by_type(seq_item::get_type(),small_seq_item::get_type());
        
       // set_type_override_by_type(sequence1::get_type(),sequence2::get_type());
        //sequence1::type_id::set_inst_override(sequence2::get_type(),"*");
        //sequence1::type_id::set_inst_override(sequence3::get_type(),"*");
        sequence1::type_id::set_inst_override(sequence4::get_type(),"*");
    endfunction

    //end of elaboration phase
    function void end_of_elaboration_phase(uvm_phase phase);

        uvm_top.print_topology();
        factory.print();

    endfunction:end_of_elaboration_phase
    
    //run_phase
    task run_phase(uvm_phase phase);
        seq1    =   sequence1::type_id::create("seq1");

        phase.raise_objection(this);
        //start method
        seq1.start(env.aa.sqr);
        #200;
        phase.drop_objection(this);

    endtask
    
endclass

