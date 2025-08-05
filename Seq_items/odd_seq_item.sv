class odd_seq_item extends seq_item;
    
    `uvm_object_utils(odd_seq_item)

    function new(string name = "odd_seq_item");
        super.new(name);
    endfunction
    
    constraint odd {
                        a%2!=0;
                        b%2!=0;
                        }
endclass

