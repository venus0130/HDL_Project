/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12
// Date      : Thu Oct  9 17:05:37 2025
/////////////////////////////////////////////////////////////


module adder_behavior_DW01_add_4 ( SUM, \A[0] , \B[31] , \B[30] , \B[29] , 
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
  wire   n1, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n35,
         n36, n37, n40, n43, n46, n48, n49, A_0_, n123, n124, n125, n126, n127
;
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

  HA1D2BWP16P90LVT U2 ( .A(n48), .B(n7), .CO(n6), .S(SUM[31]) );
  CKND1BWP16P90LVT U85 ( .I(n6), .ZN(SUM[32]) );
  AN2D1BWP16P90LVT U86 ( .A1(n35), .A2(n37), .Z(n123) );
  AN2D1BWP16P90LVT U87 ( .A1(n40), .A2(n46), .Z(n124) );
  ND2D1BWP16P90LVT U88 ( .A1(n125), .A2(n126), .ZN(n127) );
  INVD1BWP16P90LVT U89 ( .I(A_0_), .ZN(n49) );
  XNR2D1BWP16P90 U90 ( .A1(n11), .A2(B[27]), .ZN(SUM[27]) );
  XNR2D1BWP16P90 U91 ( .A1(n10), .A2(B[28]), .ZN(SUM[28]) );
  OR2D1BWP16P90 U92 ( .A1(n9), .A2(B[29]), .Z(n8) );
  XNR2D1BWP16P90 U93 ( .A1(n13), .A2(B[25]), .ZN(SUM[25]) );
  XNR2D1BWP16P90 U94 ( .A1(n12), .A2(B[26]), .ZN(SUM[26]) );
  XNR2D1BWP16P90 U95 ( .A1(n15), .A2(B[23]), .ZN(SUM[23]) );
  XNR2D1BWP16P90 U96 ( .A1(n14), .A2(B[24]), .ZN(SUM[24]) );
  XNR2D1BWP16P90 U97 ( .A1(n17), .A2(B[21]), .ZN(SUM[21]) );
  XNR2D1BWP16P90 U98 ( .A1(n16), .A2(B[22]), .ZN(SUM[22]) );
  XNR2D1BWP16P90 U99 ( .A1(n19), .A2(B[19]), .ZN(SUM[19]) );
  XNR2D1BWP16P90 U100 ( .A1(n18), .A2(B[20]), .ZN(SUM[20]) );
  XNR2D1BWP16P90 U101 ( .A1(n21), .A2(B[17]), .ZN(SUM[17]) );
  XNR2D1BWP16P90 U102 ( .A1(n20), .A2(B[18]), .ZN(SUM[18]) );
  XNR2D1BWP16P90 U103 ( .A1(n23), .A2(B[15]), .ZN(SUM[15]) );
  XNR2D1BWP16P90 U104 ( .A1(n22), .A2(B[16]), .ZN(SUM[16]) );
  XNR2D1BWP16P90 U105 ( .A1(n24), .A2(B[14]), .ZN(SUM[14]) );
  XNR2D1BWP16P90 U106 ( .A1(n25), .A2(B[13]), .ZN(SUM[13]) );
  XNR2D1BWP16P90 U107 ( .A1(n26), .A2(B[12]), .ZN(SUM[12]) );
  XNR2D1BWP16P90 U108 ( .A1(n27), .A2(B[11]), .ZN(SUM[11]) );
  XNR2D1BWP16P90 U109 ( .A1(n29), .A2(B[9]), .ZN(SUM[9]) );
  XNR2D1BWP16P90 U110 ( .A1(n31), .A2(B[7]), .ZN(SUM[7]) );
  XNR2D1BWP16P90 U111 ( .A1(n28), .A2(B[10]), .ZN(SUM[10]) );
  XNR2D1BWP16P90 U112 ( .A1(n30), .A2(B[8]), .ZN(SUM[8]) );
  XNR2D1BWP16P90 U113 ( .A1(n32), .A2(B[6]), .ZN(SUM[6]) );
  NR2D1BWP16P90LVT U114 ( .A1(n49), .A2(B[0]), .ZN(n125) );
  AN2D1BWP16P90LVT U115 ( .A1(n123), .A2(n40), .Z(n126) );
  XNR2D1BWP16P90LVT U116 ( .A1(n8), .A2(B[30]), .ZN(SUM[30]) );
  OR2D1BWP16P90LVT U117 ( .A1(n29), .A2(B[9]), .Z(n28) );
  OR2D1BWP16P90LVT U118 ( .A1(n21), .A2(B[17]), .Z(n20) );
  OR2D1BWP16P90LVT U119 ( .A1(n20), .A2(B[18]), .Z(n19) );
  OR2D1BWP16P90LVT U120 ( .A1(n19), .A2(B[19]), .Z(n18) );
  OR2D1BWP16P90LVT U121 ( .A1(n18), .A2(B[20]), .Z(n17) );
  OR2D1BWP16P90LVT U122 ( .A1(n17), .A2(B[21]), .Z(n16) );
  OR2D1BWP16P90LVT U123 ( .A1(n16), .A2(B[22]), .Z(n15) );
  OR2D1BWP16P90LVT U124 ( .A1(n15), .A2(B[23]), .Z(n14) );
  OR2D1BWP16P90LVT U125 ( .A1(n14), .A2(B[24]), .Z(n13) );
  OR2D1BWP16P90LVT U126 ( .A1(n13), .A2(B[25]), .Z(n12) );
  OR2D1BWP16P90LVT U127 ( .A1(n12), .A2(B[26]), .Z(n11) );
  OR2D1BWP16P90LVT U128 ( .A1(n22), .A2(B[16]), .Z(n21) );
  OR2D1BWP16P90LVT U129 ( .A1(n32), .A2(B[6]), .Z(n31) );
  OR2D1BWP16P90LVT U130 ( .A1(n28), .A2(B[10]), .Z(n27) );
  OR2D1BWP16P90LVT U131 ( .A1(n25), .A2(B[13]), .Z(n24) );
  OR2D1BWP16P90LVT U132 ( .A1(n24), .A2(B[14]), .Z(n23) );
  OR2D1BWP16P90LVT U133 ( .A1(n26), .A2(B[12]), .Z(n25) );
  OR2D1BWP16P90LVT U134 ( .A1(n27), .A2(B[11]), .Z(n26) );
  OR2D1BWP16P90LVT U135 ( .A1(n31), .A2(B[7]), .Z(n30) );
  NR2D1BWP16P90LVT U136 ( .A1(n49), .A2(B[0]), .ZN(n46) );
  OR2D1BWP16P90LVT U137 ( .A1(n23), .A2(B[15]), .Z(n22) );
  OR2D1BWP16P90LVT U138 ( .A1(n30), .A2(B[8]), .Z(n29) );
  XNR2D1BWP16P90LVT U139 ( .A1(n9), .A2(B[29]), .ZN(SUM[29]) );
  OR2D1BWP16P90LVT U140 ( .A1(n10), .A2(B[28]), .Z(n9) );
  OR2D1BWP16P90LVT U141 ( .A1(n11), .A2(B[27]), .Z(n10) );
  OR2D1BWP16P90LVT U142 ( .A1(n8), .A2(B[30]), .Z(n7) );
  CKND1BWP16P90LVT U143 ( .I(B[31]), .ZN(n48) );
  CKND1BWP16P90LVT U144 ( .I(B[4]), .ZN(n35) );
  CKND1BWP16P90LVT U145 ( .I(B[3]), .ZN(n37) );
  NR2D1BWP16P90LVT U146 ( .A1(B[2]), .A2(B[1]), .ZN(n40) );
  OR2D1BWP16P90LVT U147 ( .A1(n127), .A2(B[5]), .Z(n32) );
  XNR2D1BWP16P90LVT U148 ( .A1(n127), .A2(B[5]), .ZN(SUM[5]) );
  CKND1BWP16P90LVT U149 ( .I(n46), .ZN(n1) );
  XOR2D1BWP16P90LVT U150 ( .A1(n46), .A2(B[1]), .Z(SUM[1]) );
  XNR2D1BWP16P90LVT U151 ( .A1(n49), .A2(B[0]), .ZN(SUM[0]) );
  XOR2D1BWP16P90LVT U152 ( .A1(n43), .A2(B[2]), .Z(SUM[2]) );
  NR2D1BWP16P90 U153 ( .A1(n1), .A2(B[1]), .ZN(n43) );
  XOR2D1BWP16P90LVT U154 ( .A1(n124), .A2(B[3]), .Z(SUM[3]) );
  XNR2D1BWP16P90LVT U155 ( .A1(n36), .A2(B[4]), .ZN(SUM[4]) );
  ND2D1BWP16P90 U156 ( .A1(n124), .A2(n37), .ZN(n36) );
endmodule


module adder_behavior_DW01_add_5 ( B, SUM, \A[31] , \A[30] , \A[29] , \A[28] , 
        \A[27] , \A[26] , \A[25] , \A[24] , \A[23] , \A[22] , \A[21] , \A[20] , 
        \A[19] , \A[18] , \A[17] , \A[16] , \A[15] , \A[14] , \A[13] , \A[12] , 
        \A[11] , \A[10] , \A[9] , \A[8] , \A[7] , \A[6] , \A[5] , \A[4] , 
        \A[3] , \A[2] , \A[1] , \A[0]  );
  input [32:0] B;
  output [32:0] SUM;
  input \A[31] , \A[30] , \A[29] , \A[28] , \A[27] , \A[26] , \A[25] , \A[24] ,
         \A[23] , \A[22] , \A[21] , \A[20] , \A[19] , \A[18] , \A[17] ,
         \A[16] , \A[15] , \A[14] , \A[13] , \A[12] , \A[11] , \A[10] , \A[9] ,
         \A[8] , \A[7] , \A[6] , \A[5] , \A[4] , \A[3] , \A[2] , \A[1] ,
         \A[0] ;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n33, n35, n37, n38, n41, n43, n44, n45, n46, n47, n49, n51, n52,
         n53, n54, n55, n57, n59, n60, n61, n62, n63, n65, n67, n68, n69, n70,
         n71, n73, n75, n76, n77, n78, n79, n81, n83, n84, n85, n86, n87, n89,
         n91, n92, n93, n94, n95, n97, n99, n100, n101, n102, n103, n105, n107,
         n108, n109, n110, n111, n113, n115, n116, n117, n118, n119, n121,
         n123, n124, n125, n126, n127, n129, n131, n132, n133, n134, n135,
         n137, n139, n140, n141, n142, n143, n145, n147, n148, n149, n150,
         n151, n153, n155, n156, n158, n163, n165, n167, n169, n171, n173,
         n175, n177, n179, n181, n183, n185, n187, n189, n297, n298, n299,
         n300, n301, n302, n303, n304, n305, n306, n307, n308, n309, n310,
         n311, n312, n313, n314, n315;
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

  ND2D1BWP16P90LVT U8 ( .A1(n308), .A2(n37), .ZN(n2) );
  ND2D1BWP16P90LVT U11 ( .A1(B[31]), .A2(A[31]), .ZN(n37) );
  ND2D1BWP16P90LVT U18 ( .A1(n301), .A2(n43), .ZN(n3) );
  ND2D1BWP16P90LVT U21 ( .A1(B[29]), .A2(A[29]), .ZN(n43) );
  ND2D1BWP16P90LVT U24 ( .A1(n163), .A2(n46), .ZN(n4) );
  ND2D1BWP16P90LVT U27 ( .A1(B[28]), .A2(A[28]), .ZN(n46) );
  ND2D1BWP16P90LVT U32 ( .A1(n299), .A2(n51), .ZN(n5) );
  ND2D1BWP16P90LVT U35 ( .A1(B[27]), .A2(A[27]), .ZN(n51) );
  ND2D1BWP16P90LVT U38 ( .A1(n165), .A2(n54), .ZN(n6) );
  ND2D1BWP16P90LVT U41 ( .A1(B[26]), .A2(A[26]), .ZN(n54) );
  ND2D1BWP16P90LVT U46 ( .A1(n302), .A2(n59), .ZN(n7) );
  ND2D1BWP16P90LVT U49 ( .A1(B[25]), .A2(A[25]), .ZN(n59) );
  ND2D1BWP16P90LVT U52 ( .A1(n167), .A2(n62), .ZN(n8) );
  ND2D1BWP16P90LVT U55 ( .A1(B[24]), .A2(A[24]), .ZN(n62) );
  ND2D1BWP16P90LVT U60 ( .A1(n305), .A2(n67), .ZN(n9) );
  ND2D1BWP16P90LVT U63 ( .A1(B[23]), .A2(A[23]), .ZN(n67) );
  ND2D1BWP16P90LVT U66 ( .A1(n169), .A2(n70), .ZN(n10) );
  ND2D1BWP16P90LVT U69 ( .A1(B[22]), .A2(A[22]), .ZN(n70) );
  ND2D1BWP16P90LVT U74 ( .A1(n306), .A2(n75), .ZN(n11) );
  ND2D1BWP16P90LVT U77 ( .A1(B[21]), .A2(A[21]), .ZN(n75) );
  ND2D1BWP16P90LVT U80 ( .A1(n171), .A2(n78), .ZN(n12) );
  ND2D1BWP16P90LVT U83 ( .A1(B[20]), .A2(A[20]), .ZN(n78) );
  ND2D1BWP16P90LVT U88 ( .A1(n307), .A2(n83), .ZN(n13) );
  ND2D1BWP16P90LVT U91 ( .A1(B[19]), .A2(A[19]), .ZN(n83) );
  ND2D1BWP16P90LVT U94 ( .A1(n173), .A2(n86), .ZN(n14) );
  ND2D1BWP16P90LVT U97 ( .A1(B[18]), .A2(A[18]), .ZN(n86) );
  ND2D1BWP16P90LVT U102 ( .A1(n309), .A2(n91), .ZN(n15) );
  ND2D1BWP16P90LVT U105 ( .A1(B[17]), .A2(A[17]), .ZN(n91) );
  ND2D1BWP16P90LVT U108 ( .A1(n175), .A2(n94), .ZN(n16) );
  ND2D1BWP16P90LVT U111 ( .A1(B[16]), .A2(A[16]), .ZN(n94) );
  ND2D1BWP16P90LVT U116 ( .A1(n310), .A2(n99), .ZN(n17) );
  ND2D1BWP16P90LVT U119 ( .A1(B[15]), .A2(A[15]), .ZN(n99) );
  ND2D1BWP16P90LVT U122 ( .A1(n177), .A2(n102), .ZN(n18) );
  ND2D1BWP16P90LVT U125 ( .A1(B[14]), .A2(A[14]), .ZN(n102) );
  ND2D1BWP16P90LVT U130 ( .A1(n311), .A2(n107), .ZN(n19) );
  ND2D1BWP16P90LVT U133 ( .A1(B[13]), .A2(A[13]), .ZN(n107) );
  ND2D1BWP16P90LVT U136 ( .A1(n179), .A2(n110), .ZN(n20) );
  ND2D1BWP16P90LVT U139 ( .A1(B[12]), .A2(A[12]), .ZN(n110) );
  ND2D1BWP16P90LVT U144 ( .A1(n313), .A2(n115), .ZN(n21) );
  ND2D1BWP16P90LVT U147 ( .A1(B[11]), .A2(A[11]), .ZN(n115) );
  ND2D1BWP16P90LVT U150 ( .A1(n181), .A2(n118), .ZN(n22) );
  ND2D1BWP16P90LVT U153 ( .A1(B[10]), .A2(A[10]), .ZN(n118) );
  ND2D1BWP16P90LVT U158 ( .A1(n314), .A2(n123), .ZN(n23) );
  ND2D1BWP16P90LVT U161 ( .A1(B[9]), .A2(A[9]), .ZN(n123) );
  ND2D1BWP16P90LVT U164 ( .A1(n183), .A2(n126), .ZN(n24) );
  ND2D1BWP16P90LVT U167 ( .A1(B[8]), .A2(A[8]), .ZN(n126) );
  ND2D1BWP16P90LVT U172 ( .A1(n312), .A2(n131), .ZN(n25) );
  ND2D1BWP16P90LVT U175 ( .A1(B[7]), .A2(A[7]), .ZN(n131) );
  OAI21D1BWP16P90LVT U177 ( .A1(n135), .A2(n133), .B(n134), .ZN(n132) );
  ND2D1BWP16P90LVT U178 ( .A1(n185), .A2(n134), .ZN(n26) );
  ND2D1BWP16P90LVT U181 ( .A1(B[6]), .A2(A[6]), .ZN(n134) );
  ND2D1BWP16P90LVT U186 ( .A1(n315), .A2(n139), .ZN(n27) );
  ND2D1BWP16P90LVT U189 ( .A1(B[5]), .A2(A[5]), .ZN(n139) );
  OAI21D1BWP16P90LVT U191 ( .A1(n143), .A2(n141), .B(n142), .ZN(n140) );
  ND2D1BWP16P90LVT U192 ( .A1(n187), .A2(n142), .ZN(n28) );
  ND2D1BWP16P90LVT U195 ( .A1(B[4]), .A2(A[4]), .ZN(n142) );
  ND2D1BWP16P90LVT U200 ( .A1(n304), .A2(n147), .ZN(n29) );
  ND2D1BWP16P90LVT U203 ( .A1(B[3]), .A2(A[3]), .ZN(n147) );
  OAI21D1BWP16P90LVT U205 ( .A1(n149), .A2(n151), .B(n150), .ZN(n148) );
  ND2D1BWP16P90LVT U206 ( .A1(n189), .A2(n150), .ZN(n30) );
  ND2D1BWP16P90LVT U209 ( .A1(B[2]), .A2(A[2]), .ZN(n150) );
  ND2D1BWP16P90LVT U214 ( .A1(n303), .A2(n155), .ZN(n31) );
  ND2D1BWP16P90LVT U217 ( .A1(B[1]), .A2(A[1]), .ZN(n155) );
  ND2D1BWP16P90LVT U223 ( .A1(B[0]), .A2(A[0]), .ZN(n158) );
  AO21D1BWP16P90LVT U227 ( .A1(n44), .A2(n301), .B(n41), .Z(n297) );
  OR2D1BWP16P90LVT U228 ( .A1(B[0]), .A2(A[0]), .Z(n298) );
  FA1D1BWP16P90LVT U229 ( .A(A[30]), .B(B[30]), .CI(n297), .CO(n38), .S(
        SUM[30]) );
  OR2D1BWP16P90LVT U230 ( .A1(B[27]), .A2(A[27]), .Z(n299) );
  XOR2D1BWP16P90LVT U231 ( .A1(n33), .A2(n300), .Z(SUM[32]) );
  XNR2D1BWP16P90LVT U232 ( .A1(B[32]), .A2(A[31]), .ZN(n300) );
  OR2D1BWP16P90LVT U233 ( .A1(B[29]), .A2(A[29]), .Z(n301) );
  OR2D1BWP16P90LVT U234 ( .A1(B[25]), .A2(A[25]), .Z(n302) );
  OR2D1BWP16P90LVT U235 ( .A1(B[1]), .A2(A[1]), .Z(n303) );
  OR2D1BWP16P90LVT U236 ( .A1(B[3]), .A2(A[3]), .Z(n304) );
  OR2D1BWP16P90LVT U237 ( .A1(B[23]), .A2(A[23]), .Z(n305) );
  OR2D1BWP16P90LVT U238 ( .A1(B[21]), .A2(A[21]), .Z(n306) );
  OR2D1BWP16P90LVT U239 ( .A1(B[19]), .A2(A[19]), .Z(n307) );
  OR2D1BWP16P90LVT U240 ( .A1(B[31]), .A2(A[31]), .Z(n308) );
  OR2D1BWP16P90LVT U241 ( .A1(B[17]), .A2(A[17]), .Z(n309) );
  OR2D1BWP16P90LVT U242 ( .A1(B[15]), .A2(A[15]), .Z(n310) );
  OR2D1BWP16P90LVT U243 ( .A1(B[13]), .A2(A[13]), .Z(n311) );
  OR2D1BWP16P90LVT U244 ( .A1(B[7]), .A2(A[7]), .Z(n312) );
  OR2D1BWP16P90LVT U245 ( .A1(B[11]), .A2(A[11]), .Z(n313) );
  OR2D1BWP16P90LVT U246 ( .A1(B[9]), .A2(A[9]), .Z(n314) );
  OR2D1BWP16P90LVT U247 ( .A1(B[5]), .A2(A[5]), .Z(n315) );
  AN2D1BWP16P90LVT U248 ( .A1(n298), .A2(n158), .Z(SUM[0]) );
  CKND1BWP16P90LVT U249 ( .I(n117), .ZN(n181) );
  NR2D1BWP16P90LVT U250 ( .A1(B[10]), .A2(A[10]), .ZN(n117) );
  CKND1BWP16P90LVT U251 ( .I(n125), .ZN(n183) );
  NR2D1BWP16P90LVT U252 ( .A1(B[8]), .A2(A[8]), .ZN(n125) );
  CKND1BWP16P90LVT U253 ( .I(n139), .ZN(n137) );
  CKND1BWP16P90LVT U254 ( .I(n133), .ZN(n185) );
  NR2D1BWP16P90LVT U255 ( .A1(B[6]), .A2(A[6]), .ZN(n133) );
  CKND1BWP16P90LVT U256 ( .I(n109), .ZN(n179) );
  NR2D1BWP16P90LVT U257 ( .A1(B[12]), .A2(A[12]), .ZN(n109) );
  CKND1BWP16P90LVT U258 ( .I(n123), .ZN(n121) );
  CKND1BWP16P90LVT U259 ( .I(n115), .ZN(n113) );
  CKND1BWP16P90LVT U260 ( .I(n131), .ZN(n129) );
  CKND1BWP16P90LVT U261 ( .I(n101), .ZN(n177) );
  NR2D1BWP16P90LVT U262 ( .A1(B[14]), .A2(A[14]), .ZN(n101) );
  CKND1BWP16P90LVT U263 ( .I(n93), .ZN(n175) );
  NR2D1BWP16P90LVT U264 ( .A1(B[16]), .A2(A[16]), .ZN(n93) );
  CKND1BWP16P90LVT U265 ( .I(n107), .ZN(n105) );
  CKND1BWP16P90LVT U266 ( .I(n85), .ZN(n173) );
  NR2D1BWP16P90LVT U267 ( .A1(B[18]), .A2(A[18]), .ZN(n85) );
  CKND1BWP16P90LVT U268 ( .I(n77), .ZN(n171) );
  NR2D1BWP16P90LVT U269 ( .A1(B[20]), .A2(A[20]), .ZN(n77) );
  CKND1BWP16P90LVT U270 ( .I(n99), .ZN(n97) );
  CKND1BWP16P90LVT U271 ( .I(n141), .ZN(n187) );
  NR2D1BWP16P90LVT U272 ( .A1(B[4]), .A2(A[4]), .ZN(n141) );
  CKND1BWP16P90LVT U273 ( .I(n147), .ZN(n145) );
  CKND1BWP16P90LVT U274 ( .I(n158), .ZN(n156) );
  CKND1BWP16P90LVT U275 ( .I(n155), .ZN(n153) );
  CKND1BWP16P90LVT U276 ( .I(n149), .ZN(n189) );
  NR2D1BWP16P90LVT U277 ( .A1(B[2]), .A2(A[2]), .ZN(n149) );
  XOR2D1BWP16P90LVT U278 ( .A1(n16), .A2(n95), .Z(SUM[16]) );
  XNR2D1BWP16P90LVT U279 ( .A1(n17), .A2(n100), .ZN(SUM[15]) );
  OAI21D1BWP16P90LVT U280 ( .A1(n103), .A2(n101), .B(n102), .ZN(n100) );
  XOR2D1BWP16P90LVT U281 ( .A1(n18), .A2(n103), .Z(SUM[14]) );
  XNR2D1BWP16P90LVT U282 ( .A1(n19), .A2(n108), .ZN(SUM[13]) );
  OAI21D1BWP16P90LVT U283 ( .A1(n111), .A2(n109), .B(n110), .ZN(n108) );
  XOR2D1BWP16P90LVT U284 ( .A1(n20), .A2(n111), .Z(SUM[12]) );
  XNR2D1BWP16P90LVT U285 ( .A1(n21), .A2(n116), .ZN(SUM[11]) );
  OAI21D1BWP16P90LVT U286 ( .A1(n119), .A2(n117), .B(n118), .ZN(n116) );
  XOR2D1BWP16P90LVT U287 ( .A1(n119), .A2(n22), .Z(SUM[10]) );
  AOI21D1BWP16P90LVT U288 ( .A1(n124), .A2(n314), .B(n121), .ZN(n119) );
  XNR2D1BWP16P90LVT U289 ( .A1(n124), .A2(n23), .ZN(SUM[9]) );
  OAI21D1BWP16P90LVT U290 ( .A1(n127), .A2(n125), .B(n126), .ZN(n124) );
  XOR2D1BWP16P90LVT U291 ( .A1(n127), .A2(n24), .Z(SUM[8]) );
  AOI21D1BWP16P90LVT U292 ( .A1(n132), .A2(n312), .B(n129), .ZN(n127) );
  XNR2D1BWP16P90LVT U293 ( .A1(n13), .A2(n84), .ZN(SUM[19]) );
  XOR2D1BWP16P90LVT U294 ( .A1(n14), .A2(n87), .Z(SUM[18]) );
  XOR2D1BWP16P90LVT U295 ( .A1(n12), .A2(n79), .Z(SUM[20]) );
  XNR2D1BWP16P90LVT U296 ( .A1(n15), .A2(n92), .ZN(SUM[17]) );
  CKND1BWP16P90LVT U297 ( .I(n69), .ZN(n169) );
  NR2D1BWP16P90LVT U298 ( .A1(B[22]), .A2(A[22]), .ZN(n69) );
  CKND1BWP16P90LVT U299 ( .I(n91), .ZN(n89) );
  CKND1BWP16P90LVT U300 ( .I(n83), .ZN(n81) );
  CKND1BWP16P90LVT U301 ( .I(n61), .ZN(n167) );
  NR2D1BWP16P90LVT U302 ( .A1(B[24]), .A2(A[24]), .ZN(n61) );
  CKND1BWP16P90LVT U303 ( .I(n75), .ZN(n73) );
  CKND1BWP16P90LVT U304 ( .I(n37), .ZN(n35) );
  CKND1BWP16P90LVT U305 ( .I(n53), .ZN(n165) );
  NR2D1BWP16P90LVT U306 ( .A1(B[26]), .A2(A[26]), .ZN(n53) );
  CKND1BWP16P90LVT U307 ( .I(n67), .ZN(n65) );
  CKND1BWP16P90LVT U308 ( .I(n45), .ZN(n163) );
  NR2D1BWP16P90LVT U309 ( .A1(B[28]), .A2(A[28]), .ZN(n45) );
  OAI21D1BWP16P90LVT U310 ( .A1(n45), .A2(n47), .B(n46), .ZN(n44) );
  CKND1BWP16P90LVT U311 ( .I(n43), .ZN(n41) );
  CKND1BWP16P90LVT U312 ( .I(n59), .ZN(n57) );
  AOI21D1BWP16P90LVT U313 ( .A1(n38), .A2(n308), .B(n35), .ZN(n33) );
  XNR2D1BWP16P90LVT U314 ( .A1(n38), .A2(n2), .ZN(SUM[31]) );
  CKND1BWP16P90LVT U315 ( .I(n51), .ZN(n49) );
  AOI21D1BWP16P90LVT U316 ( .A1(n303), .A2(n156), .B(n153), .ZN(n151) );
  XNR2D1BWP16P90LVT U317 ( .A1(n31), .A2(n156), .ZN(SUM[1]) );
  XOR2D1BWP16P90LVT U318 ( .A1(n30), .A2(n151), .Z(SUM[2]) );
  XNR2D1BWP16P90LVT U319 ( .A1(n29), .A2(n148), .ZN(SUM[3]) );
  XOR2D1BWP16P90LVT U320 ( .A1(n28), .A2(n143), .Z(SUM[4]) );
  AOI21D1BWP16P90LVT U321 ( .A1(n148), .A2(n304), .B(n145), .ZN(n143) );
  XNR2D1BWP16P90LVT U322 ( .A1(n140), .A2(n27), .ZN(SUM[5]) );
  XOR2D1BWP16P90LVT U323 ( .A1(n135), .A2(n26), .Z(SUM[6]) );
  AOI21D1BWP16P90LVT U324 ( .A1(n140), .A2(n315), .B(n137), .ZN(n135) );
  XNR2D1BWP16P90LVT U325 ( .A1(n132), .A2(n25), .ZN(SUM[7]) );
  AOI21D1BWP16P90LVT U326 ( .A1(n116), .A2(n313), .B(n113), .ZN(n111) );
  AOI21D1BWP16P90LVT U327 ( .A1(n108), .A2(n311), .B(n105), .ZN(n103) );
  AOI21D1BWP16P90LVT U328 ( .A1(n310), .A2(n100), .B(n97), .ZN(n95) );
  OAI21D1BWP16P90LVT U329 ( .A1(n93), .A2(n95), .B(n94), .ZN(n92) );
  AOI21D1BWP16P90LVT U330 ( .A1(n309), .A2(n92), .B(n89), .ZN(n87) );
  OAI21D1BWP16P90LVT U331 ( .A1(n85), .A2(n87), .B(n86), .ZN(n84) );
  AOI21D1BWP16P90LVT U332 ( .A1(n307), .A2(n84), .B(n81), .ZN(n79) );
  OAI21D1BWP16P90LVT U333 ( .A1(n77), .A2(n79), .B(n78), .ZN(n76) );
  XNR2D1BWP16P90 U334 ( .A1(n11), .A2(n76), .ZN(SUM[21]) );
  AOI21D1BWP16P90LVT U335 ( .A1(n306), .A2(n76), .B(n73), .ZN(n71) );
  XOR2D1BWP16P90 U336 ( .A1(n10), .A2(n71), .Z(SUM[22]) );
  OAI21D1BWP16P90LVT U337 ( .A1(n69), .A2(n71), .B(n70), .ZN(n68) );
  XNR2D1BWP16P90 U338 ( .A1(n9), .A2(n68), .ZN(SUM[23]) );
  AOI21D1BWP16P90LVT U339 ( .A1(n305), .A2(n68), .B(n65), .ZN(n63) );
  XOR2D1BWP16P90 U340 ( .A1(n8), .A2(n63), .Z(SUM[24]) );
  OAI21D1BWP16P90LVT U341 ( .A1(n61), .A2(n63), .B(n62), .ZN(n60) );
  XNR2D1BWP16P90 U342 ( .A1(n7), .A2(n60), .ZN(SUM[25]) );
  AOI21D1BWP16P90LVT U343 ( .A1(n302), .A2(n60), .B(n57), .ZN(n55) );
  XOR2D1BWP16P90 U344 ( .A1(n6), .A2(n55), .Z(SUM[26]) );
  OAI21D1BWP16P90LVT U345 ( .A1(n53), .A2(n55), .B(n54), .ZN(n52) );
  XNR2D1BWP16P90 U346 ( .A1(n5), .A2(n52), .ZN(SUM[27]) );
  AOI21D1BWP16P90LVT U347 ( .A1(n299), .A2(n52), .B(n49), .ZN(n47) );
  XOR2D1BWP16P90 U348 ( .A1(n4), .A2(n47), .Z(SUM[28]) );
  XNR2D1BWP16P90 U349 ( .A1(n3), .A2(n44), .ZN(SUM[29]) );
endmodule


module adder_behavior ( s, co, a, b, ci );
  output [31:0] s;
  input [31:0] a;
  input [31:0] b;
  input ci;
  output co;
  wire   N9, N8, N7, N6, N5, N4, N32, N31, N30, N3, N29, N28, N27, N26, N25,
         N24, N23, N22, N21, N20, N2, N19, N18, N17, N16, N15, N14, N13, N12,
         N11, N10, N1, N0, n110;

  adder_behavior_DW01_add_4 add_1_root_add_0_root_add_11_2 ( .SUM({N32, N31, 
        N30, N29, N28, N27, N26, N25, N24, N23, N22, N21, N20, N19, N18, N17, 
        N16, N15, N14, N13, N12, N11, N10, N9, N8, N7, N6, N5, N4, N3, N2, N1, 
        N0}), .\A[0] (ci), .\B[31] (b[31]), .\B[30] (b[30]), .\B[29] (b[29]), 
        .\B[28] (b[28]), .\B[27] (b[27]), .\B[26] (b[26]), .\B[25] (b[25]), 
        .\B[24] (b[24]), .\B[23] (b[23]), .\B[22] (b[22]), .\B[21] (b[21]), 
        .\B[20] (b[20]), .\B[19] (b[19]), .\B[18] (b[18]), .\B[17] (b[17]), 
        .\B[16] (b[16]), .\B[15] (b[15]), .\B[14] (b[14]), .\B[13] (b[13]), 
        .\B[12] (b[12]), .\B[11] (b[11]), .\B[10] (b[10]), .\B[9] (b[9]), 
        .\B[8] (b[8]), .\B[7] (b[7]), .\B[6] (b[6]), .\B[5] (b[5]), .\B[4] (
        b[4]), .\B[3] (b[3]), .\B[2] (b[2]), .\B[1] (b[1]), .\B[0] (b[0]) );
  adder_behavior_DW01_add_5 add_0_root_add_0_root_add_11_2 ( .B({N32, N31, N30, 
        N29, N28, N27, N26, N25, N24, N23, N22, N21, N20, N19, N18, N17, N16, 
        N15, N14, N13, N12, N11, N10, N9, N8, N7, N6, N5, N4, N3, N2, N1, N0}), 
        .SUM({co, s}), .\A[31] (a[31]), .\A[30] (a[30]), .\A[29] (a[29]), 
        .\A[28] (a[28]), .\A[27] (a[27]), .\A[26] (a[26]), .\A[25] (a[25]), 
        .\A[24] (a[24]), .\A[23] (a[23]), .\A[22] (a[22]), .\A[21] (a[21]), 
        .\A[20] (a[20]), .\A[19] (a[19]), .\A[18] (a[18]), .\A[17] (a[17]), 
        .\A[16] (a[16]), .\A[15] (a[15]), .\A[14] (a[14]), .\A[13] (a[13]), 
        .\A[12] (a[12]), .\A[11] (a[11]), .\A[10] (a[10]), .\A[9] (a[9]), 
        .\A[8] (a[8]), .\A[7] (a[7]), .\A[6] (a[6]), .\A[5] (a[5]), .\A[4] (
        a[4]), .\A[3] (a[3]), .\A[2] (a[2]), .\A[1] (a[1]), .\A[0] (a[0]) );
  TIELBWP20P90LVT U1 ( .ZN(n110) );
endmodule

