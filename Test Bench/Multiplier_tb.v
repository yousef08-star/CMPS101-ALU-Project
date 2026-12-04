
`timescale 1ns/1ps

module Multiplier_tb;

    reg signed [3:0] A, B;
    wire signed [7:0] Y;

    integer i, j;
    integer errors;
    integer tests;

    reg signed [7:0] expected;

    // Connect the testbench to the multiplier
    Multiplier DUT (
        .A(A),
        .B(B),
        .Y(Y)
    );

    initial begin

        errors = 0;
        tests = 0;

        // Test every possible combination
        for (i = -8; i <= 7; i = i + 1) begin

            for (j = -8; j <= 7; j = j + 1) begin

                A = i;
                B = j;

                #10;

                expected = i * j;
                tests = tests + 1;

                if (Y !== expected) begin
                    $display("FAIL: %0d * %0d = %0d, expected %0d",
                             i, j, Y, expected);
                    errors = errors + 1;
                end

            end
        end

        // Final test report
        $display("--------------------------------");
        $display("Total tests: %0d", tests);

        if (errors == 0)
            $display("SUCCESS: All %0d tests passed!", tests);
        else
            $display("FAILED: %0d errors found.", errors);

        $display("--------------------------------");

        $finish;

    end

endmodule

