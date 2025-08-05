class sequence4 extends sequence1;

    `uvm_object_utils(sequence4)
    function new(string name = "sequence4");
        super.new(name);
    endfunction

    seq_item si;    
        
    task body();
        si  =   seq_item::type_id::create("si");

        repeat(10) begin
            `uvm_rand_send(si)
            `uvm_info("SEQ","FROM SEQUENCE",UVM_NONE)
            si.print();
            #10;
            
        end
    endtask
endclass:sequence4
