class sequence3 extends sequence1;

    `uvm_object_utils(sequence3)
    function new(string name = "sequence3");
        super.new(name);
    endfunction

    seq_item si;    
        
    task body();
        //`uvm_do(si)
        //1. create memory for si 
        si  =   seq_item::type_id::create("si");

        repeat(10) begin
            `uvm_do_with(si,{a>10;b>=10;})
            #10;
            
        end
    endtask
endclass:sequence3
