class small_seq_item extends seq_item;
    
    `uvm_object_utils(small_seq_item)

    function new(string name = "odd_seq_item");
        super.new(name);
    endfunction
    
    constraint s {
                        a inside {[1:5]};
                        b<5;
                        }
endclass

class big_seq_item extends seq_item;
    
    `uvm_object_utils(big_seq_item)

    function new(string name = "big_seq_item");
        super.new(name);
    endfunction
    
    constraint big {
                        a inside {[10:15]};
                        b>10;
                        }
endclass
