class seq_item extends uvm_sequence_item;
    
    rand bit [3:0] a;
    rand bit [3:0] b;
    rand bit       cin;

         bit [3:0] sum;
         bit       cout;
    
    //factory registration by using utility macros
    `uvm_object_utils_begin(seq_item)
        `uvm_field_int(a,   UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(b,   UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(cin, UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(sum, UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(cout,UVM_ALL_ON | UVM_DEC)
    `uvm_object_utils_end

    function new(string name = "seq_item");
        super.new(name);
    endfunction

    constraint c1{a!=b;}
 /*   
    constraint c2 {if(cin)
                    {
                        a<10;
                        b<10;}
                    else{
                        a>10;
                        b>10;
                       }
                       }
*/
endclass:seq_item
















