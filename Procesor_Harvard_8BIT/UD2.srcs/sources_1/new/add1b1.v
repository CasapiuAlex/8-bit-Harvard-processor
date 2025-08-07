module add1b1(

    input a, b, ci,
    output s, co
    
    );
    assign {co, s}= a + b + ci;
    
endmodule