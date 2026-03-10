/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : T-2022.03
// Date      : Wed Oct 29 18:33:42 2025
/////////////////////////////////////////////////////////////


module SNPS_CLOCK_GATE_HIGH_stage1_addsub_cg ( CLK, EN, ENCLK, TE );
  input CLK, EN, TE;
  output ENCLK;


  CKLNQD1BWP20P90 latch ( .CP(CLK), .E(EN), .TE(TE), .Q(ENCLK) );
endmodule


module stage1_addsub_cg_DW01_addsub_0 ( A, B, ADD_SUB, SUM );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input ADD_SUB;
  wire   carry_7_, carry_6_, carry_5_, carry_4_, carry_3_, carry_2_, carry_1_;
  wire   [7:0] B_AS;

  FA1D1BWP16P90LVT U1_6 ( .A(A[6]), .B(B_AS[6]), .CI(carry_6_), .CO(carry_7_), 
        .S(SUM[6]) );
  FA1D1BWP16P90LVT U1_5 ( .A(A[5]), .B(B_AS[5]), .CI(carry_5_), .CO(carry_6_), 
        .S(SUM[5]) );
  FA1D1BWP16P90LVT U1_4 ( .A(A[4]), .B(B_AS[4]), .CI(carry_4_), .CO(carry_5_), 
        .S(SUM[4]) );
  FA1D1BWP16P90LVT U1_3 ( .A(A[3]), .B(B_AS[3]), .CI(carry_3_), .CO(carry_4_), 
        .S(SUM[3]) );
  FA1D1BWP16P90LVT U1_2 ( .A(A[2]), .B(B_AS[2]), .CI(carry_2_), .CO(carry_3_), 
        .S(SUM[2]) );
  FA1D1BWP16P90LVT U1_1 ( .A(A[1]), .B(B_AS[1]), .CI(carry_1_), .CO(carry_2_), 
        .S(SUM[1]) );
  FA1D1BWP16P90LVT U1_0 ( .A(A[0]), .B(B_AS[0]), .CI(ADD_SUB), .CO(carry_1_), 
        .S(SUM[0]) );
  XOR3D2BWP16P90LVT U1_7 ( .A1(A[7]), .A2(B_AS[7]), .A3(carry_7_), .Z(SUM[7])
         );
  XOR2D1BWP16P90LVT U1 ( .A1(B[0]), .A2(ADD_SUB), .Z(B_AS[0]) );
  XOR2D1BWP16P90 U2 ( .A1(B[7]), .A2(ADD_SUB), .Z(B_AS[7]) );
  XOR2D1BWP16P90 U3 ( .A1(B[6]), .A2(ADD_SUB), .Z(B_AS[6]) );
  XOR2D1BWP16P90 U4 ( .A1(B[5]), .A2(ADD_SUB), .Z(B_AS[5]) );
  XOR2D1BWP16P90 U5 ( .A1(B[4]), .A2(ADD_SUB), .Z(B_AS[4]) );
  XOR2D1BWP16P90 U6 ( .A1(B[3]), .A2(ADD_SUB), .Z(B_AS[3]) );
  XOR2D1BWP16P90 U7 ( .A1(B[2]), .A2(ADD_SUB), .Z(B_AS[2]) );
  XOR2D1BWP16P90 U8 ( .A1(B[1]), .A2(ADD_SUB), .Z(B_AS[1]) );
endmodule


module stage1_addsub_cg ( clk, reset, a, b, c, s, sum_q, c_q );
  input [7:0] a;
  input [7:0] b;
  input [7:0] c;
  output [7:0] sum_q;
  output [7:0] c_q;
  input clk, reset, s;
  wire   gclk, N25, n1, n8, n9, n2, n3;
  wire   [7:0] sum_d;

  DFCNQD2BWP16P90LVT sum_q_reg_7_ ( .D(sum_d[7]), .CP(gclk), .CDN(n2), .Q(
        sum_q[7]) );
  DFCNQD2BWP16P90LVT sum_q_reg_6_ ( .D(sum_d[6]), .CP(gclk), .CDN(n2), .Q(
        sum_q[6]) );
  DFCNQD2BWP16P90LVT sum_q_reg_5_ ( .D(sum_d[5]), .CP(gclk), .CDN(n2), .Q(
        sum_q[5]) );
  DFCNQD2BWP16P90LVT sum_q_reg_4_ ( .D(sum_d[4]), .CP(gclk), .CDN(n2), .Q(
        sum_q[4]) );
  DFCNQD2BWP16P90LVT sum_q_reg_3_ ( .D(sum_d[3]), .CP(gclk), .CDN(n2), .Q(
        sum_q[3]) );
  DFCNQD2BWP16P90LVT sum_q_reg_2_ ( .D(sum_d[2]), .CP(gclk), .CDN(n2), .Q(
        sum_q[2]) );
  DFCNQD2BWP16P90LVT sum_q_reg_1_ ( .D(sum_d[1]), .CP(gclk), .CDN(n2), .Q(
        sum_q[1]) );
  DFCNQD2BWP16P90LVT sum_q_reg_0_ ( .D(sum_d[0]), .CP(gclk), .CDN(n2), .Q(
        sum_q[0]) );
  DFCNQD2BWP16P90LVT c_q_reg_7_ ( .D(c[7]), .CP(gclk), .CDN(n2), .Q(c_q[7]) );
  DFCNQD2BWP16P90LVT c_q_reg_6_ ( .D(c[6]), .CP(gclk), .CDN(n2), .Q(c_q[6]) );
  DFCNQD2BWP16P90LVT c_q_reg_5_ ( .D(c[5]), .CP(gclk), .CDN(n2), .Q(c_q[5]) );
  DFCNQD2BWP16P90LVT c_q_reg_4_ ( .D(c[4]), .CP(gclk), .CDN(n2), .Q(c_q[4]) );
  DFCNQD2BWP16P90LVT c_q_reg_3_ ( .D(c[3]), .CP(gclk), .CDN(n2), .Q(c_q[3]) );
  DFCNQD2BWP16P90LVT c_q_reg_2_ ( .D(c[2]), .CP(gclk), .CDN(n2), .Q(c_q[2]) );
  DFCNQD2BWP16P90LVT c_q_reg_1_ ( .D(c[1]), .CP(gclk), .CDN(n2), .Q(c_q[1]) );
  DFCNQD2BWP16P90LVT c_q_reg_0_ ( .D(c[0]), .CP(gclk), .CDN(n2), .Q(c_q[0]) );
  SNPS_CLOCK_GATE_HIGH_stage1_addsub_cg clk_gate_C73 ( .CLK(clk), .EN(N25), 
        .ENCLK(gclk), .TE(n1) );
  stage1_addsub_cg_DW01_addsub_0 r368 ( .A(a), .B(b), .ADD_SUB(n3), .SUM(sum_d) );
  TIELBWP20P90LVT U3 ( .ZN(n1) );
  CKND1BWP16P90LVT U4 ( .I(s), .ZN(n3) );
  ND2D1BWP16P90LVT U5 ( .A1(n8), .A2(n9), .ZN(N25) );
  NR4D1BWP16P90LVT U6 ( .A1(c[3]), .A2(c[2]), .A3(c[1]), .A4(c[0]), .ZN(n8) );
  NR4D1BWP16P90LVT U7 ( .A1(c[7]), .A2(c[6]), .A3(c[5]), .A4(c[4]), .ZN(n9) );
  INVD1BWP16P90LVT U8 ( .I(reset), .ZN(n2) );
endmodule


module stage2_mul_out_DW_mult_uns_2 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n17, n18,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n35, n36, n37, n38,
         n41, n42, n44, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n58,
         n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n71, n73, n79,
         n80, n81, n82, n83, n85, n87, n88, n89, n90, n92, n93, n94, n95, n96,
         n97, n98, n99, n103, n105, n107, n108, n109, n110, n111, n112, n113,
         n114, n115, n116, n117, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n127, n128, n129, n130, n131, n132, n133, n134, n135,
         n136, n137, n138, n139, n140, n141, n142, n143, n144, n145, n146,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173, n174, n175, n176, n177, n178, n179, n180,
         n181, n182, n183, n184, n185, n186, n187, n188, n189, n190, n191,
         n192, n193, n194, n195, n196, n197, n198, n199, n200, n201, n202,
         n203, n204, n205, n206, n207, n208, n209, n210, n211, n212, n213,
         n214, n215, n216, n217, n218, n219, n220, n221, n222, n223, n224,
         n225, n226, n227, n228, n229, n230, n231, n232, n233, n234, n235,
         n236, n237, n238, n239, n240, n241, n242, n243, n244, n245, n246,
         n247, n248, n249, n250, n251, n252, n253, n254, n255, n256, n257,
         n258, n259, n260, n261, n262, n263, n264, n265, n266, n267, n268,
         n269, n306, n307, n308, n309, n310, n311, n312, n313, n314, n315,
         n316, n317, n318, n319, n320, n321, n322, n323, n324, n325, n326,
         n327, n328, n329, n330, n331, n332, n333, n334, n335, n336, n337,
         n338, n339, n340, n341, n342, n343, n344, n345, n346, n348, n349,
         n350, n351, n352, n353, n354, n355, n356, n357, n358, n359, n360,
         n361, n362, n363;

  OAI21D1BWP16P90LVT U12 ( .A1(n35), .A2(n25), .B(n26), .ZN(n24) );
  ND2D1BWP16P90LVT U13 ( .A1(n93), .A2(n26), .ZN(n2) );
  ND2D1BWP16P90LVT U16 ( .A1(n107), .A2(n191), .ZN(n26) );
  ND2D1BWP16P90LVT U19 ( .A1(n50), .A2(n30), .ZN(n28) );
  OAI21D1BWP16P90LVT U22 ( .A1(n42), .A2(n32), .B(n35), .ZN(n31) );
  ND2D1BWP16P90LVT U25 ( .A1(n94), .A2(n35), .ZN(n3) );
  ND2D1BWP16P90LVT U28 ( .A1(n109), .A2(n108), .ZN(n35) );
  ND2D1BWP16P90LVT U39 ( .A1(n95), .A2(n42), .ZN(n4) );
  ND2D1BWP16P90LVT U42 ( .A1(n113), .A2(n110), .ZN(n42) );
  ND2D1BWP16P90LVT U49 ( .A1(n96), .A2(n53), .ZN(n5) );
  ND2D1BWP16P90LVT U52 ( .A1(n114), .A2(n119), .ZN(n53) );
  NR2D2BWP16P90LVT U61 ( .A1(n63), .A2(n60), .ZN(n58) );
  ND2D1BWP16P90LVT U66 ( .A1(n128), .A2(n137), .ZN(n61) );
  ND2D1BWP16P90LVT U69 ( .A1(n99), .A2(n338), .ZN(n8) );
  ND2D1BWP16P90LVT U99 ( .A1(n103), .A2(n82), .ZN(n12) );
  ND2D1BWP16P90LVT U102 ( .A1(n180), .A2(n185), .ZN(n82) );
  ND2D1BWP16P90LVT U107 ( .A1(n346), .A2(n87), .ZN(n13) );
  ND2D1BWP16P90LVT U110 ( .A1(n186), .A2(n188), .ZN(n87) );
  OAI21D1BWP16P90LVT U112 ( .A1(n89), .A2(n92), .B(n90), .ZN(n88) );
  ND2D1BWP16P90LVT U113 ( .A1(n105), .A2(n90), .ZN(n14) );
  ND2D1BWP16P90LVT U116 ( .A1(n190), .A2(n238), .ZN(n90) );
  ND2D1BWP16P90LVT U121 ( .A1(n246), .A2(n253), .ZN(n92) );
  FA1D1BWP16P90LVT U122 ( .A(n199), .B(n192), .CI(n111), .CO(n107), .S(n108)
         );
  FA1D1BWP16P90LVT U123 ( .A(n117), .B(n112), .CI(n115), .CO(n109), .S(n110)
         );
  FA1D1BWP16P90LVT U124 ( .A(n200), .B(n193), .CI(n207), .CO(n111), .S(n112)
         );
  FA1D1BWP16P90LVT U125 ( .A(n123), .B(n116), .CI(n121), .CO(n113), .S(n114)
         );
  FA1D1BWP16P90LVT U127 ( .A(n215), .B(n201), .CI(n194), .CO(n117), .S(n118)
         );
  FA1D1BWP16P90LVT U130 ( .A(n223), .B(n209), .CI(n135), .CO(n123), .S(n124)
         );
  FA1D1BWP16P90LVT U131 ( .A(n216), .B(n202), .CI(n195), .CO(n125), .S(n126)
         );
  FA1D1BWP16P90LVT U132 ( .A(n132), .B(n139), .CI(n130), .CO(n127), .S(n128)
         );
  FA1D1BWP16P90LVT U135 ( .A(n196), .B(n224), .CI(n210), .CO(n133), .S(n134)
         );
  FA1D1BWP16P90LVT U136 ( .A(n231), .B(n203), .CI(n217), .CO(n135), .S(n136)
         );
  FA1D1BWP16P90LVT U140 ( .A(n239), .B(n225), .CI(n159), .CO(n143), .S(n144)
         );
  FA1D1BWP16P90LVT U143 ( .A(n163), .B(n154), .CI(n152), .CO(n149), .S(n150)
         );
  FA1D1BWP16P90LVT U144 ( .A(n158), .B(n156), .CI(n165), .CO(n151), .S(n152)
         );
  HA1D2BWP16P90LVT U148 ( .A(n205), .B(n212), .CO(n159), .S(n160) );
  FA1D1BWP16P90LVT U151 ( .A(n241), .B(n227), .CI(n177), .CO(n165), .S(n166)
         );
  HA1D2BWP16P90LVT U153 ( .A(n248), .B(n206), .CO(n169), .S(n170) );
  FA1D1BWP16P90LVT U155 ( .A(n214), .B(n183), .CI(n178), .CO(n173), .S(n174)
         );
  FA1D1BWP16P90LVT U158 ( .A(n187), .B(n184), .CI(n182), .CO(n179), .S(n180)
         );
  FA1D1BWP16P90LVT U159 ( .A(n236), .B(n243), .CI(n229), .CO(n181), .S(n182)
         );
  HA1D2BWP16P90LVT U160 ( .A(n250), .B(n222), .CO(n183), .S(n184) );
  FA1D1BWP16P90LVT U161 ( .A(n237), .B(n230), .CI(n189), .CO(n185), .S(n186)
         );
  HA1D2BWP16P90LVT U162 ( .A(n251), .B(n244), .CO(n187), .S(n188) );
  HA1D2BWP16P90LVT U163 ( .A(n252), .B(n245), .CO(n189), .S(n190) );
  NR2D1BWP16P90LVT U246 ( .A1(n257), .A2(n263), .ZN(n202) );
  ND2D2BWP16P90LVT U247 ( .A1(n120), .A2(n127), .ZN(n56) );
  ND3D4BWP16P90LVT U248 ( .A1(n323), .A2(n324), .A3(n325), .ZN(n153) );
  NR2D2BWP16P90LVT U249 ( .A1(n258), .A2(n265), .ZN(n219) );
  ND3D2BWP16P90LVT U250 ( .A1(n358), .A2(n359), .A3(n360), .ZN(n167) );
  FA1D1BWP16P90LVT U251 ( .A(n242), .B(n235), .CI(n249), .CO(n175), .S(n176)
         );
  INVD2BWP16P90LVT U252 ( .I(b[5]), .ZN(n256) );
  INVD2BWP16P90LVT U253 ( .I(b[6]), .ZN(n255) );
  XOR2D1BWP16P90LVT U254 ( .A1(n308), .A2(n164), .Z(n162) );
  OAI21D2BWP16P90LVT U255 ( .A1(n69), .A2(n67), .B(n68), .ZN(n66) );
  NR2D1BWP16P90LVT U256 ( .A1(n349), .A2(n161), .ZN(n67) );
  INVD2BWP16P90LVT U257 ( .I(b[2]), .ZN(n259) );
  ND2D1BWP16P90LVT U258 ( .A1(n167), .A2(n169), .ZN(n324) );
  INVD2BWP16P90LVT U259 ( .I(a[7]), .ZN(n262) );
  INVD2BWP16P90LVT U260 ( .I(a[1]), .ZN(n268) );
  XOR2D1BWP16P90LVT U261 ( .A1(n219), .A2(n247), .Z(n333) );
  XOR3D2BWP16P90LVT U262 ( .A1(n169), .A2(n167), .A3(n160), .Z(n154) );
  XOR2D1BWP16P90LVT U263 ( .A1(n357), .A2(n168), .Z(n164) );
  XOR2D1BWP16P90LVT U264 ( .A1(n328), .A2(n131), .Z(n122) );
  XOR2D1BWP16P90LVT U265 ( .A1(n133), .A2(n126), .Z(n328) );
  FA1D1BWP16P90LVT U266 ( .A(n124), .B(n129), .CI(n122), .CO(n119), .S(n120)
         );
  XOR2D1BWP16P90LVT U267 ( .A1(n208), .A2(n125), .Z(n312) );
  INVD2BWP16P90LVT U268 ( .I(a[0]), .ZN(n269) );
  IOA21D1BWP16P90LVT U269 ( .A1(n343), .A2(n80), .B(n79), .ZN(n341) );
  XOR2D1BWP16P90LVT U270 ( .A1(n326), .A2(n6), .Z(product[10]) );
  XNR2D1BWP16P90LVT U271 ( .A1(n27), .A2(n2), .ZN(product[14]) );
  AN2D1BWP16P90LVT U272 ( .A1(n211), .A2(n232), .Z(n306) );
  OR2D1BWP16P90LVT U273 ( .A1(n246), .A2(n253), .Z(n307) );
  NR2D1BWP16P90LVT U274 ( .A1(n262), .A2(n258), .ZN(n195) );
  NR2D2BWP16P90LVT U275 ( .A1(n264), .A2(n258), .ZN(n211) );
  INR2D1BWP16P90LVT U276 ( .A1(b[1]), .B1(n265), .ZN(n221) );
  ND2D1BWP16P90LVT U277 ( .A1(n233), .A2(n219), .ZN(n335) );
  ND2D1BWP16P90LVT U278 ( .A1(n247), .A2(n219), .ZN(n336) );
  NR2D2BWP16P90LVT U279 ( .A1(n268), .A2(n255), .ZN(n240) );
  ND2D2BWP16P90LVT U280 ( .A1(n332), .A2(n38), .ZN(n36) );
  NR2D1BWP16P90LVT U281 ( .A1(n255), .A2(n265), .ZN(n216) );
  NR2D2BWP16P90LVT U282 ( .A1(n256), .A2(n339), .ZN(n233) );
  NR2D2BWP16P90LVT U283 ( .A1(n254), .A2(n269), .ZN(n247) );
  NR2D1BWP16P90LVT U284 ( .A1(n259), .A2(n339), .ZN(n236) );
  ND3D4BWP16P90LVT U285 ( .A1(n334), .A2(n335), .A3(n336), .ZN(n157) );
  CKNR2D1BWP16P90 U286 ( .A1(n266), .A2(n259), .ZN(n228) );
  NR2D1BWP16P90LVT U287 ( .A1(n266), .A2(n255), .ZN(n224) );
  NR2D1BWP16P90LVT U288 ( .A1(n266), .A2(n257), .ZN(n226) );
  CKND4BWP16P90LVT U289 ( .I(a[3]), .ZN(n266) );
  XOR2D2BWP16P90LVT U290 ( .A1(n232), .A2(n211), .Z(n148) );
  XOR2D1BWP16P90LVT U291 ( .A1(n173), .A2(n166), .Z(n308) );
  ND2D1BWP16P90 U292 ( .A1(n164), .A2(n166), .ZN(n309) );
  ND2D1BWP16P90 U293 ( .A1(n164), .A2(n173), .ZN(n310) );
  ND2D1BWP16P90LVT U294 ( .A1(n166), .A2(n173), .ZN(n311) );
  ND3D1BWP16P90LVT U295 ( .A1(n309), .A2(n310), .A3(n311), .ZN(n161) );
  OR2D1BWP16P90LVT U296 ( .A1(n349), .A2(n161), .Z(n316) );
  ND2D2BWP16P90LVT U297 ( .A1(n150), .A2(n161), .ZN(n68) );
  XOR2D2BWP16P90LVT U298 ( .A1(n337), .A2(n234), .Z(n168) );
  NR2D1BWP16P90LVT U299 ( .A1(n256), .A2(n269), .ZN(n249) );
  XOR2D1BWP16P90LVT U300 ( .A1(n312), .A2(n118), .Z(n116) );
  ND2D1BWP16P90LVT U301 ( .A1(n118), .A2(n125), .ZN(n313) );
  ND2D1BWP16P90LVT U302 ( .A1(n118), .A2(n208), .ZN(n314) );
  ND2D1BWP16P90LVT U303 ( .A1(n125), .A2(n208), .ZN(n315) );
  ND3D1BWP16P90LVT U304 ( .A1(n313), .A2(n314), .A3(n315), .ZN(n115) );
  XOR3D2BWP16P90LVT U305 ( .A1(n327), .A2(n154), .A3(n152), .Z(n349) );
  NR2D1BWP16P90 U306 ( .A1(n264), .A2(n260), .ZN(n317) );
  CKND4BWP16P90LVT U307 ( .I(a[5]), .ZN(n264) );
  XOR2D4BWP16P90LVT U308 ( .A1(n181), .A2(n176), .Z(n318) );
  XOR2D1BWP16P90LVT U309 ( .A1(n318), .A2(n174), .Z(n172) );
  ND2D1BWP16P90LVT U310 ( .A1(n174), .A2(n176), .ZN(n319) );
  ND2D1BWP16P90LVT U311 ( .A1(n174), .A2(n181), .ZN(n320) );
  ND2D1BWP16P90 U312 ( .A1(n176), .A2(n181), .ZN(n321) );
  ND3D1BWP16P90LVT U313 ( .A1(n319), .A2(n320), .A3(n321), .ZN(n171) );
  AOI21D1BWP16P90LVT U314 ( .A1(n58), .A2(n66), .B(n59), .ZN(n322) );
  AOI21D1BWP16P90LVT U315 ( .A1(n58), .A2(n66), .B(n59), .ZN(n326) );
  ND2D1BWP16P90LVT U316 ( .A1(n167), .A2(n160), .ZN(n323) );
  ND2D1BWP16P90LVT U317 ( .A1(n160), .A2(n169), .ZN(n325) );
  ND2D1BWP16P90 U318 ( .A1(n146), .A2(n153), .ZN(n351) );
  XOR3D2BWP16P90LVT U319 ( .A1(n146), .A2(n153), .A3(n144), .Z(n140) );
  AOI21D1BWP16P90LVT U320 ( .A1(n58), .A2(n66), .B(n59), .ZN(n1) );
  ND3D1BWP16P90LVT U321 ( .A1(n361), .A2(n362), .A3(n363), .ZN(n327) );
  AOI21D2BWP16P90LVT U322 ( .A1(n341), .A2(n344), .B(n71), .ZN(n69) );
  OAI21D1BWP16P90LVT U323 ( .A1(n322), .A2(n48), .B(n49), .ZN(n47) );
  NR2D1BWP16P90LVT U324 ( .A1(n260), .A2(n263), .ZN(n205) );
  OR2D1BWP16P90LVT U325 ( .A1(n37), .A2(n1), .Z(n332) );
  INVD1BWP16P90LVT U326 ( .I(a[2]), .ZN(n267) );
  ND2D1BWP16P90 U327 ( .A1(n131), .A2(n126), .ZN(n329) );
  ND2D1BWP16P90LVT U328 ( .A1(n131), .A2(n133), .ZN(n330) );
  ND2D1BWP16P90 U329 ( .A1(n126), .A2(n133), .ZN(n331) );
  ND3D1BWP16P90LVT U330 ( .A1(n329), .A2(n330), .A3(n331), .ZN(n121) );
  INVD4BWP16P90LVT U331 ( .I(b[1]), .ZN(n260) );
  OR2D1BWP16P90LVT U332 ( .A1(n162), .A2(n171), .Z(n344) );
  ND2D1BWP16P90 U333 ( .A1(n50), .A2(n95), .ZN(n37) );
  XOR2D1BWP16P90LVT U334 ( .A1(n333), .A2(n233), .Z(n158) );
  ND2D1BWP16P90LVT U335 ( .A1(n233), .A2(n247), .ZN(n334) );
  INVD4BWP16P90LVT U336 ( .I(a[2]), .ZN(n339) );
  BUFFD1BWP16P90 U337 ( .I(n64), .Z(n338) );
  XOR2D1BWP16P90LVT U338 ( .A1(n220), .A2(n213), .Z(n337) );
  ND2D1BWP16P90 U339 ( .A1(n97), .A2(n56), .ZN(n6) );
  NR2D1BWP16P90 U340 ( .A1(n257), .A2(n267), .ZN(n234) );
  INVD1BWP16P90LVT U341 ( .I(n55), .ZN(n97) );
  INVD4BWP16P90LVT U342 ( .I(a[6]), .ZN(n263) );
  OAI21D1BWP16P90LVT U343 ( .A1(n56), .A2(n52), .B(n53), .ZN(n51) );
  CKND1BWP16P90LVT U344 ( .I(n66), .ZN(n65) );
  NR2D1BWP16P90 U345 ( .A1(n262), .A2(n260), .ZN(n197) );
  OAI21D1BWP16P90LVT U346 ( .A1(n56), .A2(n52), .B(n53), .ZN(n340) );
  FA1D2BWP16P90LVT U347 ( .A(n204), .B(n218), .CI(n197), .CO(n145), .S(n146)
         );
  NR2D1BWP16P90 U348 ( .A1(n264), .A2(n255), .ZN(n208) );
  NR2D1BWP16P90 U349 ( .A1(n266), .A2(n260), .ZN(n229) );
  NR2D1BWP16P90 U350 ( .A1(n268), .A2(n254), .ZN(n239) );
  NR2D1BWP16P90 U351 ( .A1(n266), .A2(n256), .ZN(n225) );
  INVD1BWP16P90 U352 ( .I(n63), .ZN(n99) );
  NR2D1BWP16P90 U353 ( .A1(n266), .A2(n254), .ZN(n223) );
  NR2D1BWP16P90 U354 ( .A1(n264), .A2(n256), .ZN(n209) );
  NR2D1BWP16P90 U355 ( .A1(n264), .A2(n257), .ZN(n210) );
  NR2D1BWP16P90 U356 ( .A1(n268), .A2(n260), .ZN(n245) );
  NR2D1BWP16P90 U357 ( .A1(n266), .A2(n258), .ZN(n227) );
  NR2D1BWP16P90 U358 ( .A1(n268), .A2(n256), .ZN(n241) );
  ND2D1BWP16P90 U359 ( .A1(n344), .A2(n73), .ZN(n10) );
  NR2D1BWP16P90 U360 ( .A1(n258), .A2(n269), .ZN(n251) );
  NR2D1BWP16P90 U361 ( .A1(n255), .A2(n263), .ZN(n200) );
  NR2D1BWP16P90 U362 ( .A1(n264), .A2(n254), .ZN(n207) );
  NR2D1BWP16P90 U363 ( .A1(n254), .A2(n263), .ZN(n199) );
  INVD1BWP16P90 U364 ( .I(n81), .ZN(n103) );
  INVD4BWP16P90LVT U365 ( .I(a[4]), .ZN(n265) );
  INVD4BWP16P90LVT U366 ( .I(b[4]), .ZN(n257) );
  CKNR2D4BWP16P90LVT U367 ( .A1(n254), .A2(n339), .ZN(n231) );
  AOI21D1BWP16P90LVT U368 ( .A1(n340), .A2(n95), .B(n44), .ZN(n38) );
  CKND1BWP16P90LVT U369 ( .I(n73), .ZN(n71) );
  NR2D1BWP16P90LVT U370 ( .A1(n138), .A2(n149), .ZN(n63) );
  ND2D1BWP16P90LVT U371 ( .A1(n138), .A2(n149), .ZN(n64) );
  CKND1BWP16P90LVT U372 ( .I(n41), .ZN(n95) );
  AN2D1BWP16P90LVT U373 ( .A1(n95), .A2(n23), .Z(n342) );
  CKND1BWP16P90LVT U374 ( .I(n42), .ZN(n44) );
  OAI21D1BWP16P90LVT U375 ( .A1(n81), .A2(n83), .B(n82), .ZN(n80) );
  OR2D1BWP16P90LVT U376 ( .A1(n172), .A2(n179), .Z(n343) );
  ND2D1BWP16P90LVT U377 ( .A1(n172), .A2(n179), .ZN(n79) );
  AOI21D1BWP16P90LVT U378 ( .A1(n51), .A2(n30), .B(n31), .ZN(n29) );
  XOR2D1BWP16P90LVT U379 ( .A1(n350), .A2(n140), .Z(n138) );
  XOR2D1BWP16P90LVT U380 ( .A1(n142), .A2(n151), .Z(n350) );
  ND2D1BWP16P90LVT U381 ( .A1(n162), .A2(n171), .ZN(n73) );
  AOI21D1BWP16P90LVT U382 ( .A1(n346), .A2(n88), .B(n85), .ZN(n83) );
  CKND1BWP16P90LVT U383 ( .I(n87), .ZN(n85) );
  NR2D1BWP16P90LVT U384 ( .A1(n113), .A2(n110), .ZN(n41) );
  AO21D1BWP16P90LVT U385 ( .A1(n44), .A2(n23), .B(n24), .Z(n345) );
  NR2D1BWP16P90LVT U386 ( .A1(n41), .A2(n32), .ZN(n30) );
  NR2D1BWP16P90LVT U387 ( .A1(n32), .A2(n25), .ZN(n23) );
  CKND1BWP16P90LVT U388 ( .I(n32), .ZN(n94) );
  CKND1BWP16P90LVT U389 ( .I(n25), .ZN(n93) );
  ND3D1BWP16P90LVT U390 ( .A1(n351), .A2(n352), .A3(n353), .ZN(n139) );
  ND2D1BWP16P90LVT U391 ( .A1(n146), .A2(n144), .ZN(n352) );
  NR2D1BWP16P90LVT U392 ( .A1(n180), .A2(n185), .ZN(n81) );
  XOR2D1BWP16P90LVT U393 ( .A1(n170), .A2(n175), .Z(n357) );
  ND2D1BWP16P90LVT U394 ( .A1(n220), .A2(n317), .ZN(n360) );
  OR2D1BWP16P90LVT U395 ( .A1(n186), .A2(n188), .Z(n346) );
  ND2D1BWP16P90LVT U396 ( .A1(n153), .A2(n144), .ZN(n353) );
  ND2D1BWP16P90LVT U397 ( .A1(n234), .A2(n317), .ZN(n359) );
  NR2D1BWP16P90LVT U398 ( .A1(n348), .A2(n127), .ZN(n55) );
  NR2D1BWP16P90LVT U399 ( .A1(n190), .A2(n238), .ZN(n89) );
  NR2D1BWP16P90LVT U400 ( .A1(n109), .A2(n108), .ZN(n32) );
  NR2D1BWP16P90LVT U401 ( .A1(n107), .A2(n191), .ZN(n25) );
  NR2D1BWP16P90LVT U402 ( .A1(n256), .A2(n265), .ZN(n217) );
  NR2D2BWP16P90LVT U403 ( .A1(n258), .A2(n263), .ZN(n203) );
  XNR2D1BWP16P90LVT U404 ( .A1(n36), .A2(n3), .ZN(product[13]) );
  NR2D1BWP16P90LVT U405 ( .A1(n257), .A2(n269), .ZN(n250) );
  OAI21D1BWP16P90LVT U406 ( .A1(n322), .A2(n28), .B(n29), .ZN(n27) );
  NR2D1BWP16P90LVT U407 ( .A1(n255), .A2(n339), .ZN(n232) );
  NR2D1BWP16P90LVT U408 ( .A1(n264), .A2(n260), .ZN(n213) );
  XNR2D1BWP16P90LVT U409 ( .A1(n62), .A2(n7), .ZN(product[9]) );
  OAI21D1BWP16P90LVT U410 ( .A1(n65), .A2(n63), .B(n338), .ZN(n62) );
  NR2D1BWP16P90LVT U411 ( .A1(n255), .A2(n269), .ZN(n248) );
  XOR2D1BWP16P90LVT U412 ( .A1(n8), .A2(n65), .Z(product[8]) );
  XOR2D1BWP16P90 U413 ( .A1(n9), .A2(n69), .Z(product[7]) );
  XNR2D1BWP16P90 U414 ( .A1(n10), .A2(n341), .ZN(product[6]) );
  XOR2D1BWP16P90LVT U415 ( .A1(n12), .A2(n83), .Z(product[4]) );
  XNR2D1BWP16P90LVT U416 ( .A1(n13), .A2(n88), .ZN(product[3]) );
  XOR2D1BWP16P90LVT U417 ( .A1(n14), .A2(n92), .Z(product[2]) );
  CKND1BWP16P90LVT U418 ( .I(n89), .ZN(n105) );
  AN2D1BWP16P90LVT U419 ( .A1(n307), .A2(n92), .Z(product[1]) );
  NR2D1BWP16P90LVT U420 ( .A1(n262), .A2(n259), .ZN(n196) );
  NR2D2BWP16P90LVT U421 ( .A1(n55), .A2(n52), .ZN(n50) );
  NR2D2BWP16P90LVT U422 ( .A1(n114), .A2(n119), .ZN(n52) );
  CKND1BWP16P90LVT U423 ( .I(n52), .ZN(n96) );
  NR2D1BWP16P90 U424 ( .A1(n262), .A2(n254), .ZN(n191) );
  NR2D1BWP16P90 U425 ( .A1(n262), .A2(n255), .ZN(n192) );
  NR2D1BWP16P90 U426 ( .A1(n262), .A2(n256), .ZN(n193) );
  NR2D1BWP16P90 U427 ( .A1(n262), .A2(n257), .ZN(n194) );
  NR2D1BWP16P90LVT U428 ( .A1(n261), .A2(n262), .ZN(n198) );
  AOI21D1BWP16P90 U429 ( .A1(n51), .A2(n342), .B(n345), .ZN(n18) );
  INVD1BWP16P90 U430 ( .I(n340), .ZN(n49) );
  XOR3D2BWP16P90LVT U431 ( .A1(n124), .A2(n129), .A3(n122), .Z(n348) );
  OAI21D1BWP16P90 U432 ( .A1(n17), .A2(n322), .B(n18), .ZN(product[15]) );
  INVD1BWP16P90LVT U433 ( .I(n50), .ZN(n48) );
  ND2D1BWP16P90 U434 ( .A1(n50), .A2(n342), .ZN(n17) );
  NR2D2BWP16P90LVT U435 ( .A1(n128), .A2(n137), .ZN(n60) );
  NR2D1BWP16P90LVT U436 ( .A1(n259), .A2(n263), .ZN(n204) );
  NR2D1BWP16P90 U437 ( .A1(n256), .A2(n263), .ZN(n201) );
  NR2D1BWP16P90 U438 ( .A1(n268), .A2(n259), .ZN(n244) );
  NR2D1BWP16P90 U439 ( .A1(n259), .A2(n269), .ZN(n252) );
  NR2D1BWP16P90LVT U440 ( .A1(n264), .A2(n259), .ZN(n212) );
  NR2D1BWP16P90LVT U441 ( .A1(n259), .A2(n265), .ZN(n220) );
  INVD1BWP16P90 U442 ( .I(n60), .ZN(n98) );
  NR2D1BWP16P90 U443 ( .A1(n260), .A2(n269), .ZN(n253) );
  NR2D1BWP16P90 U444 ( .A1(n260), .A2(n339), .ZN(n237) );
  ND2D1BWP16P90 U445 ( .A1(n61), .A2(n98), .ZN(n7) );
  NR2D1BWP16P90 U446 ( .A1(n261), .A2(n269), .ZN(product[0]) );
  NR2D1BWP16P90 U447 ( .A1(n261), .A2(n339), .ZN(n238) );
  NR2D1BWP16P90 U448 ( .A1(n261), .A2(n268), .ZN(n246) );
  NR2D1BWP16P90 U449 ( .A1(n261), .A2(n266), .ZN(n230) );
  NR2D1BWP16P90 U450 ( .A1(n261), .A2(n264), .ZN(n214) );
  NR2D1BWP16P90 U451 ( .A1(n261), .A2(n263), .ZN(n206) );
  NR2D1BWP16P90LVT U452 ( .A1(n261), .A2(n265), .ZN(n222) );
  ND2D1BWP16P90 U453 ( .A1(n343), .A2(n79), .ZN(n11) );
  XNR2D1BWP20P90LVT U454 ( .A1(n11), .A2(n80), .ZN(product[5]) );
  ND2D1BWP16P90 U455 ( .A1(n316), .A2(n68), .ZN(n9) );
  FA1D2BWP16P90LVT U456 ( .A(n306), .B(n145), .CI(n136), .CO(n131), .S(n132)
         );
  NR2D1BWP16P90LVT U457 ( .A1(n268), .A2(n257), .ZN(n242) );
  NR2D1BWP16P90 U458 ( .A1(n254), .A2(n265), .ZN(n215) );
  NR2D1BWP16P90LVT U459 ( .A1(n257), .A2(n265), .ZN(n218) );
  ND2D1BWP16P90LVT U460 ( .A1(n142), .A2(n151), .ZN(n354) );
  ND2D1BWP16P90LVT U461 ( .A1(n142), .A2(n140), .ZN(n355) );
  ND2D1BWP16P90LVT U462 ( .A1(n151), .A2(n140), .ZN(n356) );
  ND3D1BWP16P90LVT U463 ( .A1(n354), .A2(n355), .A3(n356), .ZN(n137) );
  XNR2D1BWP16P90LVT U464 ( .A1(n47), .A2(n4), .ZN(product[12]) );
  OAI21D1BWP16P90LVT U465 ( .A1(n326), .A2(n55), .B(n56), .ZN(n54) );
  ND2D1BWP16P90LVT U466 ( .A1(n234), .A2(n220), .ZN(n358) );
  ND2D1BWP16P90 U467 ( .A1(n170), .A2(n175), .ZN(n361) );
  ND2D1BWP16P90 U468 ( .A1(n170), .A2(n168), .ZN(n362) );
  ND2D1BWP16P90 U469 ( .A1(n175), .A2(n168), .ZN(n363) );
  ND3D1BWP16P90LVT U470 ( .A1(n361), .A2(n362), .A3(n363), .ZN(n163) );
  FA1D1BWP16P90LVT U471 ( .A(n134), .B(n143), .CI(n141), .CO(n129), .S(n130)
         );
  FA1D2BWP16P90LVT U472 ( .A(n148), .B(n157), .CI(n155), .CO(n141), .S(n142)
         );
  FA1D2BWP16P90LVT U473 ( .A(n226), .B(n240), .CI(n198), .CO(n155), .S(n156)
         );
  INVD4BWP16P90LVT U474 ( .I(b[7]), .ZN(n254) );
  INVD4BWP16P90LVT U475 ( .I(b[3]), .ZN(n258) );
  NR2D1BWP16P90LVT U476 ( .A1(n268), .A2(n258), .ZN(n243) );
  NR2D1BWP16P90LVT U477 ( .A1(n258), .A2(n267), .ZN(n235) );
  XNR2D1BWP16P90LVT U478 ( .A1(n54), .A2(n5), .ZN(product[11]) );
  HA1D1BWP16P90LVT U479 ( .A(n221), .B(n228), .CO(n177), .S(n178) );
  OAI21D2BWP16P90LVT U480 ( .A1(n60), .A2(n64), .B(n61), .ZN(n59) );
  CKND2BWP16P90LVT U481 ( .I(b[0]), .ZN(n261) );
endmodule


module stage2_mul_out ( clk, reset, sum_q, c_q, c, d );
  input [7:0] sum_q;
  input [7:0] c_q;
  input [7:0] c;
  output [15:0] d;
  input clk, reset;
  wire   cz, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15, N16, N17, N18,
         N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29, N30, N31, N32,
         N33, N34, N35, N36, n2, n3, n4, n1, n50;

  DFCNQD2BWP16P90LVT cz_reg ( .D(n4), .CP(clk), .CDN(n50), .Q(cz) );
  DFCNQD2BWP16P90LVT d_reg_15_ ( .D(N36), .CP(clk), .CDN(n50), .Q(d[15]) );
  DFCNQD2BWP16P90LVT d_reg_14_ ( .D(N35), .CP(clk), .CDN(n50), .Q(d[14]) );
  DFCNQD2BWP16P90LVT d_reg_13_ ( .D(N34), .CP(clk), .CDN(n50), .Q(d[13]) );
  DFCNQD2BWP16P90LVT d_reg_12_ ( .D(N33), .CP(clk), .CDN(n50), .Q(d[12]) );
  DFCNQD2BWP16P90LVT d_reg_11_ ( .D(N32), .CP(clk), .CDN(n50), .Q(d[11]) );
  DFCNQD2BWP16P90LVT d_reg_10_ ( .D(N31), .CP(clk), .CDN(n50), .Q(d[10]) );
  DFCNQD2BWP16P90LVT d_reg_9_ ( .D(N30), .CP(clk), .CDN(n50), .Q(d[9]) );
  DFCNQD2BWP16P90LVT d_reg_8_ ( .D(N29), .CP(clk), .CDN(n50), .Q(d[8]) );
  DFCNQD2BWP16P90LVT d_reg_7_ ( .D(N28), .CP(clk), .CDN(n50), .Q(d[7]) );
  DFCNQD2BWP16P90LVT d_reg_6_ ( .D(N27), .CP(clk), .CDN(n50), .Q(d[6]) );
  DFCNQD2BWP16P90LVT d_reg_5_ ( .D(N26), .CP(clk), .CDN(n50), .Q(d[5]) );
  DFCNQD2BWP16P90LVT d_reg_4_ ( .D(N25), .CP(clk), .CDN(n50), .Q(d[4]) );
  DFCNQD2BWP16P90LVT d_reg_3_ ( .D(N24), .CP(clk), .CDN(n50), .Q(d[3]) );
  DFCNQD2BWP16P90LVT d_reg_2_ ( .D(N23), .CP(clk), .CDN(n50), .Q(d[2]) );
  DFCNQD2BWP16P90LVT d_reg_1_ ( .D(N22), .CP(clk), .CDN(n50), .Q(d[1]) );
  DFCNQD2BWP16P90LVT d_reg_0_ ( .D(N21), .CP(clk), .CDN(n50), .Q(d[0]) );
  stage2_mul_out_DW_mult_uns_2 mult_38 ( .a(sum_q), .b(c_q), .product({N20, 
        N19, N18, N17, N16, N15, N14, N13, N12, N11, N10, N9, N8, N7, N6, N5})
         );
  CKND1BWP16P90LVT U3 ( .I(cz), .ZN(n1) );
  NR4D1BWP16P90LVT U4 ( .A1(c[3]), .A2(c[2]), .A3(c[1]), .A4(c[0]), .ZN(n2) );
  NR4D1BWP16P90LVT U5 ( .A1(c[7]), .A2(c[6]), .A3(c[5]), .A4(c[4]), .ZN(n3) );
  AN2D1BWP16P90LVT U6 ( .A1(n2), .A2(n3), .Z(n4) );
  INVD1BWP16P90LVT U7 ( .I(reset), .ZN(n50) );
  AN2D1BWP16P90LVT U8 ( .A1(N5), .A2(n1), .Z(N21) );
  AN2D1BWP16P90LVT U9 ( .A1(N6), .A2(n1), .Z(N22) );
  AN2D1BWP16P90LVT U10 ( .A1(N7), .A2(n1), .Z(N23) );
  AN2D1BWP16P90LVT U11 ( .A1(N8), .A2(n1), .Z(N24) );
  AN2D1BWP16P90LVT U12 ( .A1(N9), .A2(n1), .Z(N25) );
  AN2D1BWP16P90LVT U13 ( .A1(N10), .A2(n1), .Z(N26) );
  AN2D1BWP16P90LVT U14 ( .A1(N11), .A2(n1), .Z(N27) );
  AN2D1BWP16P90LVT U15 ( .A1(N12), .A2(n1), .Z(N28) );
  AN2D1BWP16P90LVT U16 ( .A1(N13), .A2(n1), .Z(N29) );
  AN2D1BWP16P90LVT U17 ( .A1(N14), .A2(n1), .Z(N30) );
  AN2D1BWP16P90LVT U18 ( .A1(N15), .A2(n1), .Z(N31) );
  AN2D1BWP16P90LVT U19 ( .A1(N16), .A2(n1), .Z(N32) );
  AN2D1BWP16P90LVT U20 ( .A1(N17), .A2(n1), .Z(N33) );
  AN2D1BWP16P90LVT U21 ( .A1(N18), .A2(n1), .Z(N34) );
  AN2D1BWP16P90LVT U22 ( .A1(N19), .A2(n1), .Z(N35) );
  AN2D1BWP16P90LVT U23 ( .A1(N20), .A2(n1), .Z(N36) );
endmodule


module hw2_clock_gating ( clk, reset, a, b, c, s, d );
  input [7:0] a;
  input [7:0] b;
  input [7:0] c;
  output [15:0] d;
  input clk, reset, s;
  wire   n1, n2, n3, n4, n5, n6, n7, n8;
  wire   [7:0] sum1_q;
  wire   [7:0] c1_q;

  stage1_addsub_cg u_s1 ( .clk(clk), .reset(reset), .a(a), .b(b), .c({n8, n7, 
        n6, n5, n4, n3, n2, n1}), .s(s), .sum_q(sum1_q), .c_q(c1_q) );
  stage2_mul_out u_s2 ( .clk(clk), .reset(reset), .sum_q(sum1_q), .c_q(c1_q), 
        .c(c), .d(d) );
  CKBD1BWP16P90LVT U1 ( .I(c[0]), .Z(n1) );
  CKBD1BWP20P90 U2 ( .I(c[1]), .Z(n2) );
  CKBD1BWP20P90 U3 ( .I(c[2]), .Z(n3) );
  CKBD1BWP20P90 U4 ( .I(c[3]), .Z(n4) );
  CKBD1BWP16P90LVT U5 ( .I(c[4]), .Z(n5) );
  CKBD1BWP20P90 U6 ( .I(c[5]), .Z(n6) );
  CKBD1BWP20P90 U7 ( .I(c[6]), .Z(n7) );
  CKBD1BWP20P90 U8 ( .I(c[7]), .Z(n8) );
endmodule

