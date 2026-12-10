// Behavioural models of the 74LS parts used (pin functions only)
module ls283(input [3:0] a, input [3:0] b, input cin, output [3:0] s, output co);
  assign {co, s} = a + b + cin;
endmodule
module ls157(input [3:0] a, input [3:0] b, input sel, output [3:0] y);   // strobe tied low
  assign y = sel ? b : a;
endmodule
module ls153(input [3:0] c1, input [3:0] c2, input [1:0] sel, output y1, y2); // strobes tied low
  assign y1 = c1[sel];
  assign y2 = c2[sel];
endmodule
module ls47(input [3:0] d, input rbi_n, output reg [6:0] seg_n);  // LT and BI/RBO high; outputs a..g, active low
  always @(*) begin
    if (d == 4'd0 && rbi_n == 1'b0) seg_n = 7'b1111111;           // ripple-blanking
    else case (d)
      4'd0: seg_n = ~7'b1111110;  4'd1: seg_n = ~7'b0110000;
      4'd2: seg_n = ~7'b1101101;  4'd3: seg_n = ~7'b1111001;
      4'd4: seg_n = ~7'b0110011;  4'd5: seg_n = ~7'b1011011;
      4'd6: seg_n = ~7'b1011111;  4'd7: seg_n = ~7'b1110000;
      4'd8: seg_n = ~7'b1111111;  4'd9: seg_n = ~7'b1111011;
      default: seg_n = 7'bxxxxxxx;                                  // 10-15 never occur
    endcase
  end
endmodule
