class sequence1 extends uvm_sequence #(seq_item);

    `uvm_object_utils(sequence1)
    function new(string name = "sequence1");
        super.new(name);
    endfunction

    seq_item si;    
        
    task body();
        //`uvm_do(si)
        //1. create memory for si 
        si  =   seq_item::type_id::create("si");

        repeat(25) begin
            //`uvm_do(si)
            if(!si.randomize())
                `uvm_fatal("RANDERR","RANDOMIZATION FAILED")
            `uvm_send(si)
            `uvm_info("SEQ","FROM SEQUENCE",UVM_NONE)
            si.print();
            #10;
            
        end
    endtask
endclass:sequence1




