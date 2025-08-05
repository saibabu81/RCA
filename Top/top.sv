//including libs
`include "uvm_macros.svh"
`include "../Packages/package.sv"

//importing pkgs
import uvm_pkg::*;
import my_pkg::*;

module top;
    //Instance of Interface
    my_int intf();

    //Instance of DUT
    adder rtl(
              .a(intf.a),   
              .b(intf.b),
              .cin(intf.cin),
              .sum(intf.sum),
              .cout(intf.cout)
              );
    
    bind rtl addr_as assertions(
                    .a(a),
                    .b(b),
                    .cin(cin),
                    .sum(sum),
                    .cout(cout)
                    );
    initial run_test("test1");

    //sending interface from top to *(driver , monitor1 and monitor2)
    initial uvm_config_db#(virtual my_int)::set(null,"*","Interface",intf);
    
endmodule
