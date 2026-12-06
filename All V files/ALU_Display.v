// Display wrapper: ALU -> magnitude -> Binary_to_BCD -> BCD_to_7SEGMENT
// Segment outputs are active-high in the order {a,b,c,d,e,f,g} (bit 6 = a, bit 0 = g),
// the same convention as BCD_to_7SEGMENT (like a 7448).
// A negative value drives only segment g on its sign display ('-').

module ALU_Display (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [1:0] S,
    output wire [6:0] SEG_R_SIGN,
    output wire [6:0] SEG_R_TENS,
    output wire [6:0] SEG_R_ONES,
    output wire [6:0] SEG_REM_SIGN,
    output wire [6:0] SEG_REM,
    output wire       SF,
    output wire       ZF,
    output wire       DZF
);

    wire [7:0] R;
    wire [3:0] Rem;

    ALU u_alu (
        .A(A), .B(B), .S(S),
        .R(R), .Rem(Rem),
        .SF(SF), .ZF(ZF), .DZF(DZF)
    );

    // Unsigned magnitudes (|X| = ~X + 1 when negative)
    wire [7:0] R_mag;
    wire [3:0] Rem_mag;
    assign R_mag   = SF     ? (~R   + 8'd1) : R;
    assign Rem_mag = Rem[3] ? (~Rem + 4'd1) : Rem;

    // Binary to BCD (|R| <= 64 fits 7 bits / 2 digits, |Rem| <= 7 is one digit)
    wire [7:0] bcd_r;
    wire [7:0] bcd_rem;

    Binary_to_BCD u_bcd_r   (.binary(R_mag[6:0]),        .BCD(bcd_r));
    Binary_to_BCD u_bcd_rem (.binary({3'b000, Rem_mag}), .BCD(bcd_rem));

    // BCD to 7-segment
    BCD_to_7SEGMENT u_seg_r_tens (.BCD(bcd_r[7:4]),  .SEG(SEG_R_TENS));
    BCD_to_7SEGMENT u_seg_r_ones (.BCD(bcd_r[3:0]),  .SEG(SEG_R_ONES));
    BCD_to_7SEGMENT u_seg_rem    (.BCD(bcd_rem[3:0]), .SEG(SEG_REM));

    // Minus signs (segment g only)
    assign SEG_R_SIGN   = SF     ? 7'b0000001 : 7'b0000000;
    assign SEG_REM_SIGN = Rem[3] ? 7'b0000001 : 7'b0000000;

endmodule
