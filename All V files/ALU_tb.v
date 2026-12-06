`timescale 1ns/1ps
// Exhaustive self-checking testbench: ALU (all A, B, S) and the display chain.

module ALU_tb;
    reg  [3:0] A, B;
    reg  [1:0] S;
    wire [7:0] R;
    wire [3:0] Rem;
    wire       SF, ZF, DZF;

    wire [6:0] SEG_R_SIGN, SEG_R_TENS, SEG_R_ONES, SEG_REM_SIGN, SEG_REM;
    wire       d_SF, d_ZF, d_DZF;

    ALU uut (.A(A), .B(B), .S(S), .R(R), .Rem(Rem), .SF(SF), .ZF(ZF), .DZF(DZF));

    ALU_Display disp (
        .A(A), .B(B), .S(S),
        .SEG_R_SIGN(SEG_R_SIGN), .SEG_R_TENS(SEG_R_TENS), .SEG_R_ONES(SEG_R_ONES),
        .SEG_REM_SIGN(SEG_REM_SIGN), .SEG_REM(SEG_REM),
        .SF(d_SF), .ZF(d_ZF), .DZF(d_DZF)
    );

    integer a, b, s;
    integer exp_r, exp_rem, exp_sf, exp_zf, exp_dzf;
    integer mag_r, mag_rem;
    integer alu_errors, disp_errors, total;

    // Decode a segment pattern back to a digit: 0-9, 10 = blank, 11 = minus, 12 = other
    function integer seg2dig;
        input [6:0] seg;
        begin
            case (seg)
                7'b1111110: seg2dig = 0;
                7'b0110000: seg2dig = 1;
                7'b1101101: seg2dig = 2;
                7'b1111001: seg2dig = 3;
                7'b0110011: seg2dig = 4;
                7'b1011011: seg2dig = 5;
                7'b1011111: seg2dig = 6;
                7'b1110000: seg2dig = 7;
                7'b1111111: seg2dig = 8;
                7'b1111011: seg2dig = 9;
                7'b0000000: seg2dig = 10;
                7'b0000001: seg2dig = 11;
                default:    seg2dig = 12;
            endcase
        end
    endfunction

    initial begin
        alu_errors = 0; disp_errors = 0; total = 0;

        for (s = 0; s < 4; s = s + 1)
        for (a = -8; a <= 7; a = a + 1)
        for (b = -8; b <= 7; b = b + 1) begin
            A = a; B = b; S = s; #1;
            total = total + 1;

            // Expected values
            exp_rem = 0; exp_dzf = 0;
            case (s)
                0: exp_r = a * b;
                1: begin
                       if (b == 0) begin exp_r = 0; exp_rem = 0; exp_dzf = 1; end
                       else begin exp_r = a / b; exp_rem = a % b; end
                   end
                2: exp_r = a + b;
                3: exp_r = a - b;
            endcase
            exp_sf = (exp_r < 0);
            exp_zf = (exp_r == 0);

            if ($signed(R) !== exp_r || $signed(Rem) !== exp_rem ||
                SF !== exp_sf[0] || ZF !== exp_zf[0] || DZF !== exp_dzf[0]) begin
                alu_errors = alu_errors + 1;
                $display("ALU FAIL: S=%b A=%0d B=%0d -> R=%0d Rem=%0d SF=%b ZF=%b DZF=%b | expected R=%0d Rem=%0d SF=%0d ZF=%0d DZF=%0d",
                         S, $signed(A), $signed(B), $signed(R), $signed(Rem), SF, ZF, DZF,
                         exp_r, exp_rem, exp_sf, exp_zf, exp_dzf);
            end

            // Display chain
            mag_r   = (exp_r   < 0) ? -exp_r   : exp_r;
            mag_rem = (exp_rem < 0) ? -exp_rem : exp_rem;
            if (seg2dig(SEG_R_TENS) !== (mag_r / 10) ||
                seg2dig(SEG_R_ONES) !== (mag_r % 10) ||
                seg2dig(SEG_REM)    !== mag_rem ||
                seg2dig(SEG_R_SIGN)   !== (exp_sf ? 11 : 10) ||
                seg2dig(SEG_REM_SIGN) !== ((exp_rem < 0) ? 11 : 10) ||
                d_SF !== exp_sf[0] || d_ZF !== exp_zf[0] || d_DZF !== exp_dzf[0]) begin
                disp_errors = disp_errors + 1;
                $display("DISPLAY FAIL: S=%b A=%0d B=%0d -> digits R=%0d%0d%0d (sign seg %b) Rem=%0d (sign seg %b) | expected |R|=%0d |Rem|=%0d",
                         S, $signed(A), $signed(B), seg2dig(SEG_R_SIGN), seg2dig(SEG_R_TENS), seg2dig(SEG_R_ONES),
                         SEG_R_SIGN, seg2dig(SEG_REM), SEG_REM_SIGN, mag_r, mag_rem);
            end
        end

        // A few readable sample lines for the transcript
        S = 2'b00; A = -8; B = -8; #1; $display("MUL  : -8 * -8  -> R=%0d SF=%b ZF=%b", $signed(R), SF, ZF);
        S = 2'b00; A = -8; B = 7;  #1; $display("MUL  : -8 * 7   -> R=%0d SF=%b ZF=%b", $signed(R), SF, ZF);
        S = 2'b01; A = 7;  B = -3; #1; $display("DIV  :  7 / -3  -> R=%0d Rem=%0d", $signed(R), $signed(Rem));
        S = 2'b01; A = -7; B = 3;  #1; $display("DIV  : -7 / 3   -> R=%0d Rem=%0d", $signed(R), $signed(Rem));
        S = 2'b01; A = -8; B = -1; #1; $display("DIV  : -8 / -1  -> R=%0d Rem=%0d", $signed(R), $signed(Rem));
        S = 2'b01; A = 5;  B = 0;  #1; $display("DIV  :  5 / 0   -> R=%0d Rem=%0d DZF=%b ZF=%b", $signed(R), $signed(Rem), DZF, ZF);
        S = 2'b10; A = -8; B = -8; #1; $display("ADD  : -8 + -8  -> R=%0d SF=%b", $signed(R), SF);
        S = 2'b11; A = 7;  B = -8; #1; $display("SUB  :  7 - -8  -> R=%0d SF=%b", $signed(R), SF);
        S = 2'b11; A = 3;  B = 3;  #1; $display("SUB  :  3 - 3   -> R=%0d ZF=%b", $signed(R), ZF);

        $display("-----------------------------------------------");
        $display("Cases checked: %0d (all A, B, S combinations)", total);
        $display("ALU errors: %0d    Display errors: %0d", alu_errors, disp_errors);
        if (alu_errors == 0 && disp_errors == 0) $display("RESULT: ALL TESTS PASSED");
        else                                     $display("RESULT: TESTS FAILED");
        $stop;
    end
endmodule
