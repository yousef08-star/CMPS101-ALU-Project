// FPGA bonus top level for the Terasic DE1-SoC.
// SW[3:0] = A, SW[7:4] = B, SW[9:8] = S
// HEX1 HEX0 = |R| (tens, ones)   HEX2 = minus sign of R
// HEX3      = |Rem|              HEX4 = minus sign of Rem
// LEDR[0] = SF, LEDR[1] = ZF, LEDR[2] = DZF
//
// DE1-SoC displays are active-low and bit 0 is segment a, so every pattern
// from ALU_Display (active-high, bit 6 = a) is reversed and inverted here.

module ALU_DE1SoC (
    input  wire [9:0] SW,
    output wire [9:0] LEDR,
    output wire [6:0] HEX0,
    output wire [6:0] HEX1,
    output wire [6:0] HEX2,
    output wire [6:0] HEX3,
    output wire [6:0] HEX4,
    output wire [6:0] HEX5
);

    wire [6:0] seg_r_sign, seg_r_tens, seg_r_ones, seg_rem_sign, seg_rem;
    wire       sf, zf, dzf;

    ALU_Display u_display (
        .A(SW[3:0]), .B(SW[7:4]), .S(SW[9:8]),
        .SEG_R_SIGN(seg_r_sign), .SEG_R_TENS(seg_r_tens), .SEG_R_ONES(seg_r_ones),
        .SEG_REM_SIGN(seg_rem_sign), .SEG_REM(seg_rem),
        .SF(sf), .ZF(zf), .DZF(dzf)
    );

    // Blank the tens digit when it is zero (so 7 shows as " 7", not "07")
    wire [6:0] seg_r_tens_shown;
    assign seg_r_tens_shown = (seg_r_tens == 7'b1111110) ? 7'b0000000 : seg_r_tens;

    // Reverse the bit order and invert (active-high abcdefg -> DE1-SoC active-low, bit 0 = a)
    function [6:0] to_hex;
        input [6:0] s;
        begin
            to_hex = ~{s[0], s[1], s[2], s[3], s[4], s[5], s[6]};
        end
    endfunction

    assign HEX0 = to_hex(seg_r_ones);
    assign HEX1 = to_hex(seg_r_tens_shown);
    assign HEX2 = to_hex(seg_r_sign);
    assign HEX3 = to_hex(seg_rem);
    assign HEX4 = to_hex(seg_rem_sign);
    assign HEX5 = 7'b1111111;                  // unused display stays off

    assign LEDR = {7'b0000000, dzf, zf, sf};

endmodule
