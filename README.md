# HDL_bits

### WIRE
module top_module (
    input in,
    output out
);
    assign out=in;
endmodule

### GND
module top_module (
    output out
);
    assign out=1'b0;
endmodule

### NOR
module top_module (
    input in1,
    input in2,
    output out
);
    assign out=~(in1|in2); 
endmodule

