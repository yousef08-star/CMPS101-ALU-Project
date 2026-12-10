`timescale 1ns/1ps
module hw_tb;
  reg [3:0] A, B; reg [1:0] S;
  wire [7:0] R; wire [3:0] Rem; wire SF, ZF, DZF, REM_NEG;
  wire [6:0] segT_n, segU_n, segR_n;
  hw_alu dut(.A(A),.B(B),.S(S),.R(R),.Rem(Rem),.SF(SF),.ZF(ZF),.DZF(DZF),.REM_NEG(REM_NEG),
             .segT_n(segT_n),.segU_n(segU_n),.segR_n(segR_n));
  function integer dec; input [6:0] seg_n; reg [6:0] s; begin
    s = ~seg_n;
    case (s)
      7'b1111110: dec=0; 7'b0110000: dec=1; 7'b1101101: dec=2; 7'b1111001: dec=3;
      7'b0110011: dec=4; 7'b1011011: dec=5; 7'b1011111: dec=6; 7'b1110000: dec=7;
      7'b1111111: dec=8; 7'b1111011: dec=9; 7'b0000000: dec=10; default: dec=12;
    endcase end endfunction
  integer a,b,s, er, erem, mag, magrem, errs, total, esf, ezf, edzf;
  initial begin
    errs=0; total=0;
    for (s=0;s<4;s=s+1) for (a=-8;a<=7;a=a+1) for (b=-8;b<=7;b=b+1) begin
      A=a; B=b; S=s; #1; total=total+1;
      erem=0; edzf=0;
      case (s)
        0: er=a*b;
        1: begin if (b==0) begin er=0; erem=0; edzf=1; end else begin er=a/b; erem=a%b; end end
        2: er=a+b;
        3: er=a-b;
      endcase
      esf=(er<0); ezf=(er==0);
      mag=(er<0)?-er:er; magrem=(erem<0)?-erem:erem;
      if ($signed(R)!==er || $signed(Rem)!==erem || SF!==esf[0] || ZF!==ezf[0] || DZF!==edzf[0] ||
          REM_NEG!==(erem<0) ||
          dec(segU_n)!==(mag%10) || dec(segT_n)!==((mag/10==0)?10:(mag/10)) || dec(segR_n)!==magrem) begin
        errs=errs+1;
        if (errs<15) $display("FAIL S=%b A=%0d B=%0d: R=%0d(exp %0d) Rem=%0d(exp %0d) SF=%b ZF=%b DZF=%b REMN=%b tens=%0d ones=%0d rem=%0d (exp mag %0d, rem %0d)",
            S,$signed(A),$signed(B),$signed(R),er,$signed(Rem),erem,SF,ZF,DZF,REM_NEG,dec(segT_n),dec(segU_n),dec(segR_n),mag,magrem);
      end
    end
    $display("hardware model: %0d cases, %0d errors", total, errs);
    $finish;
  end
endmodule
