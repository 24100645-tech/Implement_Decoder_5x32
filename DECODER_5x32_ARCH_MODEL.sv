// 5x32 Line decoder
module DECODER_5x32_ARCH_MODEL(
  // output
  output [31:0] D,
  // input
  input [4:0] I
);
  wire I4_not;
  wire [15:0] DECODER_4x16;
  
  genvar i;
  not not_gate_5 (I4_not, I[4]);
  DECODER_4x16_ARCH_MODEL de3 (.D(DECODER_4x16), .I(I[3:0]));
                       
  generate
    for (i=0; i<32; i+=1) begin : and_gate
      if (i<16)
        and gate_and_4 (D[i], DECODER_4x16[i], I4_not);
      else
        and gate_and_5 (D[i], DECODER_4x16[i-16], I[4]);
    end
  endgenerate
  

endmodule

// 4x16 Line decoder
module DECODER_4x16_ARCH_MODEL(
  // output
  output [15:0] D,
  // input
  input [3:0] I
);
  wire I3_not;
  wire [7:0] DECODER_3x8;
  
  genvar i;
  not not_gate_4 (I3_not, I[3]);
  DECODER_3x8_ARCH_MODEL de2 (.D(DECODER_3x8), .I(I[2:0]));
                       
  generate
    for (i=0; i<16; i+=1) begin : and_gate
      if (i<8)
        and gate_and_2 (D[i], DECODER_3x8[i], I3_not);
      else
        and gate_and_3 (D[i], DECODER_3x8[i-8], I[3]);
    end
  endgenerate

endmodule

// 3x8 Line decoder
module DECODER_3x8_ARCH_MODEL(
  // output
  output [7:0] D,
  // input
  input [2:0] I
);
  wire I2_not;//1 cổng not
  wire [3:0] DECODER_2x4; // để lưu giá trị cho output D của bộ 2x4 nên số bit phải tương ứng
  
  genvar i;
  not not_gate_3 (I2_not, I[2]);
  DECODER_2x4_ARCH_MODEL de1 ( .D(DECODER_2x4), .I(I[1:0]));
  
  generate
    for (i=0; i<8; i+=1) begin : and_gate //tạo ra 8 cổng and
      if (i<4)
        and gate_and (D[i], DECODER_2x4[i], I2_not); // i=0,1,2,3
      else
        and gate_and_1 (D[i], DECODER_2x4[i-4], I[2]);//i=4,5,6,7
    end
  endgenerate
        

endmodule

// 2x4 Line decoder
module DECODER_2x4_ARCH_MODEL(
  // output
  output [3:0] D,
  // input
  input [1:0] I
);
  wire I0_not;
  wire I1_not;
  //2 cổng not, 4 cổng and
  not not_gate_1 (I0_not, I[0]);
  not not_gate_2 (I1_not, I[1]);
  and and_gate_1 (D[0], I0_not, I1_not);
  and and_gate_2 (D[2], I0_not, I[1]);
  and and_gate_3 (D[1], I[0], I1_not);
  and and_gate_4 (D[3], I[0], I[1]);

endmodule