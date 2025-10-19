module logic_gates (
    input wire A,
    input wire B,

    output wire and_out,
    output wire or_out,
    output wire not_out,
    output wire nand_out,
    output wire nor_out,

    output wire Y
);

    assign and_out  = A & B;
    assign or_out   = A | B;
    assign not_out  = ~A;
    assign nand_out = ~(A & B);
    assign nor_out  = ~(A | B);

    // Y = (((A & B) | (~A)) | ((A | B) & ~(A | B)) & ~(A | B))
    assign Y = ((and_out | not_out) | (or_out & nand_out) & nor_out);
    
endmodule