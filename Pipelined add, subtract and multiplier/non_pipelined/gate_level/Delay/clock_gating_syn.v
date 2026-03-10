/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : T-2022.03
// Date      : Tue Oct 21 19:31:09 2025
/////////////////////////////////////////////////////////////


module hw2_nonpipe_DW_mult_uns_0 ( a, b, product );
  input [7:0] a;
  input [7:0] b;
  output [15:0] product;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72,
         n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86,
         n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115, n116, n117, n118, n119, n120, n121, n122,
         n123, n124, n125, n126, n127, n128, n129, n130, n131, n132, n133,
         n134, n135, n136, n137, n138, n139, n140, n141, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n214, n215, n216, n217, n218,
         n219, n220, n221, n222, n223, n224, n225, n226, n227, n228, n229;

  FA1D1BWP16P90LVT U2 ( .A(n99), .B(n15), .CI(n2), .CO(product[15]), .S(
        product[14]) );
  FA1D1BWP16P90LVT U3 ( .A(n16), .B(n17), .CI(n3), .CO(n2), .S(product[13]) );
  FA1D1BWP16P90LVT U4 ( .A(n18), .B(n21), .CI(n4), .CO(n3), .S(product[12]) );
  FA1D1BWP16P90LVT U5 ( .A(n27), .B(n22), .CI(n5), .CO(n4), .S(product[11]) );
  FA1D1BWP16P90LVT U6 ( .A(n35), .B(n28), .CI(n6), .CO(n5), .S(product[10]) );
  FA1D1BWP16P90LVT U7 ( .A(n45), .B(n36), .CI(n7), .CO(n6), .S(product[9]) );
  FA1D1BWP16P90LVT U8 ( .A(n57), .B(n46), .CI(n8), .CO(n7), .S(product[8]) );
  FA1D1BWP16P90LVT U9 ( .A(n69), .B(n58), .CI(n9), .CO(n8), .S(product[7]) );
  FA1D1BWP16P90LVT U10 ( .A(n79), .B(n70), .CI(n10), .CO(n9), .S(product[6])
         );
  FA1D1BWP16P90LVT U11 ( .A(n87), .B(n80), .CI(n11), .CO(n10), .S(product[5])
         );
  FA1D1BWP16P90LVT U12 ( .A(n93), .B(n88), .CI(n12), .CO(n11), .S(product[4])
         );
  FA1D1BWP16P90LVT U13 ( .A(n96), .B(n13), .CI(n94), .CO(n12), .S(product[3])
         );
  FA1D1BWP16P90LVT U14 ( .A(n146), .B(n14), .CI(n98), .CO(n13), .S(product[2])
         );
  HA1D2BWP16P90LVT U15 ( .A(n154), .B(n161), .CO(n14), .S(product[1]) );
  FA1D1BWP16P90LVT U16 ( .A(n107), .B(n100), .CI(n19), .CO(n15), .S(n16) );
  FA1D1BWP16P90LVT U17 ( .A(n25), .B(n20), .CI(n23), .CO(n17), .S(n18) );
  FA1D1BWP16P90LVT U18 ( .A(n115), .B(n101), .CI(n108), .CO(n19), .S(n20) );
  FA1D1BWP16P90LVT U19 ( .A(n31), .B(n24), .CI(n29), .CO(n21), .S(n22) );
  FA1D1BWP16P90LVT U20 ( .A(n116), .B(n33), .CI(n26), .CO(n23), .S(n24) );
  FA1D1BWP16P90LVT U21 ( .A(n123), .B(n102), .CI(n109), .CO(n25), .S(n26) );
  FA1D1BWP16P90LVT U22 ( .A(n32), .B(n37), .CI(n30), .CO(n27), .S(n28) );
  FA1D1BWP16P90LVT U23 ( .A(n41), .B(n34), .CI(n39), .CO(n29), .S(n30) );
  FA1D1BWP16P90LVT U24 ( .A(n124), .B(n117), .CI(n43), .CO(n31), .S(n32) );
  FA1D1BWP16P90LVT U25 ( .A(n131), .B(n103), .CI(n110), .CO(n33), .S(n34) );
  FA1D1BWP16P90LVT U26 ( .A(n40), .B(n47), .CI(n38), .CO(n35), .S(n36) );
  FA1D1BWP16P90LVT U27 ( .A(n44), .B(n51), .CI(n49), .CO(n37), .S(n38) );
  FA1D1BWP16P90LVT U28 ( .A(n55), .B(n53), .CI(n42), .CO(n39), .S(n40) );
  FA1D1BWP16P90LVT U29 ( .A(n118), .B(n125), .CI(n132), .CO(n41), .S(n42) );
  FA1D1BWP16P90LVT U30 ( .A(n139), .B(n104), .CI(n111), .CO(n43), .S(n44) );
  FA1D1BWP16P90LVT U31 ( .A(n50), .B(n59), .CI(n48), .CO(n45), .S(n46) );
  FA1D1BWP16P90LVT U32 ( .A(n54), .B(n61), .CI(n52), .CO(n47), .S(n48) );
  FA1D1BWP16P90LVT U33 ( .A(n56), .B(n65), .CI(n63), .CO(n49), .S(n50) );
  FA1D1BWP16P90LVT U34 ( .A(n140), .B(n133), .CI(n67), .CO(n51), .S(n52) );
  FA1D1BWP16P90LVT U35 ( .A(n126), .B(n119), .CI(n147), .CO(n53), .S(n54) );
  HA1D2BWP16P90LVT U36 ( .A(n112), .B(n105), .CO(n55), .S(n56) );
  FA1D1BWP16P90LVT U37 ( .A(n71), .B(n62), .CI(n60), .CO(n57), .S(n58) );
  FA1D1BWP16P90LVT U38 ( .A(n64), .B(n66), .CI(n73), .CO(n59), .S(n60) );
  FA1D1BWP16P90LVT U39 ( .A(n77), .B(n68), .CI(n75), .CO(n61), .S(n62) );
  FA1D1BWP16P90LVT U40 ( .A(n141), .B(n127), .CI(n134), .CO(n63), .S(n64) );
  FA1D1BWP16P90LVT U41 ( .A(n155), .B(n120), .CI(n148), .CO(n65), .S(n66) );
  HA1D2BWP16P90LVT U42 ( .A(n113), .B(n106), .CO(n67), .S(n68) );
  FA1D1BWP16P90LVT U43 ( .A(n81), .B(n74), .CI(n72), .CO(n69), .S(n70) );
  FA1D1BWP16P90LVT U44 ( .A(n78), .B(n83), .CI(n76), .CO(n71), .S(n72) );
  FA1D1BWP16P90LVT U45 ( .A(n142), .B(n135), .CI(n85), .CO(n73), .S(n74) );
  FA1D1BWP16P90LVT U46 ( .A(n156), .B(n128), .CI(n149), .CO(n75), .S(n76) );
  HA1D2BWP16P90LVT U47 ( .A(n121), .B(n114), .CO(n77), .S(n78) );
  FA1D1BWP16P90LVT U48 ( .A(n89), .B(n84), .CI(n82), .CO(n79), .S(n80) );
  FA1D1BWP16P90LVT U49 ( .A(n150), .B(n91), .CI(n86), .CO(n81), .S(n82) );
  FA1D1BWP16P90LVT U50 ( .A(n157), .B(n136), .CI(n143), .CO(n83), .S(n84) );
  HA1D2BWP16P90LVT U51 ( .A(n129), .B(n122), .CO(n85), .S(n86) );
  FA1D1BWP16P90LVT U52 ( .A(n95), .B(n92), .CI(n90), .CO(n87), .S(n88) );
  FA1D1BWP16P90LVT U53 ( .A(n158), .B(n144), .CI(n151), .CO(n89), .S(n90) );
  HA1D2BWP16P90LVT U54 ( .A(n137), .B(n130), .CO(n91), .S(n92) );
  FA1D1BWP16P90LVT U55 ( .A(n159), .B(n152), .CI(n97), .CO(n93), .S(n94) );
  HA1D2BWP16P90LVT U56 ( .A(n145), .B(n138), .CO(n95), .S(n96) );
  HA1D2BWP16P90LVT U57 ( .A(n160), .B(n153), .CO(n97), .S(n98) );
  CKND1BWP16P90LVT U140 ( .I(a[6]), .ZN(n215) );
  CKND1BWP16P90LVT U141 ( .I(a[5]), .ZN(n216) );
  CKND1BWP16P90LVT U142 ( .I(a[4]), .ZN(n217) );
  CKND1BWP16P90LVT U143 ( .I(a[3]), .ZN(n218) );
  CKND1BWP16P90LVT U144 ( .I(a[2]), .ZN(n219) );
  CKND1BWP16P90LVT U145 ( .I(a[1]), .ZN(n220) );
  CKND1BWP16P90LVT U146 ( .I(a[0]), .ZN(n221) );
  CKND1BWP16P90LVT U147 ( .I(a[7]), .ZN(n214) );
  CKND1BWP16P90LVT U148 ( .I(b[2]), .ZN(n227) );
  CKND1BWP16P90LVT U149 ( .I(b[1]), .ZN(n228) );
  CKND1BWP16P90LVT U150 ( .I(b[4]), .ZN(n225) );
  CKND1BWP16P90LVT U151 ( .I(b[3]), .ZN(n226) );
  CKND1BWP16P90LVT U152 ( .I(b[0]), .ZN(n229) );
  CKND1BWP16P90LVT U153 ( .I(b[6]), .ZN(n223) );
  CKND1BWP16P90LVT U154 ( .I(b[5]), .ZN(n224) );
  CKND1BWP16P90LVT U155 ( .I(b[7]), .ZN(n222) );
  NR2D1BWP16P90 U156 ( .A1(n221), .A2(n229), .ZN(product[0]) );
  NR2D1BWP16P90 U157 ( .A1(n214), .A2(n222), .ZN(n99) );
  NR2D1BWP16P90 U158 ( .A1(n221), .A2(n228), .ZN(n161) );
  NR2D1BWP16P90 U159 ( .A1(n221), .A2(n227), .ZN(n160) );
  NR2D1BWP16P90 U160 ( .A1(n221), .A2(n226), .ZN(n159) );
  NR2D1BWP16P90 U161 ( .A1(n221), .A2(n225), .ZN(n158) );
  NR2D1BWP16P90 U162 ( .A1(n221), .A2(n224), .ZN(n157) );
  NR2D1BWP16P90 U163 ( .A1(n221), .A2(n223), .ZN(n156) );
  NR2D1BWP16P90 U164 ( .A1(n221), .A2(n222), .ZN(n155) );
  NR2D1BWP16P90 U165 ( .A1(n229), .A2(n220), .ZN(n154) );
  NR2D1BWP16P90 U166 ( .A1(n228), .A2(n220), .ZN(n153) );
  NR2D1BWP16P90 U167 ( .A1(n227), .A2(n220), .ZN(n152) );
  NR2D1BWP16P90 U168 ( .A1(n226), .A2(n220), .ZN(n151) );
  NR2D1BWP16P90 U169 ( .A1(n225), .A2(n220), .ZN(n150) );
  NR2D1BWP16P90 U170 ( .A1(n224), .A2(n220), .ZN(n149) );
  NR2D1BWP16P90 U171 ( .A1(n223), .A2(n220), .ZN(n148) );
  NR2D1BWP16P90 U172 ( .A1(n222), .A2(n220), .ZN(n147) );
  NR2D1BWP16P90 U173 ( .A1(n229), .A2(n219), .ZN(n146) );
  NR2D1BWP16P90 U174 ( .A1(n228), .A2(n219), .ZN(n145) );
  NR2D1BWP16P90 U175 ( .A1(n227), .A2(n219), .ZN(n144) );
  NR2D1BWP16P90 U176 ( .A1(n226), .A2(n219), .ZN(n143) );
  NR2D1BWP16P90 U177 ( .A1(n225), .A2(n219), .ZN(n142) );
  NR2D1BWP16P90 U178 ( .A1(n224), .A2(n219), .ZN(n141) );
  NR2D1BWP16P90 U179 ( .A1(n223), .A2(n219), .ZN(n140) );
  NR2D1BWP16P90 U180 ( .A1(n222), .A2(n219), .ZN(n139) );
  NR2D1BWP16P90 U181 ( .A1(n229), .A2(n218), .ZN(n138) );
  NR2D1BWP16P90 U182 ( .A1(n228), .A2(n218), .ZN(n137) );
  NR2D1BWP16P90 U183 ( .A1(n227), .A2(n218), .ZN(n136) );
  NR2D1BWP16P90 U184 ( .A1(n226), .A2(n218), .ZN(n135) );
  NR2D1BWP16P90 U185 ( .A1(n225), .A2(n218), .ZN(n134) );
  NR2D1BWP16P90 U186 ( .A1(n224), .A2(n218), .ZN(n133) );
  NR2D1BWP16P90 U187 ( .A1(n223), .A2(n218), .ZN(n132) );
  NR2D1BWP16P90 U188 ( .A1(n222), .A2(n218), .ZN(n131) );
  NR2D1BWP16P90 U189 ( .A1(n229), .A2(n217), .ZN(n130) );
  NR2D1BWP16P90 U190 ( .A1(n228), .A2(n217), .ZN(n129) );
  NR2D1BWP16P90 U191 ( .A1(n227), .A2(n217), .ZN(n128) );
  NR2D1BWP16P90 U192 ( .A1(n226), .A2(n217), .ZN(n127) );
  NR2D1BWP16P90 U193 ( .A1(n225), .A2(n217), .ZN(n126) );
  NR2D1BWP16P90 U194 ( .A1(n224), .A2(n217), .ZN(n125) );
  NR2D1BWP16P90 U195 ( .A1(n223), .A2(n217), .ZN(n124) );
  NR2D1BWP16P90 U196 ( .A1(n222), .A2(n217), .ZN(n123) );
  NR2D1BWP16P90 U197 ( .A1(n229), .A2(n216), .ZN(n122) );
  NR2D1BWP16P90 U198 ( .A1(n228), .A2(n216), .ZN(n121) );
  NR2D1BWP16P90 U199 ( .A1(n227), .A2(n216), .ZN(n120) );
  NR2D1BWP16P90 U200 ( .A1(n226), .A2(n216), .ZN(n119) );
  NR2D1BWP16P90 U201 ( .A1(n225), .A2(n216), .ZN(n118) );
  NR2D1BWP16P90 U202 ( .A1(n224), .A2(n216), .ZN(n117) );
  NR2D1BWP16P90 U203 ( .A1(n223), .A2(n216), .ZN(n116) );
  NR2D1BWP16P90 U204 ( .A1(n222), .A2(n216), .ZN(n115) );
  NR2D1BWP16P90 U205 ( .A1(n229), .A2(n215), .ZN(n114) );
  NR2D1BWP16P90 U206 ( .A1(n228), .A2(n215), .ZN(n113) );
  NR2D1BWP16P90 U207 ( .A1(n227), .A2(n215), .ZN(n112) );
  NR2D1BWP16P90 U208 ( .A1(n226), .A2(n215), .ZN(n111) );
  NR2D1BWP16P90 U209 ( .A1(n225), .A2(n215), .ZN(n110) );
  NR2D1BWP16P90 U210 ( .A1(n224), .A2(n215), .ZN(n109) );
  NR2D1BWP16P90 U211 ( .A1(n223), .A2(n215), .ZN(n108) );
  NR2D1BWP16P90 U212 ( .A1(n222), .A2(n215), .ZN(n107) );
  NR2D1BWP16P90 U213 ( .A1(n229), .A2(n214), .ZN(n106) );
  NR2D1BWP16P90 U214 ( .A1(n214), .A2(n228), .ZN(n105) );
  NR2D1BWP16P90 U215 ( .A1(n214), .A2(n227), .ZN(n104) );
  NR2D1BWP16P90 U216 ( .A1(n214), .A2(n226), .ZN(n103) );
  NR2D1BWP16P90 U217 ( .A1(n214), .A2(n225), .ZN(n102) );
  NR2D1BWP16P90 U218 ( .A1(n214), .A2(n224), .ZN(n101) );
  NR2D1BWP16P90 U219 ( .A1(n214), .A2(n223), .ZN(n100) );
endmodule


module hw2_nonpipe_DW01_addsub_0 ( A, B, ADD_SUB, SUM );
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
  XOR2D1BWP16P90 U1 ( .A1(B[7]), .A2(ADD_SUB), .Z(B_AS[7]) );
  XOR2D1BWP16P90 U2 ( .A1(B[6]), .A2(ADD_SUB), .Z(B_AS[6]) );
  XOR2D1BWP16P90 U3 ( .A1(B[5]), .A2(ADD_SUB), .Z(B_AS[5]) );
  XOR2D1BWP16P90 U4 ( .A1(B[4]), .A2(ADD_SUB), .Z(B_AS[4]) );
  XOR2D1BWP16P90 U5 ( .A1(B[3]), .A2(ADD_SUB), .Z(B_AS[3]) );
  XOR2D1BWP16P90 U6 ( .A1(B[2]), .A2(ADD_SUB), .Z(B_AS[2]) );
  XOR2D1BWP16P90 U7 ( .A1(B[1]), .A2(ADD_SUB), .Z(B_AS[1]) );
  XOR2D1BWP16P90 U8 ( .A1(B[0]), .A2(ADD_SUB), .Z(B_AS[0]) );
endmodule


module hw2_nonpipe ( a, b, c, s, d );
  input [7:0] a;
  input [7:0] b;
  input [7:0] c;
  output [15:0] d;
  input s;
  wire   sum_7_, sum_6_, sum_5_, sum_4_, sum_3_, sum_2_, sum_1_, sum_0_, n8,
         n9;

  hw2_nonpipe_DW_mult_uns_0 mult_14 ( .a({sum_7_, sum_6_, sum_5_, sum_4_, 
        sum_3_, sum_2_, sum_1_, sum_0_}), .b(c), .product(d) );
  hw2_nonpipe_DW01_addsub_0 r373 ( .A(a), .B(b), .ADD_SUB(n9), .SUM({sum_7_, 
        sum_6_, sum_5_, sum_4_, sum_3_, sum_2_, sum_1_, sum_0_}) );
  TIELBWP20P90LVT U4 ( .ZN(n8) );
  CKND1BWP16P90LVT U5 ( .I(s), .ZN(n9) );
endmodule

