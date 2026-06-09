`timescale 1ns / 1ps

//gate level modeling
module full_adder(
    input a, b, cin,
    output sum, cout
    );
    
    wire w1, w2, w3;
    
    xor x1 (w1, a, b);
    xor x2 (sum, w1, cin);
    
    and a1 (w2, a, b);
    and a2 (w3, w1, cin);
    
    or o1 (cout, w2, w3);
    
endmodule

    //2. Dataflow Modeling
    //module full_adder_dataflow(
    //    input A, B, Cin,
    //    output S, Cout
    //);
    
    //assign S = A ^ B ^ Cin;
    //assign Cout = (A & B) | (Cin & (A ^ B));
    
    //endmodule
    
    //3. Behavioral Modeling
    //module full_adder_behavioral(
    //    input A, B, Cin,
    //    output reg S, Cout
    //);
    
    //always @(*)
    //begin
    //    S = A ^ B ^ Cin;
    //    Cout = (A & B) | (Cin & (A ^ B));
    //end
    
    //endmodule
    
    //4. Structural Modeling
    //Half Adder Module
    //module half_adder(
    //    input A, B,
    //    output S, C
    //);
    
    //assign S = A ^ B;
    //assign C = A & B;
    
    //endmodule
