`timescale 1ns/1ps

module tb_logic_gates;

    reg A, B;

    wire and_out, or_out, not_out, nand_out, nor_out, Y;

    logic_gates dut (
        .A(A),
        .B(B),

        .and_out(and_out),
        .or_out(or_out),
        .not_out(not_out),
        .nand_out(nand_out),
        .nor_out(nor_out),

        .Y(Y)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_logic_gates);

        $display("A B | AND OR NOT NAND NOR |  Y");
        $display("-----------------------------");

        for (integer i = 0; i < 8; i = i +1) begin
            {A, B} = i; #10;

            $display("%b %b |  %b  %b   %b   %b    %b  |  %b",
                     A, B, and_out, or_out, not_out, nand_out, nor_out, Y);
        end
    end

endmodule