class sequence2 extends sequence1;

    `uvm_object_utils(sequence2)
    function new(string name = "sequence2");
        super.new(name);
    endfunction

    seq_item si;    
        
    task body();
        //`uvm_do(si)
        //1. create memory for si 
        si  =   seq_item::type_id::create("si");

        repeat(10) begin
            //`uvm_do(si)
            if(!si.randomize() with {si.b==1;})
                `uvm_fatal("RANDERR","RANDOMIZATION FAILED")
            `uvm_send(si)
            `uvm_info("SEQ","FROM SEQUENCE",UVM_NONE)
            si.print();
            #10;
            
        end
    endtask
endclass:sequence2
