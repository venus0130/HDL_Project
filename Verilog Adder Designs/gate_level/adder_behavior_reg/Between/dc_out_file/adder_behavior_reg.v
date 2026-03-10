/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12
// Date      : Thu Oct  9 14:21:23 2025
/////////////////////////////////////////////////////////////


module adder_behavior_reg_DW01_add_4 ( SUM, \A[0] , \B[31] , \B[30] , \B[29] , 
        \B[28] , \B[27] , \B[26] , \B[25] , \B[24] , \B[23] , \B[22] , \B[21] , 
        \B[20] , \B[19] , \B[18] , \B[17] , \B[16] , \B[15] , \B[14] , \B[13] , 
        \B[12] , \B[11] , \B[10] , \B[9] , \B[8] , \B[7] , \B[6] , \B[5] , 
        \B[4] , \B[3] , \B[2] , \B[1] , \B[0]  );
  output [32:0] SUM;
  input \A[0] , \B[31] , \B[30] , \B[29] , \B[28] , \B[27] , \B[26] , \B[25] ,
         \B[24] , \B[23] , \B[22] , \B[21] , \B[20] , \B[19] , \B[18] ,
         \B[17] , \B[16] , \B[15] , \B[14] , \B[13] , \B[12] , \B[11] ,
         \B[10] , \B[9] , \B[8] , \B[7] , \B[6] , \B[5] , \B[4] , \B[3] ,
         \B[2] , \B[1] , \B[0] ;
  wire   n1, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31,
         n32, n33, n34, n37, n40, n41, n42, A_0_, n116, n117, n118, n119, n120,
         n121;
  wire   [31:0] B;
  assign B[31] = \B[31] ;
  assign B[30] = \B[30] ;
  assign B[29] = \B[29] ;
  assign B[28] = \B[28] ;
  assign B[27] = \B[27] ;
  assign B[26] = \B[26] ;
  assign B[25] = \B[25] ;
  assign B[24] = \B[24] ;
  assign B[23] = \B[23] ;
  assign B[22] = \B[22] ;
  assign B[21] = \B[21] ;
  assign B[20] = \B[20] ;
  assign B[19] = \B[19] ;
  assign B[18] = \B[18] ;
  assign B[17] = \B[17] ;
  assign B[16] = \B[16] ;
  assign B[15] = \B[15] ;
  assign B[14] = \B[14] ;
  assign B[13] = \B[13] ;
  assign B[12] = \B[12] ;
  assign B[11] = \B[11] ;
  assign B[10] = \B[10] ;
  assign B[9] = \B[9] ;
  assign B[8] = \B[8] ;
  assign B[7] = \B[7] ;
  assign B[6] = \B[6] ;
  assign B[5] = \B[5] ;
  assign B[4] = \B[4] ;
  assign B[3] = \B[3] ;
  assign B[2] = \B[2] ;
  assign B[1] = \B[1] ;
  assign B[0] = \B[0] ;
  assign A_0_ = \A[0] ;

  CKND1BWP16P90LVT U78 ( .I(A_0_), .ZN(n116) );
  ND2D1BWP16P90LVT U79 ( .A1(n119), .A2(n120), .ZN(SUM[30]) );
  NR2D1BWP16P90LVT U80 ( .A1(n116), .A2(B[0]), .ZN(n40) );
  OR2D1BWP16P90 U81 ( .A1(n7), .A2(B[29]), .Z(n6) );
  ND2D1BWP16P90LVT U82 ( .A1(n6), .A2(B[30]), .ZN(n119) );
  ND2D1BWP16P90LVT U83 ( .A1(n117), .A2(n118), .ZN(n120) );
  CKND1BWP16P90LVT U84 ( .I(n6), .ZN(n117) );
  CKND1BWP16P90LVT U85 ( .I(B[30]), .ZN(n118) );
  XNR2D1BWP16P90 U86 ( .A1(n10), .A2(B[26]), .ZN(SUM[26]) );
  XNR2D1BWP16P90 U87 ( .A1(n9), .A2(B[27]), .ZN(SUM[27]) );
  XNR2D1BWP16P90 U88 ( .A1(n12), .A2(B[24]), .ZN(SUM[24]) );
  XNR2D1BWP16P90 U89 ( .A1(n11), .A2(B[25]), .ZN(SUM[25]) );
  XNR2D1BWP16P90 U90 ( .A1(n13), .A2(B[23]), .ZN(SUM[23]) );
  XNR2D1BWP16P90 U91 ( .A1(n20), .A2(B[16]), .ZN(SUM[16]) );
  XNR2D1BWP16P90 U92 ( .A1(n22), .A2(B[14]), .ZN(SUM[14]) );
  XNR2D1BWP16P90 U93 ( .A1(n21), .A2(B[15]), .ZN(SUM[15]) );
  XNR2D1BWP16P90 U94 ( .A1(n24), .A2(B[12]), .ZN(SUM[12]) );
  XNR2D1BWP16P90 U95 ( .A1(n23), .A2(B[13]), .ZN(SUM[13]) );
  XNR2D1BWP16P90 U96 ( .A1(n26), .A2(B[10]), .ZN(SUM[10]) );
  XNR2D1BWP16P90 U97 ( .A1(n25), .A2(B[11]), .ZN(SUM[11]) );
  XNR2D1BWP16P90 U98 ( .A1(n27), .A2(B[9]), .ZN(SUM[9]) );
  XNR2D1BWP16P90 U99 ( .A1(n28), .A2(B[8]), .ZN(SUM[8]) );
  XNR2D1BWP16P90 U100 ( .A1(n29), .A2(B[7]), .ZN(SUM[7]) );
  XNR2D1BWP16P90 U101 ( .A1(n30), .A2(B[6]), .ZN(SUM[6]) );
  XNR2D1BWP16P90 U102 ( .A1(n32), .A2(B[4]), .ZN(SUM[4]) );
  XNR2D1BWP16P90 U103 ( .A1(n31), .A2(B[5]), .ZN(SUM[5]) );
  XNR2D1BWP16P90 U104 ( .A1(n33), .A2(B[3]), .ZN(SUM[3]) );
  CKND1BWP16P90LVT U105 ( .I(A_0_), .ZN(n42) );
  NR2D1BWP16P90 U106 ( .A1(n42), .A2(B[0]), .ZN(n121) );
  XNR2D1BWP16P90LVT U107 ( .A1(n8), .A2(B[28]), .ZN(SUM[28]) );
  CKND1BWP16P90LVT U108 ( .I(n4), .ZN(SUM[32]) );
  ND2D1BWP16P90LVT U109 ( .A1(n34), .A2(n40), .ZN(n33) );
  NR2D1BWP16P90LVT U110 ( .A1(B[2]), .A2(B[1]), .ZN(n34) );
  OR2D1BWP16P90LVT U111 ( .A1(n32), .A2(B[4]), .Z(n31) );
  OR2D1BWP16P90LVT U112 ( .A1(n27), .A2(B[9]), .Z(n26) );
  OR2D1BWP16P90LVT U113 ( .A1(n11), .A2(B[25]), .Z(n10) );
  OR2D1BWP16P90LVT U114 ( .A1(n10), .A2(B[26]), .Z(n9) );
  OR2D1BWP16P90LVT U115 ( .A1(n9), .A2(B[27]), .Z(n8) );
  OR2D1BWP16P90LVT U116 ( .A1(n12), .A2(B[24]), .Z(n11) );
  OR2D1BWP16P90LVT U117 ( .A1(n33), .A2(B[3]), .Z(n32) );
  OR2D1BWP16P90LVT U118 ( .A1(n15), .A2(B[21]), .Z(n14) );
  OR2D1BWP16P90LVT U119 ( .A1(n20), .A2(B[16]), .Z(n19) );
  OR2D1BWP16P90LVT U120 ( .A1(n19), .A2(B[17]), .Z(n18) );
  OR2D1BWP16P90LVT U121 ( .A1(n18), .A2(B[18]), .Z(n17) );
  OR2D1BWP16P90LVT U122 ( .A1(n17), .A2(B[19]), .Z(n16) );
  OR2D1BWP16P90LVT U123 ( .A1(n16), .A2(B[20]), .Z(n15) );
  OR2D1BWP16P90LVT U124 ( .A1(n26), .A2(B[10]), .Z(n25) );
  OR2D1BWP16P90LVT U125 ( .A1(n31), .A2(B[5]), .Z(n30) );
  OR2D1BWP16P90LVT U126 ( .A1(n23), .A2(B[13]), .Z(n22) );
  OR2D1BWP16P90LVT U127 ( .A1(n22), .A2(B[14]), .Z(n21) );
  OR2D1BWP16P90LVT U128 ( .A1(n21), .A2(B[15]), .Z(n20) );
  OR2D1BWP16P90LVT U129 ( .A1(n24), .A2(B[12]), .Z(n23) );
  OR2D1BWP16P90LVT U130 ( .A1(n14), .A2(B[22]), .Z(n13) );
  OR2D1BWP16P90LVT U131 ( .A1(n25), .A2(B[11]), .Z(n24) );
  OR2D1BWP16P90LVT U132 ( .A1(n29), .A2(B[7]), .Z(n28) );
  OR2D1BWP16P90LVT U133 ( .A1(n30), .A2(B[6]), .Z(n29) );
  OR2D1BWP16P90LVT U134 ( .A1(n13), .A2(B[23]), .Z(n12) );
  OR2D1BWP16P90LVT U135 ( .A1(n28), .A2(B[8]), .Z(n27) );
  OR2D1BWP16P90LVT U136 ( .A1(n8), .A2(B[28]), .Z(n7) );
  XOR2D1BWP16P90LVT U137 ( .A1(n121), .A2(B[1]), .Z(SUM[1]) );
  OR2D1BWP16P90LVT U138 ( .A1(n6), .A2(B[30]), .Z(n5) );
  CKND1BWP16P90LVT U139 ( .I(B[31]), .ZN(n41) );
  CKND1BWP16P90LVT U140 ( .I(n121), .ZN(n1) );
  XNR2D1BWP16P90LVT U141 ( .A1(n42), .A2(B[0]), .ZN(SUM[0]) );
  XNR2D1BWP16P90LVT U142 ( .A1(n7), .A2(B[29]), .ZN(SUM[29]) );
  XNR2D1BWP16P90 U143 ( .A1(n19), .A2(B[17]), .ZN(SUM[17]) );
  XNR2D1BWP16P90 U144 ( .A1(n18), .A2(B[18]), .ZN(SUM[18]) );
  XNR2D1BWP16P90 U145 ( .A1(n17), .A2(B[19]), .ZN(SUM[19]) );
  XNR2D1BWP16P90 U146 ( .A1(n16), .A2(B[20]), .ZN(SUM[20]) );
  XNR2D1BWP16P90 U147 ( .A1(n15), .A2(B[21]), .ZN(SUM[21]) );
  XNR2D1BWP16P90LVT U148 ( .A1(n14), .A2(B[22]), .ZN(SUM[22]) );
  XOR2D1BWP16P90LVT U149 ( .A1(n37), .A2(B[2]), .Z(SUM[2]) );
  NR2D1BWP16P90 U150 ( .A1(n1), .A2(B[1]), .ZN(n37) );
  HA1D1BWP16P90LVT U151 ( .A(n41), .B(n5), .CO(n4), .S(SUM[31]) );
endmodule


module adder_behavior_reg_DW01_add_5 ( B, SUM, \A[31] , \A[30] , \A[29] , 
        \A[28] , \A[27] , \A[26] , \A[25] , \A[24] , \A[23] , \A[22] , \A[21] , 
        \A[20] , \A[19] , \A[18] , \A[17] , \A[16] , \A[15] , \A[14] , \A[13] , 
        \A[12] , \A[11] , \A[10] , \A[9] , \A[8] , \A[7] , \A[6] , \A[5] , 
        \A[4] , \A[3] , \A[2] , \A[1] , \A[0]  );
  input [32:0] B;
  output [32:0] SUM;
  input \A[31] , \A[30] , \A[29] , \A[28] , \A[27] , \A[26] , \A[25] , \A[24] ,
         \A[23] , \A[22] , \A[21] , \A[20] , \A[19] , \A[18] , \A[17] ,
         \A[16] , \A[15] , \A[14] , \A[13] , \A[12] , \A[11] , \A[10] , \A[9] ,
         \A[8] , \A[7] , \A[6] , \A[5] , \A[4] , \A[3] , \A[2] , \A[1] ,
         \A[0] ;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n32, n33, n34, n35, n36, n37, n39, n41, n42, n43, n44, n45, n47, n49,
         n50, n51, n52, n53, n55, n57, n58, n59, n60, n61, n63, n65, n66, n67,
         n68, n69, n71, n73, n74, n75, n76, n77, n79, n81, n82, n83, n84, n85,
         n87, n89, n90, n91, n92, n93, n95, n97, n98, n99, n100, n101, n103,
         n105, n106, n107, n108, n109, n111, n113, n114, n115, n116, n117,
         n119, n121, n122, n123, n124, n125, n127, n129, n130, n131, n132,
         n133, n135, n137, n138, n139, n140, n141, n143, n145, n146, n147,
         n148, n150, n151, n153, n155, n157, n159, n161, n163, n165, n167,
         n169, n171, n173, n175, n177, n179, n286, n287, n288, n289, n290,
         n291, n292, n293, n294, n295, n296, n297, n298, n299, n300, n301,
         n302, n303, n304;
  wire   [31:0] A;
  assign A[31] = \A[31] ;
  assign A[30] = \A[30] ;
  assign A[29] = \A[29] ;
  assign A[28] = \A[28] ;
  assign A[27] = \A[27] ;
  assign A[26] = \A[26] ;
  assign A[25] = \A[25] ;
  assign A[24] = \A[24] ;
  assign A[23] = \A[23] ;
  assign A[22] = \A[22] ;
  assign A[21] = \A[21] ;
  assign A[20] = \A[20] ;
  assign A[19] = \A[19] ;
  assign A[18] = \A[18] ;
  assign A[17] = \A[17] ;
  assign A[16] = \A[16] ;
  assign A[15] = \A[15] ;
  assign A[14] = \A[14] ;
  assign A[13] = \A[13] ;
  assign A[12] = \A[12] ;
  assign A[11] = \A[11] ;
  assign A[10] = \A[10] ;
  assign A[9] = \A[9] ;
  assign A[8] = \A[8] ;
  assign A[7] = \A[7] ;
  assign A[6] = \A[6] ;
  assign A[5] = \A[5] ;
  assign A[4] = \A[4] ;
  assign A[3] = \A[3] ;
  assign A[2] = \A[2] ;
  assign A[1] = \A[1] ;
  assign A[0] = \A[0] ;

  ND2D1BWP16P90LVT U7 ( .A1(n151), .A2(n36), .ZN(n2) );
  ND2D1BWP16P90LVT U10 ( .A1(B[29]), .A2(A[29]), .ZN(n36) );
  ND2D1BWP16P90LVT U15 ( .A1(n291), .A2(n41), .ZN(n3) );
  ND2D1BWP16P90LVT U18 ( .A1(B[28]), .A2(A[28]), .ZN(n41) );
  ND2D1BWP16P90LVT U21 ( .A1(n153), .A2(n44), .ZN(n4) );
  ND2D1BWP16P90LVT U24 ( .A1(B[27]), .A2(A[27]), .ZN(n44) );
  ND2D1BWP16P90LVT U29 ( .A1(n292), .A2(n49), .ZN(n5) );
  ND2D1BWP16P90LVT U32 ( .A1(B[26]), .A2(A[26]), .ZN(n49) );
  ND2D1BWP16P90LVT U35 ( .A1(n155), .A2(n52), .ZN(n6) );
  ND2D1BWP16P90LVT U38 ( .A1(B[25]), .A2(A[25]), .ZN(n52) );
  ND2D1BWP16P90LVT U43 ( .A1(n293), .A2(n57), .ZN(n7) );
  ND2D1BWP16P90LVT U46 ( .A1(B[24]), .A2(A[24]), .ZN(n57) );
  ND2D1BWP16P90LVT U49 ( .A1(n157), .A2(n60), .ZN(n8) );
  ND2D1BWP16P90LVT U52 ( .A1(B[23]), .A2(A[23]), .ZN(n60) );
  ND2D1BWP16P90LVT U57 ( .A1(n296), .A2(n65), .ZN(n9) );
  ND2D1BWP16P90LVT U60 ( .A1(B[22]), .A2(A[22]), .ZN(n65) );
  ND2D1BWP16P90LVT U63 ( .A1(n159), .A2(n68), .ZN(n10) );
  ND2D1BWP16P90LVT U66 ( .A1(B[21]), .A2(A[21]), .ZN(n68) );
  ND2D1BWP16P90LVT U71 ( .A1(n295), .A2(n73), .ZN(n11) );
  ND2D1BWP16P90LVT U74 ( .A1(B[20]), .A2(A[20]), .ZN(n73) );
  ND2D1BWP16P90LVT U77 ( .A1(n161), .A2(n76), .ZN(n12) );
  ND2D1BWP16P90LVT U80 ( .A1(B[19]), .A2(A[19]), .ZN(n76) );
  ND2D1BWP16P90LVT U85 ( .A1(n297), .A2(n81), .ZN(n13) );
  ND2D1BWP16P90LVT U88 ( .A1(B[18]), .A2(A[18]), .ZN(n81) );
  ND2D1BWP16P90LVT U91 ( .A1(n163), .A2(n84), .ZN(n14) );
  ND2D1BWP16P90LVT U94 ( .A1(B[17]), .A2(A[17]), .ZN(n84) );
  ND2D1BWP16P90LVT U99 ( .A1(n298), .A2(n89), .ZN(n15) );
  ND2D1BWP16P90LVT U102 ( .A1(B[16]), .A2(A[16]), .ZN(n89) );
  ND2D1BWP16P90LVT U105 ( .A1(n165), .A2(n92), .ZN(n16) );
  ND2D1BWP16P90LVT U108 ( .A1(B[15]), .A2(A[15]), .ZN(n92) );
  ND2D1BWP16P90LVT U113 ( .A1(n299), .A2(n97), .ZN(n17) );
  ND2D1BWP16P90LVT U116 ( .A1(B[14]), .A2(A[14]), .ZN(n97) );
  ND2D1BWP16P90LVT U119 ( .A1(n167), .A2(n100), .ZN(n18) );
  ND2D1BWP16P90LVT U122 ( .A1(B[13]), .A2(A[13]), .ZN(n100) );
  ND2D1BWP16P90LVT U127 ( .A1(n300), .A2(n105), .ZN(n19) );
  ND2D1BWP16P90LVT U130 ( .A1(B[12]), .A2(A[12]), .ZN(n105) );
  ND2D1BWP16P90LVT U133 ( .A1(n169), .A2(n108), .ZN(n20) );
  ND2D1BWP16P90LVT U136 ( .A1(B[11]), .A2(A[11]), .ZN(n108) );
  ND2D1BWP16P90LVT U141 ( .A1(n301), .A2(n113), .ZN(n21) );
  ND2D1BWP16P90LVT U144 ( .A1(B[10]), .A2(A[10]), .ZN(n113) );
  ND2D1BWP16P90LVT U147 ( .A1(n171), .A2(n116), .ZN(n22) );
  ND2D1BWP16P90LVT U150 ( .A1(B[9]), .A2(A[9]), .ZN(n116) );
  ND2D1BWP16P90LVT U155 ( .A1(n302), .A2(n121), .ZN(n23) );
  ND2D1BWP16P90LVT U158 ( .A1(B[8]), .A2(A[8]), .ZN(n121) );
  ND2D1BWP16P90LVT U161 ( .A1(n173), .A2(n124), .ZN(n24) );
  ND2D1BWP16P90LVT U164 ( .A1(B[7]), .A2(A[7]), .ZN(n124) );
  ND2D1BWP16P90LVT U169 ( .A1(n304), .A2(n129), .ZN(n25) );
  ND2D1BWP16P90LVT U172 ( .A1(B[6]), .A2(A[6]), .ZN(n129) );
  OAI21D1BWP16P90LVT U174 ( .A1(n133), .A2(n131), .B(n132), .ZN(n130) );
  ND2D1BWP16P90LVT U175 ( .A1(n175), .A2(n132), .ZN(n26) );
  ND2D1BWP16P90LVT U178 ( .A1(B[5]), .A2(A[5]), .ZN(n132) );
  ND2D1BWP16P90LVT U183 ( .A1(n303), .A2(n137), .ZN(n27) );
  ND2D1BWP16P90LVT U186 ( .A1(B[4]), .A2(A[4]), .ZN(n137) );
  OAI21D1BWP16P90LVT U188 ( .A1(n141), .A2(n139), .B(n140), .ZN(n138) );
  ND2D1BWP16P90LVT U189 ( .A1(n177), .A2(n140), .ZN(n28) );
  ND2D1BWP16P90LVT U192 ( .A1(B[3]), .A2(A[3]), .ZN(n140) );
  ND2D1BWP16P90LVT U197 ( .A1(n294), .A2(n145), .ZN(n29) );
  ND2D1BWP16P90LVT U200 ( .A1(B[2]), .A2(A[2]), .ZN(n145) );
  OAI21D1BWP16P90LVT U202 ( .A1(n147), .A2(n150), .B(n148), .ZN(n146) );
  ND2D1BWP16P90LVT U203 ( .A1(n179), .A2(n148), .ZN(n30) );
  ND2D1BWP16P90LVT U206 ( .A1(B[1]), .A2(A[1]), .ZN(n148) );
  ND2D1BWP16P90LVT U211 ( .A1(B[0]), .A2(A[0]), .ZN(n150) );
  FA1D1BWP16P90LVT U215 ( .A(A[31]), .B(B[31]), .CI(n33), .CO(n32), .S(SUM[31]) );
  OR2D1BWP16P90LVT U216 ( .A1(B[0]), .A2(A[0]), .Z(n286) );
  NR2D1BWP16P90LVT U217 ( .A1(B[29]), .A2(A[29]), .ZN(n35) );
  OAI21D1BWP16P90LVT U218 ( .A1(n37), .A2(n35), .B(n36), .ZN(n34) );
  XOR2D1BWP16P90LVT U219 ( .A1(A[30]), .A2(B[30]), .Z(n287) );
  XOR2D1BWP16P90LVT U220 ( .A1(n287), .A2(n34), .Z(SUM[30]) );
  ND2D1BWP16P90LVT U221 ( .A1(n34), .A2(B[30]), .ZN(n288) );
  ND2D1BWP16P90LVT U222 ( .A1(n34), .A2(A[30]), .ZN(n289) );
  ND3D1BWP16P90LVT U223 ( .A1(n288), .A2(n289), .A3(n290), .ZN(n33) );
  ND2D1BWP16P90LVT U224 ( .A1(B[30]), .A2(A[30]), .ZN(n290) );
  OR2D1BWP16P90LVT U225 ( .A1(B[28]), .A2(A[28]), .Z(n291) );
  OR2D1BWP16P90LVT U226 ( .A1(B[26]), .A2(A[26]), .Z(n292) );
  OR2D1BWP16P90LVT U227 ( .A1(B[24]), .A2(A[24]), .Z(n293) );
  OR2D1BWP16P90LVT U228 ( .A1(B[2]), .A2(A[2]), .Z(n294) );
  OR2D1BWP16P90LVT U229 ( .A1(B[20]), .A2(A[20]), .Z(n295) );
  OR2D1BWP16P90LVT U230 ( .A1(B[22]), .A2(A[22]), .Z(n296) );
  OR2D1BWP16P90LVT U231 ( .A1(B[18]), .A2(A[18]), .Z(n297) );
  OR2D1BWP16P90LVT U232 ( .A1(B[16]), .A2(A[16]), .Z(n298) );
  OR2D1BWP16P90LVT U233 ( .A1(B[14]), .A2(A[14]), .Z(n299) );
  OR2D1BWP16P90LVT U234 ( .A1(B[12]), .A2(A[12]), .Z(n300) );
  OR2D1BWP16P90LVT U235 ( .A1(B[10]), .A2(A[10]), .Z(n301) );
  OR2D1BWP16P90LVT U236 ( .A1(B[8]), .A2(A[8]), .Z(n302) );
  OR2D1BWP16P90LVT U237 ( .A1(B[4]), .A2(A[4]), .Z(n303) );
  OR2D1BWP16P90LVT U238 ( .A1(B[6]), .A2(A[6]), .Z(n304) );
  AN2D1BWP16P90LVT U239 ( .A1(n286), .A2(n150), .Z(SUM[0]) );
  CKND1BWP16P90LVT U240 ( .I(n131), .ZN(n175) );
  NR2D1BWP16P90LVT U241 ( .A1(B[5]), .A2(A[5]), .ZN(n131) );
  CKND1BWP16P90LVT U242 ( .I(n123), .ZN(n173) );
  NR2D1BWP16P90LVT U243 ( .A1(B[7]), .A2(A[7]), .ZN(n123) );
  CKND1BWP16P90LVT U244 ( .I(n139), .ZN(n177) );
  NR2D1BWP16P90LVT U245 ( .A1(B[3]), .A2(A[3]), .ZN(n139) );
  XOR2D1BWP16P90LVT U246 ( .A1(B[32]), .A2(A[31]), .Z(n1) );
  CKND1BWP16P90LVT U247 ( .I(n129), .ZN(n127) );
  CKND1BWP16P90LVT U248 ( .I(n115), .ZN(n171) );
  NR2D1BWP16P90LVT U249 ( .A1(B[9]), .A2(A[9]), .ZN(n115) );
  CKND1BWP16P90LVT U250 ( .I(n137), .ZN(n135) );
  CKND1BWP16P90LVT U251 ( .I(n107), .ZN(n169) );
  NR2D1BWP16P90LVT U252 ( .A1(B[11]), .A2(A[11]), .ZN(n107) );
  CKND1BWP16P90LVT U253 ( .I(n99), .ZN(n167) );
  NR2D1BWP16P90LVT U254 ( .A1(B[13]), .A2(A[13]), .ZN(n99) );
  CKND1BWP16P90LVT U255 ( .I(n121), .ZN(n119) );
  CKND1BWP16P90LVT U256 ( .I(n91), .ZN(n165) );
  NR2D1BWP16P90LVT U257 ( .A1(B[15]), .A2(A[15]), .ZN(n91) );
  CKND1BWP16P90LVT U258 ( .I(n113), .ZN(n111) );
  CKND1BWP16P90LVT U259 ( .I(n83), .ZN(n163) );
  NR2D1BWP16P90LVT U260 ( .A1(B[17]), .A2(A[17]), .ZN(n83) );
  CKND1BWP16P90LVT U261 ( .I(n75), .ZN(n161) );
  NR2D1BWP16P90LVT U262 ( .A1(B[19]), .A2(A[19]), .ZN(n75) );
  CKND1BWP16P90LVT U263 ( .I(n147), .ZN(n179) );
  NR2D1BWP16P90LVT U264 ( .A1(B[1]), .A2(A[1]), .ZN(n147) );
  XOR2D1BWP16P90LVT U265 ( .A1(n18), .A2(n101), .Z(SUM[13]) );
  XNR2D1BWP16P90LVT U266 ( .A1(n19), .A2(n106), .ZN(SUM[12]) );
  XOR2D1BWP16P90LVT U267 ( .A1(n20), .A2(n109), .Z(SUM[11]) );
  XNR2D1BWP16P90LVT U268 ( .A1(n17), .A2(n98), .ZN(SUM[14]) );
  XNR2D1BWP16P90LVT U269 ( .A1(n21), .A2(n114), .ZN(SUM[10]) );
  XOR2D1BWP16P90LVT U270 ( .A1(n16), .A2(n93), .Z(SUM[15]) );
  OAI21D1BWP16P90LVT U271 ( .A1(n117), .A2(n115), .B(n116), .ZN(n114) );
  XOR2D1BWP16P90LVT U272 ( .A1(n22), .A2(n117), .Z(SUM[9]) );
  AOI21D1BWP16P90LVT U273 ( .A1(n122), .A2(n302), .B(n119), .ZN(n117) );
  CKND1BWP16P90LVT U274 ( .I(n105), .ZN(n103) );
  CKND1BWP16P90LVT U275 ( .I(n67), .ZN(n159) );
  NR2D1BWP16P90LVT U276 ( .A1(B[21]), .A2(A[21]), .ZN(n67) );
  CKND1BWP16P90LVT U277 ( .I(n97), .ZN(n95) );
  XOR2D1BWP16P90LVT U278 ( .A1(n10), .A2(n69), .Z(SUM[21]) );
  XNR2D1BWP16P90LVT U279 ( .A1(n11), .A2(n74), .ZN(SUM[20]) );
  XOR2D1BWP16P90LVT U280 ( .A1(n12), .A2(n77), .Z(SUM[19]) );
  XNR2D1BWP16P90LVT U281 ( .A1(n13), .A2(n82), .ZN(SUM[18]) );
  XOR2D1BWP16P90LVT U282 ( .A1(n14), .A2(n85), .Z(SUM[17]) );
  CKND1BWP16P90LVT U283 ( .I(n89), .ZN(n87) );
  CKND1BWP16P90LVT U284 ( .I(n59), .ZN(n157) );
  NR2D1BWP16P90LVT U285 ( .A1(B[23]), .A2(A[23]), .ZN(n59) );
  CKND1BWP16P90LVT U286 ( .I(n145), .ZN(n143) );
  XNR2D1BWP16P90LVT U287 ( .A1(n15), .A2(n90), .ZN(SUM[16]) );
  CKND1BWP16P90LVT U288 ( .I(n51), .ZN(n155) );
  NR2D1BWP16P90LVT U289 ( .A1(B[25]), .A2(A[25]), .ZN(n51) );
  CKND1BWP16P90LVT U290 ( .I(n81), .ZN(n79) );
  CKND1BWP16P90LVT U291 ( .I(n65), .ZN(n63) );
  CKND1BWP16P90LVT U292 ( .I(n73), .ZN(n71) );
  CKND1BWP16P90LVT U293 ( .I(n35), .ZN(n151) );
  CKND1BWP16P90LVT U294 ( .I(n43), .ZN(n153) );
  NR2D1BWP16P90LVT U295 ( .A1(B[27]), .A2(A[27]), .ZN(n43) );
  CKND1BWP16P90LVT U296 ( .I(n57), .ZN(n55) );
  CKND1BWP16P90LVT U297 ( .I(n49), .ZN(n47) );
  XOR2D1BWP16P90LVT U298 ( .A1(n32), .A2(n1), .Z(SUM[32]) );
  CKND1BWP16P90LVT U299 ( .I(n41), .ZN(n39) );
  XOR2D1BWP16P90LVT U300 ( .A1(n30), .A2(n150), .Z(SUM[1]) );
  XOR2D1BWP16P90LVT U301 ( .A1(n141), .A2(n28), .Z(SUM[3]) );
  AOI21D1BWP16P90LVT U302 ( .A1(n294), .A2(n146), .B(n143), .ZN(n141) );
  XNR2D1BWP16P90LVT U303 ( .A1(n29), .A2(n146), .ZN(SUM[2]) );
  XNR2D1BWP16P90LVT U304 ( .A1(n138), .A2(n27), .ZN(SUM[4]) );
  XOR2D1BWP16P90LVT U305 ( .A1(n133), .A2(n26), .Z(SUM[5]) );
  AOI21D1BWP16P90LVT U306 ( .A1(n138), .A2(n303), .B(n135), .ZN(n133) );
  XNR2D1BWP16P90LVT U307 ( .A1(n130), .A2(n25), .ZN(SUM[6]) );
  XOR2D1BWP16P90LVT U308 ( .A1(n24), .A2(n125), .Z(SUM[7]) );
  AOI21D1BWP16P90LVT U309 ( .A1(n130), .A2(n304), .B(n127), .ZN(n125) );
  OAI21D1BWP16P90LVT U310 ( .A1(n125), .A2(n123), .B(n124), .ZN(n122) );
  XNR2D1BWP16P90LVT U311 ( .A1(n23), .A2(n122), .ZN(SUM[8]) );
  AOI21D1BWP16P90LVT U312 ( .A1(n301), .A2(n114), .B(n111), .ZN(n109) );
  OAI21D1BWP16P90LVT U313 ( .A1(n107), .A2(n109), .B(n108), .ZN(n106) );
  AOI21D1BWP16P90LVT U314 ( .A1(n300), .A2(n106), .B(n103), .ZN(n101) );
  OAI21D1BWP16P90LVT U315 ( .A1(n99), .A2(n101), .B(n100), .ZN(n98) );
  AOI21D1BWP16P90LVT U316 ( .A1(n299), .A2(n98), .B(n95), .ZN(n93) );
  OAI21D1BWP16P90LVT U317 ( .A1(n91), .A2(n93), .B(n92), .ZN(n90) );
  AOI21D1BWP16P90LVT U318 ( .A1(n298), .A2(n90), .B(n87), .ZN(n85) );
  OAI21D1BWP16P90LVT U319 ( .A1(n83), .A2(n85), .B(n84), .ZN(n82) );
  AOI21D1BWP16P90LVT U320 ( .A1(n297), .A2(n82), .B(n79), .ZN(n77) );
  OAI21D1BWP16P90LVT U321 ( .A1(n75), .A2(n77), .B(n76), .ZN(n74) );
  AOI21D1BWP16P90LVT U322 ( .A1(n295), .A2(n74), .B(n71), .ZN(n69) );
  OAI21D1BWP16P90LVT U323 ( .A1(n67), .A2(n69), .B(n68), .ZN(n66) );
  XNR2D1BWP16P90 U324 ( .A1(n9), .A2(n66), .ZN(SUM[22]) );
  AOI21D1BWP16P90LVT U325 ( .A1(n66), .A2(n296), .B(n63), .ZN(n61) );
  XOR2D1BWP16P90 U326 ( .A1(n8), .A2(n61), .Z(SUM[23]) );
  OAI21D1BWP16P90LVT U327 ( .A1(n59), .A2(n61), .B(n60), .ZN(n58) );
  XNR2D1BWP16P90 U328 ( .A1(n7), .A2(n58), .ZN(SUM[24]) );
  AOI21D1BWP16P90LVT U329 ( .A1(n293), .A2(n58), .B(n55), .ZN(n53) );
  XOR2D1BWP16P90 U330 ( .A1(n6), .A2(n53), .Z(SUM[25]) );
  OAI21D1BWP16P90LVT U331 ( .A1(n51), .A2(n53), .B(n52), .ZN(n50) );
  XNR2D1BWP16P90 U332 ( .A1(n5), .A2(n50), .ZN(SUM[26]) );
  AOI21D1BWP16P90LVT U333 ( .A1(n292), .A2(n50), .B(n47), .ZN(n45) );
  XOR2D1BWP16P90 U334 ( .A1(n4), .A2(n45), .Z(SUM[27]) );
  OAI21D1BWP16P90LVT U335 ( .A1(n43), .A2(n45), .B(n44), .ZN(n42) );
  XNR2D1BWP16P90 U336 ( .A1(n3), .A2(n42), .ZN(SUM[28]) );
  AOI21D1BWP16P90LVT U337 ( .A1(n291), .A2(n42), .B(n39), .ZN(n37) );
  XOR2D1BWP16P90 U338 ( .A1(n2), .A2(n37), .Z(SUM[29]) );
endmodule


module adder_behavior_reg ( s, co, a, b, ci, clk );
  output [31:0] s;
  input [31:0] a;
  input [31:0] b;
  input ci, clk;
  output co;
  wire   N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43, N44, N45, N46,
         N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57, N58, N59, N60,
         N61, N62, N63, N64, N65, N9, N8, N7, N6, N5, N4, N32, N31, N30, N3,
         N29, N28, N27, N26, N25, N24, N23, N22, N21, N20, N2, N19, N18, N17,
         N16, N15, N14, N13, N12, N11, N10, N1, N0, n110;

  DFQD2BWP16P90LVT co_reg ( .D(N65), .CP(clk), .Q(co) );
  DFQD2BWP16P90LVT s_reg_31_ ( .D(N64), .CP(clk), .Q(s[31]) );
  DFQD2BWP16P90LVT s_reg_30_ ( .D(N63), .CP(clk), .Q(s[30]) );
  DFQD2BWP16P90LVT s_reg_29_ ( .D(N62), .CP(clk), .Q(s[29]) );
  DFQD2BWP16P90LVT s_reg_28_ ( .D(N61), .CP(clk), .Q(s[28]) );
  DFQD2BWP16P90LVT s_reg_27_ ( .D(N60), .CP(clk), .Q(s[27]) );
  DFQD2BWP16P90LVT s_reg_26_ ( .D(N59), .CP(clk), .Q(s[26]) );
  DFQD2BWP16P90LVT s_reg_25_ ( .D(N58), .CP(clk), .Q(s[25]) );
  DFQD2BWP16P90LVT s_reg_24_ ( .D(N57), .CP(clk), .Q(s[24]) );
  DFQD2BWP16P90LVT s_reg_23_ ( .D(N56), .CP(clk), .Q(s[23]) );
  DFQD2BWP16P90LVT s_reg_22_ ( .D(N55), .CP(clk), .Q(s[22]) );
  DFQD2BWP16P90LVT s_reg_21_ ( .D(N54), .CP(clk), .Q(s[21]) );
  DFQD2BWP16P90LVT s_reg_20_ ( .D(N53), .CP(clk), .Q(s[20]) );
  DFQD2BWP16P90LVT s_reg_19_ ( .D(N52), .CP(clk), .Q(s[19]) );
  DFQD2BWP16P90LVT s_reg_18_ ( .D(N51), .CP(clk), .Q(s[18]) );
  DFQD2BWP16P90LVT s_reg_17_ ( .D(N50), .CP(clk), .Q(s[17]) );
  DFQD2BWP16P90LVT s_reg_16_ ( .D(N49), .CP(clk), .Q(s[16]) );
  DFQD2BWP16P90LVT s_reg_15_ ( .D(N48), .CP(clk), .Q(s[15]) );
  DFQD2BWP16P90LVT s_reg_14_ ( .D(N47), .CP(clk), .Q(s[14]) );
  DFQD2BWP16P90LVT s_reg_13_ ( .D(N46), .CP(clk), .Q(s[13]) );
  DFQD2BWP16P90LVT s_reg_12_ ( .D(N45), .CP(clk), .Q(s[12]) );
  DFQD2BWP16P90LVT s_reg_11_ ( .D(N44), .CP(clk), .Q(s[11]) );
  DFQD2BWP16P90LVT s_reg_10_ ( .D(N43), .CP(clk), .Q(s[10]) );
  DFQD2BWP16P90LVT s_reg_9_ ( .D(N42), .CP(clk), .Q(s[9]) );
  DFQD2BWP16P90LVT s_reg_8_ ( .D(N41), .CP(clk), .Q(s[8]) );
  DFQD2BWP16P90LVT s_reg_7_ ( .D(N40), .CP(clk), .Q(s[7]) );
  DFQD2BWP16P90LVT s_reg_6_ ( .D(N39), .CP(clk), .Q(s[6]) );
  DFQD2BWP16P90LVT s_reg_5_ ( .D(N38), .CP(clk), .Q(s[5]) );
  DFQD2BWP16P90LVT s_reg_4_ ( .D(N37), .CP(clk), .Q(s[4]) );
  DFQD2BWP16P90LVT s_reg_3_ ( .D(N36), .CP(clk), .Q(s[3]) );
  DFQD2BWP16P90LVT s_reg_2_ ( .D(N35), .CP(clk), .Q(s[2]) );
  DFQD2BWP16P90LVT s_reg_1_ ( .D(N34), .CP(clk), .Q(s[1]) );
  DFQD2BWP16P90LVT s_reg_0_ ( .D(N33), .CP(clk), .Q(s[0]) );
  adder_behavior_reg_DW01_add_4 add_1_root_add_0_root_add_10_2 ( .SUM({N32, 
        N31, N30, N29, N28, N27, N26, N25, N24, N23, N22, N21, N20, N19, N18, 
        N17, N16, N15, N14, N13, N12, N11, N10, N9, N8, N7, N6, N5, N4, N3, N2, 
        N1, N0}), .\A[0] (ci), .\B[31] (b[31]), .\B[30] (b[30]), .\B[29] (
        b[29]), .\B[28] (b[28]), .\B[27] (b[27]), .\B[26] (b[26]), .\B[25] (
        b[25]), .\B[24] (b[24]), .\B[23] (b[23]), .\B[22] (b[22]), .\B[21] (
        b[21]), .\B[20] (b[20]), .\B[19] (b[19]), .\B[18] (b[18]), .\B[17] (
        b[17]), .\B[16] (b[16]), .\B[15] (b[15]), .\B[14] (b[14]), .\B[13] (
        b[13]), .\B[12] (b[12]), .\B[11] (b[11]), .\B[10] (b[10]), .\B[9] (
        b[9]), .\B[8] (b[8]), .\B[7] (b[7]), .\B[6] (b[6]), .\B[5] (b[5]), 
        .\B[4] (b[4]), .\B[3] (b[3]), .\B[2] (b[2]), .\B[1] (b[1]), .\B[0] (
        b[0]) );
  adder_behavior_reg_DW01_add_5 add_0_root_add_0_root_add_10_2 ( .B({N32, N31, 
        N30, N29, N28, N27, N26, N25, N24, N23, N22, N21, N20, N19, N18, N17, 
        N16, N15, N14, N13, N12, N11, N10, N9, N8, N7, N6, N5, N4, N3, N2, N1, 
        N0}), .SUM({N65, N64, N63, N62, N61, N60, N59, N58, N57, N56, N55, N54, 
        N53, N52, N51, N50, N49, N48, N47, N46, N45, N44, N43, N42, N41, N40, 
        N39, N38, N37, N36, N35, N34, N33}), .\A[31] (a[31]), .\A[30] (a[30]), 
        .\A[29] (a[29]), .\A[28] (a[28]), .\A[27] (a[27]), .\A[26] (a[26]), 
        .\A[25] (a[25]), .\A[24] (a[24]), .\A[23] (a[23]), .\A[22] (a[22]), 
        .\A[21] (a[21]), .\A[20] (a[20]), .\A[19] (a[19]), .\A[18] (a[18]), 
        .\A[17] (a[17]), .\A[16] (a[16]), .\A[15] (a[15]), .\A[14] (a[14]), 
        .\A[13] (a[13]), .\A[12] (a[12]), .\A[11] (a[11]), .\A[10] (a[10]), 
        .\A[9] (a[9]), .\A[8] (a[8]), .\A[7] (a[7]), .\A[6] (a[6]), .\A[5] (
        a[5]), .\A[4] (a[4]), .\A[3] (a[3]), .\A[2] (a[2]), .\A[1] (a[1]), 
        .\A[0] (a[0]) );
  TIELBWP20P90LVT U3 ( .ZN(n110) );
endmodule

