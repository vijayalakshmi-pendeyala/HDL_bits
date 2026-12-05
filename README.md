# HDL_bits

#### BASIC GATES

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

### ANOTHER GATE
module top_module (
    input in1,
    input in2,
    output out 
);
    wire w1;
    assign w1=~in2;
    assign out=in1&w1;
endmodule

### TWO GATES
module top_module (
    input in1,
    input in2,
    input in3,
    output out
);
    wire w1;
    assign w1=~(in1^in2);
    assign out=w1^in3;
endmodule

### MORE LOGIC GATES
module top_module( 
    input a, b,
    output out_and,
    output out_or,
    output out_xor,
    output out_nand,
    output out_nor,
    output out_xnor,
    output out_anotb
);
    assign out_and= (a&b);
    assign out_or= (a|b);
    assign out_xor= a^b;
    assign out_nand=~(a&b);
    assign out_nor=~(a|b);
    assign out_xnor=~(a^b);
    assign out_anotb=a&(~b);
endmodule

### 7420 CHIP
module top_module ( 
    input p1a, p1b, p1c, p1d,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y 
);
    assign p1y= ~(p1a&p1b&p1c&p1d);
    assign p2y= ~(p2a&p2b&p2c&p2d);
endmodule

### TRUTH TABLE1
module top_module( 
    input x3,
    input x2,
    input x1,  
    output f   
);
    assign f= (~x3&x2&~x1)|(~x3&x2&x1)|(x3&~x2&x1)|(x3&x2&x1);
endmodule

### TWO BIT EQUALLY
module top_module ( 
input [1:0] A, 
input [1:0] B, 
output z 
); 
    assign z =(A==B)?1:0;
endmodule

### SIMPLE CIRCUIT A
module top_module (input x, 
input y, 
output z
);
    assign z = (x^y) & x;
endmodule

### SIMPLE CIRCUIT B
module top_module ( input x, 
                   input y, 
                   output z 
                  );
    assign z=~(x^y);
endmodule

### COMBINE CIRCUITS A AND B
module A(input x, input y, output z);
    assign z = (x ^ y) & x;
endmodule

module B(input x, input y, output z);
    assign z = ~(x ^ y);
endmodule

module top_module(
input x, 
input y, 
output z
);
    wire z1, z2, z3, z4;
    A IA1(x, y, z1);
    B IB1(x, y, z2);
    A IA2(x, y, z3);
    B IB2(x, y, z4);
    assign z = (z1 | z2) ^ (z3 & z4);
endmodule

### RINGERBOR VIBRATE
module top_module (
    input ring,
    input vibrate_mode,
    output ringer,       // Make sound
    output motor         // Vibrate
);
    assign motor = ring & vibrate_mode;
    assign ringer = ring & ~vibrate_mode;
endmodule

### THERMOSTAT
module top_module (
    input too_cold,
    input too_hot,
    input mode,
    input fan_on,
    output heater,
    output aircon,
    output fan
); 
    assign heater = mode & too_cold;
    assign aircon = ~mode & too_hot;
    assign fan = heater | aircon | fan_on;
endmodule

### 3-BIT POPULATION COUNT
module top_module( 
    input [2:0] in,
    output [1:0] out 
);
    assign out=in[0]+in[1]+in[2];
endmodule

### GATES AND VECTORS
module top_module( 
    input [3:0] in,
    output [2:0] out_both,
    output [3:1] out_any,
    output [3:0] out_different 
);
    assign out_both = in & {1'b0, in[3:1]};
    assign out_any = in | {1'b0,in[3:1]};
    assign out_different = in ^ {in[0],in[3:1]};
endmodule

### EVEN LONG VECTORS
module top_module( 
    input [99:0] in,
    output [98:0] out_both,
    output [99:1] out_any,
    output [99:0] out_different 
);
assign out_both = in[98:0] & in[99:1];
assign out_any = in[99:1] | in[98:0];
assign out_different = in ^ {in[0], in[99:1]};
endmodule

#### MULTIPILEXERS

### 2 TO 1 MUX
module top_module( 
    input a, b, sel,
    output out 
    ); 
    assign out=(~sel&a)|(sel&b);
endmodule

### 2 TO 1 BUS MULTIPLIEXER
module top_module( 
    input [99:0] a, b,
    input sel,
    output [99:0] out
    );
    assign out=sel?b:a;
endmodule

### 9 TO 1 MULTIPLIEXER
module top_module( 
    input [15:0] a, b, c, d, e, f, g, h, i,
    input [3:0] sel,
    output reg [15:0] out 
);
    always@(*)begin
        case(sel)
            4'b0000:out=a;
            4'b0001:out=b;
            4'b0010:out=c;
            4'b0011:out=d;
            4'b0100:out=e;
            4'b0101:out=f;
            4'b0110:out=g;
            4'b0111:out=h;
            4'b1000:out=i;
            default:out=16'hFFFF;
        endcase
    end
endmodule

### 256 TO 1 MULTIPLIEXER
module top_module( 
    input [255:0] in,
    input [7:0] sel,
    output out 
);
    assign out=in[sel];
endmodule

### 256 TO 1 4BIT MULTIPLIEXER
module top_module( 
    input [1023:0] in,
    input [7:0] sel,
    output [3:0] out 
);
    assign out = in[sel*4 +: 4];
endmodule

### HALF ADDER
module top_module( 
    input a, b,
    output cout, sum 
);
    assign {cout,sum}=a+b;

endmodule

### FULL ADDER
module top_module( 
    input a, b, cin,
    output cout, sum 
);
    assign {cout,sum}=a+b+cin;
endmodule

### 3-BIT BINARY ADDER 
module top_module( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum 
);
    fadd FA0(a[0], b[0], cin, sum[0], cout[0]);
    fadd FA1(a[1], b[1], cout[0], sum[1], cout[1]);
    fadd FA2(a[2], b[2], cout[1], sum[2], cout[2]);

endmodule

module fadd(
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);

endmodule

### ADDER
module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum
);
    assign sum=x+y;
endmodule

### SIGNED ADDITION OVERFLOW
module top_module (
    input [7:0] a,
    input [7:0] b,
    output [7:0] s,
    output overflow
); 
    assign s=a+b;
   assign overflow = (a[7] == b[7]) && (s[7] != a[7]);
endmodule

### 100 BIT BINARY ADDER
module top_module( 
    input [99:0] a, b,
    input cin,
    output cout,
    output [99:0] sum 
);
    assign {cout,sum}=a+b+cin;
endmodule

### 4BIT BCD ADDER
module top_module ( 
    input [15:0] a, b,
    input cin,
    output cout,
    output [15:0] sum 
);
    wire c1,c2,c3;
    bcd_fadd f0(.a(a[3:0]),
                .b(b[3:0]),
                .cin(cin),
                .sum(sum[3:0]),
                   .cout(c1));
    bcd_fadd f1(.a(a[7:4]),
                .b(b[7:4]),
                   .cin(c1),
                   .sum(sum[7:4]),
                   .cout(c2));
               
  bcd_fadd f2(.a(a[11:8]),
               .b(b[11:8]),
                  .cin(c2),
                  .sum(sum[12:8]),
                  .cout(c3));
   
bcd_fadd f3(.a(a[15:12]),
            .b(b[15:12]),
            .cin(c3),  
            .sum(sum[15:12]),
            .cout(cout)); 
endmodule

#### KMAP

### 3 VARIABLE KMAP
module top_module(
    input a,
    input b,
    input c,
    output out  
); 
    assign out=a|b|c;
endmodule

### 4 VARIABLE
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out  
); 
    assign out = (~a & ~d) | (~b & ~c) | (c & d & (a | b));
endmodule

### 4-VARIABLE
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out  
);
    assign out = (a & ~d) | (c & (a | ~b));
endmodule

### 4 VARIABLE KMAP
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out  
); 
    assign out = a ^ b ^ c ^ d;
endmodule

### MINIMUM SOP AND POS
module top_module (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
); 
    assign out_sop = (c & d) | (~a & ~b & c);
    assign out_pos = c & (b | ~a) & (d | ~b);
endmodule

### KARNAUGH MAP
module top_module (
    input [4:1] x, 
    output f 
);
    assign f = (x[2] & x[4]) | (x[3] & ~x[1]);
endmodule

### KMAP
module top_module (
    input [4:1] x,
    output f
); 
    assign f = (x[3] & ~x[1]) |(x[2] & x[3] & x[4]) | (~x[2] & ~x[4]);
endmodule

### KMAP IMPLEMENTED WITH A MULTIPLIEXER
module top_module (
    input c,
    input d,
    output [3:0] mux_in
); 
assign mux_in[0] = d ? 1'b1 : c;
assign mux_in[1] = 1'b0;
assign mux_in[2] = d ? 1'b0 : 1'b1;
assign mux_in[3] = c ? d : 1'b0;
endmodule

