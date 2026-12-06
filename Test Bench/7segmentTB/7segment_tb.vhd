
`timescale 1ns/1ps

module BCD_to_7SEGMENT_tb;

    reg [3:0] BCD;
    wire [6:0] SEG;

    reg [6:0] expected;
    integer i;
    integer errors;

    // Connect the testbench to our decoder
    BCD_to_7SEGMENT DUT (
        .BCD(BCD),
        .SEG(SEG)
    );

    initial begin

        errors = 0;

        // Test all 16 possible inputs
        for (i = 0; i < 16; i = i + 1) begin

            BCD = i;

            #10;

            case (BCD)
                4'b0000: expected = 7'b1111110;
                4'b0001: expected = 7'b0110000;
                4'b0010: expected = 7'b1101101;
                4'b0011: expected = 7'b1111001;
                4'b0100: expected = 7'b0110011;
                4'b0101: expected = 7'b1011011;
                4'b0110: expected = 7'b1011111;
                4'b0111: expected = 7'b1110000;
                4'b1000: expected = 7'b1111111;
                4'b1001: expected = 7'b1111011;
                default: expected = 7'b0000000;
            endcase

            if (SEG !== expected) begin
                $display("FAIL: BCD=%b, SEG=%b, Expected=%b",
                         BCD, SEG, expected);
                errors = errors + 1;
            end

        end

        if (errors == 0)
            $display("SUCCESS: All 16 tests passed!");
        else
            $display("FAILED: %0d errors found.", errors);

    end

endmodule

