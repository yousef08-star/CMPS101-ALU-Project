`timescale 1ns/1ps

// Exhaustive self-checking testbench.
// Tests all 16 x 16 input combinations for addition and subtraction.
// The expected result is calculated as signed integer arithmetic.

module tb_add_sub_unit;

    reg  [3:0] A;
    reg  [3:0] B;
    reg  [1:0] S;

    wire [7:0] R;
    wire [3:0] Rem;
    wire       SF;
    wire       ZF;
    wire       DZF;

    integer ai;
    integer bi;
    integer errors;
    integer tests;
    integer expected;
    integer signed_a;
    integer signed_b;
    integer signed_r;

    add_sub_unit DUT (
        .A(A),
        .B(B),
        .S(S),
        .R(R),
        .Rem(Rem),
        .SF(SF),
        .ZF(ZF),
        .DZF(DZF)
    );

    // Convert a 4-bit two's-complement bit pattern to an integer.
    function integer to_signed4;
        input [3:0] value;
        begin
            if (value[3] == 1'b1)
                to_signed4 = value - 16;
            else
                to_signed4 = value;
        end
    endfunction

    // Convert an 8-bit two's-complement result to an integer.
    function integer to_signed8;
        input [7:0] value;
        begin
            if (value[7] == 1'b1)
                to_signed8 = value - 256;
            else
                to_signed8 = value;
        end
    endfunction

    task check_case;
        input [3:0] test_a;
        input [3:0] test_b;
        input [1:0] test_s;
        input integer expected_value;
        begin
            A = test_a;
            B = test_b;
            S = test_s;
            #10;

            signed_r = to_signed8(R);
            tests = tests + 1;

            if (signed_r !== expected_value ||
                Rem !== 4'b0000 ||
                SF !== (expected_value < 0) ||
                ZF !== (expected_value == 0) ||
                DZF !== 1'b0) begin
                errors = errors + 1;
                $display("FAIL: A=%0d B=%0d S=%b R=%0d expected=%0d Rem=%b SF=%b ZF=%b DZF=%b",
                         to_signed4(test_a), to_signed4(test_b),
                         test_s, signed_r, expected_value, Rem, SF, ZF, DZF);
            end
        end
    endtask

    initial begin
        A = 4'b0000;
        B = 4'b0000;
        S = 2'b10;
        errors = 0;
        tests = 0;

        $display("Starting exhaustive Addition/Subtraction tests...");

        // Addition: S=10
        for (ai = 0; ai < 16; ai = ai + 1) begin
            for (bi = 0; bi < 16; bi = bi + 1) begin
                signed_a = to_signed4(ai[3:0]);
                signed_b = to_signed4(bi[3:0]);
                expected = signed_a + signed_b;
                check_case(ai[3:0], bi[3:0], 2'b10, expected);
            end
        end

        // Subtraction: S=11
        for (ai = 0; ai < 16; ai = ai + 1) begin
            for (bi = 0; bi < 16; bi = bi + 1) begin
                signed_a = to_signed4(ai[3:0]);
                signed_b = to_signed4(bi[3:0]);
                expected = signed_a - signed_b;
                check_case(ai[3:0], bi[3:0], 2'b11, expected);
            end
        end

        // Unsupported operation codes are not handled by this submodule.
        // Its documented behavior is to drive R=0, Rem=0, DZF=0.
        A = 4'b0011;
        B = 4'b0010;
        S = 2'b00;
        #10;
        tests = tests + 1;
        if (R !== 8'b0 || Rem !== 4'b0 || DZF !== 1'b0) begin
            errors = errors + 1;
            $display("FAIL: unsupported S=00 did not return zero outputs");
        end

        S = 2'b01;
        #10;
        tests = tests + 1;
        if (R !== 8'b0 || Rem !== 4'b0 || DZF !== 1'b0) begin
            errors = errors + 1;
            $display("FAIL: unsupported S=01 did not return zero outputs");
        end

        $display("---------------------------------------------");
        $display("Tests executed: %0d", tests);
        $display("Errors        : %0d", errors);
        if (errors == 0)
            $display("PASS: All Addition/Subtraction tests passed.");
        else
            $display("FAIL: Please inspect the failures above.");
        $display("---------------------------------------------");

    end

endmodule
