module top_module (
    input in1,
    input in2,
    output out 
);
    wire w1;
    assign w1 = ~in2;
    assign out = in1 & w1;
endmodule
