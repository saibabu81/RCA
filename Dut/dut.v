//4 bit Full Adder / RCA
module fa
         (
            input x,
            input y,
            input z,
            output l,
            output m
         );

         assign l  = x ^ y ^ z;
         assign m  = (( x & y ) | ( y & z ) | ( x & z ));

endmodule

module adder
           (
             input  [3:0] a,
             input  [3:0] b,
             input        cin,
             output [3:0] sum,
             output       cout
             );
    wire c1, c2, c3;

    fa fa0(.x(a[0]), .y(b[0]), .z(cin), .l(sum[0]), .m(c1));
    fa fa1(.x(a[1]), .y(b[1]), .z(c1),  .l(sum[1]), .m(c2));
    fa fa2(.x(a[2]), .y(b[2]), .z(c2),  .l(sum[2]), .m(c3)); 
    fa fa3(.x(a[3]), .y(b[3]), .z(c3),  .l(sum[3]), .m(cout));
endmodule

