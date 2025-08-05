class even_seq_item extends seq_item;
/*
   rand bit[3:0] x;  
   rand bit[3:0] y;  
   rand bit[3:0] z; 
*/
    `uvm_object_utils(even_seq_item)

    function new(string name = "even_seq_item");
        super.new(name);
    endfunction
    
    constraint even {
                        a%2==0;
                        b%2==0;
                        }
endclass

