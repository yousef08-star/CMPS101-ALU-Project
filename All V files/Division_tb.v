module Division_tb;
    reg  signed [3:0] A, B;
    wire signed [7:0] R;
    wire signed [3:0] Rem;
    wire DZF;

    Division uut (.A(A), .B(B), .R(R), .Rem(Rem), .DZF(DZF));

    initial begin
        // expected: R = 2,  Rem = 1,  DZF = 0
        A = 4'sd7;   B = 4'sd3;   #10;
        $display("A=%d B=%d -> R=%d Rem=%d DZF=%b", A, B, R, Rem, DZF);

        // expected: R = -2, Rem = 1,  DZF = 0
        A = 4'sd7;   B = -4'sd3;  #10;
        $display("A=%d B=%d -> R=%d Rem=%d DZF=%b", A, B, R, Rem, DZF);

        // expected: R = -2, Rem = -1, DZF = 0
        A = -4'sd7;  B = 4'sd3;   #10;
        $display("A=%d B=%d -> R=%d Rem=%d DZF=%b", A, B, R, Rem, DZF);

        // expected: R = 2,  Rem = -1, DZF = 0
        A = -4'sd7;  B = -4'sd3;  #10;
        $display("A=%d B=%d -> R=%d Rem=%d DZF=%b", A, B, R, Rem, DZF);

        // expected: R = 8,  Rem = 0,  DZF = 0   (-8 is 1000 in 4 bits)
        A = 4'b1000; B = -4'sd1;  #10;
        $display("A=%d B=%d -> R=%d Rem=%d DZF=%b", A, B, R, Rem, DZF);

        // expected: R = 0,  Rem = 0,  DZF = 1
        A = 4'sd5;   B = 4'sd0;   #10;
        $display("A=%d B=%d -> R=%d Rem=%d DZF=%b", A, B, R, Rem, DZF);

        $stop;
    end
endmodule