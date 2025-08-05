`include "../Dut/dut.v"
`include "../Interface/inter.sv"
`include "../Assertions/assertions.sv"

package my_pkg;

    `include "uvm_macros.svh"
    import uvm_pkg::*;

    `include"../Seq_items/1_seq_item.sv"
    `include"../Seq_items/even_seq_item.sv"
    `include"../Seq_items/odd_seq_item.sv"
    `include"../Seq_items/small_seq_item.sv"
    
    `include"../Sequence/2_sequence.sv"
    `include"../Sequence/sequence_with_uvm_do_with.sv"
    `include"../Sequence/sequence_with_uvm_send.sv"
    `include"../Sequence/sequence_with_uvm_rand_send.sv"
    
    `include"../Comps/3_sequencer.sv"
    `include"../Comps/4_driver.sv"
    `include"../Comps/5_mon1.sv"
    `include"../Comps/6_aa.sv"
    `include"../Comps/7_mon2.sv"
    `include"../Comps/8_pa.sv"
    `include"../Comps/9_sb.sv"
    `include"../Comps/10_subscriber.sv"
    `include"../Comps/11_env.sv"
    `include"../Comps/12_test.sv"

endpackage
