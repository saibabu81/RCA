module addr_as(
            input   [3:0] a, b,
            input   cin,
            input   [3:0] sum,
            input   cout
           );

    property carryzero;
        @(cin,a,b) cin == 0 |-> ({cout,sum} == a + b);
    endproperty
    
    property carryone; 
        @(cin,a,b) cin == 1 |-> ({cout,sum} == a + b + cin);
    endproperty
    
    property carry; 
        @(cin,a,b)  !$isunknown(cin);
    endproperty
    
    property avalid;
        @(a,b,cin) !$isunknown(a);
    endproperty
    
    property bvalid;
        @(a,b,cin) !$isunknown(b);
   endproperty
    
       assert_1 :   assert property (carryzero);  
       assert_2 :   assert property (carryone);   
       assert_3 :   assert property (carry) ; 
       assert_4 :   assert property (avalid); 
       assert_5 :   assert property (bvalid);; 
       
endmodule

