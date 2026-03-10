/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : T-2022.03
// Date      : Thu Oct 16 15:23:36 2025
/////////////////////////////////////////////////////////////


module add_sub_1_DW01_add_0 ( SUM, \A[7] , \A[6] , \A[5] , \A[4] , \A[3] , 
        \A[2] , \A[1] , \A[0] , \B[7] , \B[6] , \B[5] , \B[4] , \B[3] , \B[2] , 
        \B[1] , \B[0]  );
  output [8:0] SUM;
  input \A[7] , \A[6] , \A[5] , \A[4] , \A[3] , \A[2] , \A[1] , \A[0] , \B[7] ,
         \B[6] , \B[5] , \B[4] , \B[3] , \B[2] , \B[1] , \B[0] ;
  wire   n1;
  wire   [7:0] A;
  wire   [7:0] B;
  wire   [7:2] carry;
  assign A[7] = \A[7] ;
  assign A[6] = \A[6] ;
  assign A[5] = \A[5] ;
  assign A[4] = \A[4] ;
  assign A[3] = \A[3] ;
  assign A[2] = \A[2] ;
  assign A[1] = \A[1] ;
  assign A[0] = \A[0] ;
  assign B[7] = \B[7] ;
  assign B[6] = \B[6] ;
  assign B[5] = \B[5] ;
  assign B[4] = \B[4] ;
  assign B[3] = \B[3] ;
  assign B[2] = \B[2] ;
  assign B[1] = \B[1] ;
  assign B[0] = \B[0] ;

  FA1D1BWP16P90LVT U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(
        SUM[7]) );
  FA1D1BWP16P90LVT U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), 
        .S(SUM[6]) );
  FA1D1BWP16P90LVT U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), 
        .S(SUM[5]) );
  FA1D1BWP16P90LVT U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), 
        .S(SUM[4]) );
  FA1D1BWP16P90LVT U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), 
        .S(SUM[3]) );
  FA1D1BWP16P90LVT U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), 
        .S(SUM[2]) );
  FA1D1BWP16P90LVT U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(
        SUM[1]) );
  AN2D1BWP16P90LVT U1 ( .A1(B[0]), .A2(A[0]), .Z(n1) );
  XOR2D1BWP16P90LVT U2 ( .A1(B[0]), .A2(A[0]), .Z(SUM[0]) );
endmodule


module add_sub_1 ( a, b, s, d );
  input [7:0] a;
  input [7:0] b;
  output [15:0] d;
  input s;
  wire   \d[15] , N4, N5, N6, N7, N8, N9, N10, n90, n100, n11, n12, n13, n14,
         n15, n16;
  wire   [7:0] tmp;
  wire   [7:2] sub_3_carry;
  assign d[9] = \d[15] ;
  assign d[10] = \d[15] ;
  assign d[11] = \d[15] ;
  assign d[12] = \d[15] ;
  assign d[13] = \d[15] ;
  assign d[14] = \d[15] ;
  assign d[15] = \d[15] ;

  AO22D1BWP16P90LVT U7 ( .A1(s), .A2(b[7]), .B1(N10), .B2(n16), .Z(tmp[7]) );
  AO22D1BWP16P90LVT U8 ( .A1(b[6]), .A2(s), .B1(N9), .B2(n16), .Z(tmp[6]) );
  AO22D1BWP16P90LVT U9 ( .A1(b[5]), .A2(s), .B1(N8), .B2(n16), .Z(tmp[5]) );
  AO22D1BWP16P90LVT U10 ( .A1(b[4]), .A2(s), .B1(N7), .B2(n16), .Z(tmp[4]) );
  AO22D1BWP16P90LVT U11 ( .A1(b[3]), .A2(s), .B1(N6), .B2(n16), .Z(tmp[3]) );
  AO22D1BWP16P90LVT U12 ( .A1(b[2]), .A2(s), .B1(N5), .B2(n16), .Z(tmp[2]) );
  AO22D1BWP16P90LVT U13 ( .A1(b[1]), .A2(s), .B1(N4), .B2(n16), .Z(tmp[1]) );
  AO22D1BWP16P90LVT U14 ( .A1(b[0]), .A2(s), .B1(b[0]), .B2(n16), .Z(tmp[0])
         );
  add_sub_1_DW01_add_0 add_4 ( .SUM(d[8:0]), .\A[7] (a[7]), .\A[6] (a[6]), 
        .\A[5] (a[5]), .\A[4] (a[4]), .\A[3] (a[3]), .\A[2] (a[2]), .\A[1] (
        a[1]), .\A[0] (a[0]), .\B[7] (tmp[7]), .\B[6] (tmp[6]), .\B[5] (tmp[5]), .\B[4] (tmp[4]), .\B[3] (tmp[3]), .\B[2] (tmp[2]), .\B[1] (tmp[1]), .\B[0] (
        tmp[0]) );
  TIELBWP20P90LVT U16 ( .ZN(\d[15] ) );
  XNR2D1BWP16P90LVT U17 ( .A1(b[7]), .A2(sub_3_carry[7]), .ZN(N10) );
  CKND1BWP16P90LVT U18 ( .I(b[0]), .ZN(n90) );
  CKND1BWP16P90LVT U19 ( .I(b[1]), .ZN(n100) );
  CKND1BWP16P90LVT U20 ( .I(s), .ZN(n16) );
  CKND1BWP16P90LVT U21 ( .I(b[2]), .ZN(n11) );
  CKND1BWP16P90LVT U22 ( .I(b[3]), .ZN(n12) );
  CKND1BWP16P90LVT U23 ( .I(b[4]), .ZN(n13) );
  CKND1BWP16P90LVT U24 ( .I(b[5]), .ZN(n14) );
  CKND1BWP16P90LVT U25 ( .I(b[6]), .ZN(n15) );
  AN2D1BWP16P90 U26 ( .A1(sub_3_carry[6]), .A2(n15), .Z(sub_3_carry[7]) );
  XOR2D1BWP16P90 U27 ( .A1(n15), .A2(sub_3_carry[6]), .Z(N9) );
  AN2D1BWP16P90 U28 ( .A1(sub_3_carry[5]), .A2(n14), .Z(sub_3_carry[6]) );
  XOR2D1BWP16P90 U29 ( .A1(n14), .A2(sub_3_carry[5]), .Z(N8) );
  AN2D1BWP16P90 U30 ( .A1(sub_3_carry[4]), .A2(n13), .Z(sub_3_carry[5]) );
  XOR2D1BWP16P90 U31 ( .A1(n13), .A2(sub_3_carry[4]), .Z(N7) );
  AN2D1BWP16P90 U32 ( .A1(sub_3_carry[3]), .A2(n12), .Z(sub_3_carry[4]) );
  XOR2D1BWP16P90 U33 ( .A1(n12), .A2(sub_3_carry[3]), .Z(N6) );
  AN2D1BWP16P90 U34 ( .A1(sub_3_carry[2]), .A2(n11), .Z(sub_3_carry[3]) );
  XOR2D1BWP16P90 U35 ( .A1(n11), .A2(sub_3_carry[2]), .Z(N5) );
  AN2D1BWP16P90 U36 ( .A1(n90), .A2(n100), .Z(sub_3_carry[2]) );
  XOR2D1BWP16P90 U37 ( .A1(n100), .A2(n90), .Z(N4) );
endmodule

