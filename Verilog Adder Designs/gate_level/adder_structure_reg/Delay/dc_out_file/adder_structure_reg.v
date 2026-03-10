/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12
// Date      : Wed Oct  8 18:25:13 2025
/////////////////////////////////////////////////////////////


module FA_0 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1;

  INVD4BWP16P90LVT U1 ( .I(n1), .ZN(c_out) );
  MAOI222D4BWP16P90LVT U2 ( .A(a), .B(b), .C(c_in), .ZN(n1) );
  XOR3D1BWP16P90LVT U3 ( .A1(b), .A2(a), .A3(c_in), .Z(sum) );
endmodule


module FA_1 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4;

  INVD4BWP16P90LVT U1 ( .I(c_in), .ZN(n3) );
  XNR2D2BWP16P90LVT U2 ( .A1(n4), .A2(c_in), .ZN(sum) );
  OAI22D4BWP16P90LVT U3 ( .A1(n3), .A2(n4), .B1(n2), .B2(n1), .ZN(c_out) );
  XOR2D1BWP16P90LVT U4 ( .A1(n2), .A2(b), .Z(n4) );
  INVD1BWP16P90LVT U5 ( .I(a), .ZN(n2) );
  INVD1BWP16P90LVT U6 ( .I(b), .ZN(n1) );
endmodule


module FA_2 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4;

  XNR2D1BWP16P90 U1 ( .A1(n4), .A2(c_in), .ZN(sum) );
  INVD4BWP16P90LVT U2 ( .I(c_in), .ZN(n3) );
  OAI22D4BWP16P90LVT U3 ( .A1(n3), .A2(n4), .B1(n2), .B2(n1), .ZN(c_out) );
  XOR2D1BWP16P90LVT U4 ( .A1(n2), .A2(b), .Z(n4) );
  INVD1BWP16P90LVT U5 ( .I(a), .ZN(n2) );
  INVD1BWP16P90LVT U6 ( .I(b), .ZN(n1) );
endmodule


module FA_3 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5, n6;

  INVD4BWP16P90LVT U1 ( .I(c_in), .ZN(n1) );
  INVD1BWP16P90 U2 ( .I(c_in), .ZN(n5) );
  INVD1BWP16P90 U3 ( .I(n5), .ZN(n2) );
  XNR2D1BWP16P90LVT U4 ( .A1(n6), .A2(n2), .ZN(sum) );
  OAI22D4BWP16P90LVT U5 ( .A1(n1), .A2(n6), .B1(n4), .B2(n3), .ZN(c_out) );
  XOR2D1BWP16P90LVT U6 ( .A1(n4), .A2(b), .Z(n6) );
  INVD1BWP16P90LVT U7 ( .I(a), .ZN(n4) );
  INVD1BWP16P90LVT U8 ( .I(b), .ZN(n3) );
endmodule


module FA_4 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n5), .A2(n1), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_5 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_6 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_7 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n5), .A2(n1), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_8 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_9 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_10 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4;

  XNR2D1BWP16P90LVT U1 ( .A1(n4), .A2(c_in), .ZN(sum) );
  INVD4BWP16P90LVT U2 ( .I(c_in), .ZN(n3) );
  OAI22D4BWP16P90LVT U3 ( .A1(n3), .A2(n4), .B1(n2), .B2(n1), .ZN(c_out) );
  XOR2D1BWP16P90LVT U4 ( .A1(n2), .A2(b), .Z(n4) );
  INVD1BWP16P90LVT U5 ( .I(a), .ZN(n2) );
  INVD1BWP16P90LVT U6 ( .I(b), .ZN(n1) );
endmodule


module FA_11 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5, n6, n7;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  ND2D2BWP16P90LVT U2 ( .A1(c_in), .A2(n4), .ZN(n2) );
  ND2D1BWP16P90LVT U3 ( .A1(a), .A2(b), .ZN(n3) );
  CKND2D4BWP16P90LVT U4 ( .A1(n2), .A2(n3), .ZN(c_out) );
  XOR2D1BWP20P90 U5 ( .A1(n5), .A2(n7), .Z(sum) );
  CKND1BWP16P90LVT U6 ( .I(n7), .ZN(n4) );
  INVD1BWP16P90 U7 ( .I(n1), .ZN(n5) );
  XOR2D1BWP16P90LVT U8 ( .A1(n6), .A2(b), .Z(n7) );
  INVD1BWP16P90LVT U9 ( .I(a), .ZN(n6) );
endmodule


module FA_12 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3;

  CKND2BWP16P90LVT U1 ( .I(c_in), .ZN(n2) );
  MOAI22D2BWP16P90LVT U2 ( .A1(n2), .A2(n3), .B1(a), .B2(b), .ZN(c_out) );
  XOR2D1BWP16P90LVT U3 ( .A1(n3), .A2(n2), .Z(sum) );
  XOR2D1BWP16P90LVT U4 ( .A1(n1), .A2(b), .Z(n3) );
  INVD1BWP16P90LVT U5 ( .I(a), .ZN(n1) );
endmodule


module FA_13 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3;

  MOAI22D2BWP16P90LVT U1 ( .A1(n2), .A2(n3), .B1(a), .B2(b), .ZN(c_out) );
  XOR2D1BWP16P90 U2 ( .A1(n2), .A2(n3), .Z(sum) );
  CKND2BWP16P90LVT U3 ( .I(c_in), .ZN(n2) );
  XOR2D1BWP16P90LVT U4 ( .A1(n1), .A2(b), .Z(n3) );
  INVD1BWP16P90LVT U5 ( .I(a), .ZN(n1) );
endmodule


module FA_14 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4;

  XNR2D1BWP16P90LVT U1 ( .A1(n1), .A2(n4), .ZN(sum) );
  CKND2BWP16P90LVT U2 ( .I(c_in), .ZN(n3) );
  MOAI22D2BWP16P90LVT U3 ( .A1(n3), .A2(n4), .B1(a), .B2(b), .ZN(c_out) );
  INVD1BWP16P90 U4 ( .I(n3), .ZN(n1) );
  XOR2D1BWP16P90LVT U5 ( .A1(n2), .A2(b), .Z(n4) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n2) );
endmodule


module FA_15 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n4), .ZN(sum) );
  MOAI22D2BWP16P90LVT U3 ( .A1(n3), .A2(n4), .B1(a), .B2(b), .ZN(c_out) );
  CKND2BWP16P90LVT U4 ( .I(c_in), .ZN(n3) );
  XOR2D1BWP16P90LVT U5 ( .A1(n2), .A2(b), .Z(n4) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n2) );
endmodule


module FA_16 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  XNR2D1BWP16P90LVT U1 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD1BWP16P90 U2 ( .I(n4), .ZN(n1) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_17 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3;

  XNR2D1BWP16P90 U1 ( .A1(n3), .A2(c_in), .ZN(sum) );
  INVD4BWP16P90LVT U2 ( .I(c_in), .ZN(n2) );
  MOAI22D4BWP16P90LVT U3 ( .A1(n2), .A2(n3), .B1(a), .B2(b), .ZN(c_out) );
  XOR2D1BWP16P90LVT U4 ( .A1(n1), .A2(b), .Z(n3) );
  INVD1BWP16P90LVT U5 ( .I(a), .ZN(n1) );
endmodule


module FA_18 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5, n6;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  ND2D1BWP16P90LVT U2 ( .A1(a), .A2(b), .ZN(n3) );
  ND2D2BWP16P90LVT U3 ( .A1(c_in), .A2(n4), .ZN(n2) );
  XNR2D1BWP16P90LVT U4 ( .A1(n1), .A2(n6), .ZN(sum) );
  CKND2D4BWP16P90LVT U5 ( .A1(n2), .A2(n3), .ZN(c_out) );
  CKND1BWP16P90LVT U6 ( .I(n6), .ZN(n4) );
  XOR2D1BWP16P90LVT U7 ( .A1(n5), .A2(b), .Z(n6) );
  INVD1BWP16P90LVT U8 ( .I(a), .ZN(n5) );
endmodule


module FA_19 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4;

  CKND2BWP16P90LVT U1 ( .I(c_in), .ZN(n3) );
  MOAI22D2BWP16P90LVT U2 ( .A1(n3), .A2(n4), .B1(a), .B2(b), .ZN(c_out) );
  XNR2D1BWP16P90LVT U3 ( .A1(n1), .A2(n4), .ZN(sum) );
  INVD1BWP16P90 U4 ( .I(n3), .ZN(n1) );
  XOR2D1BWP16P90LVT U5 ( .A1(n2), .A2(b), .Z(n4) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n2) );
endmodule


module FA_20 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  MOAI22D2BWP16P90LVT U1 ( .A1(n4), .A2(n5), .B1(a), .B2(b), .ZN(c_out) );
  CKND2BWP16P90LVT U2 ( .I(c_in), .ZN(n4) );
  INVD1BWP16P90 U3 ( .I(n4), .ZN(n1) );
  BUFFD1BWP16P90 U4 ( .I(n1), .Z(n2) );
  XNR2D1BWP16P90LVT U5 ( .A1(n2), .A2(n5), .ZN(sum) );
  XOR2D1BWP16P90LVT U6 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U7 ( .I(a), .ZN(n3) );
endmodule


module FA_21 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4;

  INVD4BWP16P90LVT U1 ( .I(c_in), .ZN(n3) );
  MOAI22D2BWP16P90LVT U2 ( .A1(n3), .A2(n4), .B1(a), .B2(b), .ZN(c_out) );
  INVD1BWP16P90 U3 ( .I(n3), .ZN(n1) );
  XNR2D1BWP16P90LVT U4 ( .A1(n1), .A2(n4), .ZN(sum) );
  XOR2D1BWP16P90LVT U5 ( .A1(n2), .A2(b), .Z(n4) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n2) );
endmodule


module FA_22 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_23 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_24 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_25 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_26 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_27 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_28 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_29 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD4BWP16P90LVT U3 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U4 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  XOR2D1BWP16P90LVT U5 ( .A1(n3), .A2(b), .Z(n5) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_30 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  DEL025D1BWP16P90 U1 ( .I(c_in), .Z(n1) );
  XNR2D1BWP16P90LVT U2 ( .A1(n1), .A2(n5), .ZN(sum) );
  XNR2D1BWP16P90LVT U3 ( .A1(a), .A2(b), .ZN(n5) );
  INVD4BWP16P90LVT U4 ( .I(c_in), .ZN(n4) );
  OAI22D4BWP16P90LVT U5 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  INVD1BWP16P90LVT U6 ( .I(a), .ZN(n3) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module FA_31 ( sum, c_out, a, b, c_in );
  input a, b, c_in;
  output sum, c_out;
  wire   n1, n2, n3, n4, n5;

  CKND1BWP16P90LVT U1 ( .I(a), .ZN(n3) );
  INVD4BWP16P90LVT U2 ( .I(c_in), .ZN(n4) );
  XNR2D8BWP16P90LVT U3 ( .A1(a), .A2(b), .ZN(n5) );
  XNR2D1BWP20P90 U4 ( .A1(n1), .A2(n5), .ZN(sum) );
  INVD1BWP16P90 U5 ( .I(n4), .ZN(n1) );
  OAI22D4BWP16P90LVT U6 ( .A1(n4), .A2(n5), .B1(n3), .B2(n2), .ZN(c_out) );
  INVD1BWP16P90LVT U7 ( .I(b), .ZN(n2) );
endmodule


module adder_structure ( s, co, a, b, ci );
  output [31:0] s;
  input [31:0] a;
  input [31:0] b;
  input ci;
  output co;
  wire   n1, n2;
  wire   [32:1] c;

  FA_0 FA_CHAIN_0__fa_inst ( .sum(s[0]), .c_out(c[1]), .a(a[0]), .b(b[0]), 
        .c_in(ci) );
  FA_31 FA_CHAIN_1__fa_inst ( .sum(s[1]), .c_out(c[2]), .a(a[1]), .b(b[1]), 
        .c_in(c[1]) );
  FA_30 FA_CHAIN_2__fa_inst ( .sum(s[2]), .c_out(c[3]), .a(a[2]), .b(b[2]), 
        .c_in(c[2]) );
  FA_29 FA_CHAIN_3__fa_inst ( .sum(s[3]), .c_out(c[4]), .a(a[3]), .b(b[3]), 
        .c_in(c[3]) );
  FA_28 FA_CHAIN_4__fa_inst ( .sum(s[4]), .c_out(c[5]), .a(a[4]), .b(b[4]), 
        .c_in(c[4]) );
  FA_27 FA_CHAIN_5__fa_inst ( .sum(s[5]), .c_out(c[6]), .a(a[5]), .b(b[5]), 
        .c_in(c[5]) );
  FA_26 FA_CHAIN_6__fa_inst ( .sum(s[6]), .c_out(c[7]), .a(a[6]), .b(b[6]), 
        .c_in(c[6]) );
  FA_25 FA_CHAIN_7__fa_inst ( .sum(s[7]), .c_out(c[8]), .a(a[7]), .b(b[7]), 
        .c_in(c[7]) );
  FA_24 FA_CHAIN_8__fa_inst ( .sum(s[8]), .c_out(c[9]), .a(a[8]), .b(b[8]), 
        .c_in(c[8]) );
  FA_23 FA_CHAIN_9__fa_inst ( .sum(s[9]), .c_out(c[10]), .a(a[9]), .b(b[9]), 
        .c_in(c[9]) );
  FA_22 FA_CHAIN_10__fa_inst ( .sum(s[10]), .c_out(c[11]), .a(a[10]), .b(b[10]), .c_in(c[10]) );
  FA_21 FA_CHAIN_11__fa_inst ( .sum(s[11]), .c_out(c[12]), .a(a[11]), .b(b[11]), .c_in(c[11]) );
  FA_20 FA_CHAIN_12__fa_inst ( .sum(s[12]), .c_out(c[13]), .a(a[12]), .b(b[12]), .c_in(c[12]) );
  FA_19 FA_CHAIN_13__fa_inst ( .sum(s[13]), .c_out(c[14]), .a(a[13]), .b(b[13]), .c_in(c[13]) );
  FA_18 FA_CHAIN_14__fa_inst ( .sum(s[14]), .c_out(c[15]), .a(a[14]), .b(b[14]), .c_in(c[14]) );
  FA_17 FA_CHAIN_15__fa_inst ( .sum(s[15]), .c_out(c[16]), .a(a[15]), .b(b[15]), .c_in(c[15]) );
  FA_16 FA_CHAIN_16__fa_inst ( .sum(s[16]), .c_out(c[17]), .a(a[16]), .b(b[16]), .c_in(c[16]) );
  FA_15 FA_CHAIN_17__fa_inst ( .sum(s[17]), .c_out(c[18]), .a(a[17]), .b(b[17]), .c_in(c[17]) );
  FA_14 FA_CHAIN_18__fa_inst ( .sum(s[18]), .c_out(c[19]), .a(a[18]), .b(b[18]), .c_in(c[18]) );
  FA_13 FA_CHAIN_19__fa_inst ( .sum(s[19]), .c_out(c[20]), .a(a[19]), .b(b[19]), .c_in(c[19]) );
  FA_12 FA_CHAIN_20__fa_inst ( .sum(s[20]), .c_out(c[21]), .a(a[20]), .b(b[20]), .c_in(c[20]) );
  FA_11 FA_CHAIN_21__fa_inst ( .sum(s[21]), .c_out(c[22]), .a(a[21]), .b(b[21]), .c_in(c[21]) );
  FA_10 FA_CHAIN_22__fa_inst ( .sum(s[22]), .c_out(c[23]), .a(a[22]), .b(b[22]), .c_in(c[22]) );
  FA_9 FA_CHAIN_23__fa_inst ( .sum(s[23]), .c_out(c[24]), .a(a[23]), .b(b[23]), 
        .c_in(c[23]) );
  FA_8 FA_CHAIN_24__fa_inst ( .sum(s[24]), .c_out(c[25]), .a(a[24]), .b(b[24]), 
        .c_in(c[24]) );
  FA_7 FA_CHAIN_25__fa_inst ( .sum(s[25]), .c_out(c[26]), .a(a[25]), .b(b[25]), 
        .c_in(c[25]) );
  FA_6 FA_CHAIN_26__fa_inst ( .sum(s[26]), .c_out(c[27]), .a(a[26]), .b(b[26]), 
        .c_in(c[26]) );
  FA_5 FA_CHAIN_27__fa_inst ( .sum(s[27]), .c_out(c[28]), .a(a[27]), .b(b[27]), 
        .c_in(c[27]) );
  FA_4 FA_CHAIN_28__fa_inst ( .sum(s[28]), .c_out(c[29]), .a(a[28]), .b(b[28]), 
        .c_in(c[28]) );
  FA_3 FA_CHAIN_29__fa_inst ( .sum(s[29]), .c_out(c[30]), .a(a[29]), .b(b[29]), 
        .c_in(c[29]) );
  FA_2 FA_CHAIN_30__fa_inst ( .sum(s[30]), .c_out(c[31]), .a(a[30]), .b(b[30]), 
        .c_in(c[30]) );
  FA_1 FA_CHAIN_31__fa_inst ( .sum(s[31]), .c_out(c[32]), .a(a[31]), .b(b[31]), 
        .c_in(c[31]) );
  CKND2D1BWP16P90LVT U1 ( .A1(c[32]), .A2(n1), .ZN(n2) );
  XNR2D1BWP16P90LVT U2 ( .A1(a[31]), .A2(b[31]), .ZN(n1) );
  OAI21D1BWP16P90LVT U3 ( .A1(c[32]), .A2(n1), .B(n2), .ZN(co) );
endmodule


module D_FF_0 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_1 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_2 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_3 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_4 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_5 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_6 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_7 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_8 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_9 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_10 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_11 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_12 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_13 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_14 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_15 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_16 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_17 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_18 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_19 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_20 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_21 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_22 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_23 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_24 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_25 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_26 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_27 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_28 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_29 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_30 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_31 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module D_FF_32 ( q, d, clk );
  input d, clk;
  output q;


  DFQD2BWP16P90LVT q_reg ( .D(d), .CP(clk), .Q(q) );
endmodule


module adder_structure_reg ( s, co, a, b, ci, clk );
  output [31:0] s;
  input [31:0] a;
  input [31:0] b;
  input ci, clk;
  output co;
  wire   carry_temp;
  wire   [31:0] sum_temp;

  adder_structure u_adder ( .s(sum_temp), .co(carry_temp), .a(a), .b(b), .ci(
        ci) );
  D_FF_0 REG_0__reg_s ( .q(s[0]), .d(sum_temp[0]), .clk(clk) );
  D_FF_32 REG_1__reg_s ( .q(s[1]), .d(sum_temp[1]), .clk(clk) );
  D_FF_31 REG_2__reg_s ( .q(s[2]), .d(sum_temp[2]), .clk(clk) );
  D_FF_30 REG_3__reg_s ( .q(s[3]), .d(sum_temp[3]), .clk(clk) );
  D_FF_29 REG_4__reg_s ( .q(s[4]), .d(sum_temp[4]), .clk(clk) );
  D_FF_28 REG_5__reg_s ( .q(s[5]), .d(sum_temp[5]), .clk(clk) );
  D_FF_27 REG_6__reg_s ( .q(s[6]), .d(sum_temp[6]), .clk(clk) );
  D_FF_26 REG_7__reg_s ( .q(s[7]), .d(sum_temp[7]), .clk(clk) );
  D_FF_25 REG_8__reg_s ( .q(s[8]), .d(sum_temp[8]), .clk(clk) );
  D_FF_24 REG_9__reg_s ( .q(s[9]), .d(sum_temp[9]), .clk(clk) );
  D_FF_23 REG_10__reg_s ( .q(s[10]), .d(sum_temp[10]), .clk(clk) );
  D_FF_22 REG_11__reg_s ( .q(s[11]), .d(sum_temp[11]), .clk(clk) );
  D_FF_21 REG_12__reg_s ( .q(s[12]), .d(sum_temp[12]), .clk(clk) );
  D_FF_20 REG_13__reg_s ( .q(s[13]), .d(sum_temp[13]), .clk(clk) );
  D_FF_19 REG_14__reg_s ( .q(s[14]), .d(sum_temp[14]), .clk(clk) );
  D_FF_18 REG_15__reg_s ( .q(s[15]), .d(sum_temp[15]), .clk(clk) );
  D_FF_17 REG_16__reg_s ( .q(s[16]), .d(sum_temp[16]), .clk(clk) );
  D_FF_16 REG_17__reg_s ( .q(s[17]), .d(sum_temp[17]), .clk(clk) );
  D_FF_15 REG_18__reg_s ( .q(s[18]), .d(sum_temp[18]), .clk(clk) );
  D_FF_14 REG_19__reg_s ( .q(s[19]), .d(sum_temp[19]), .clk(clk) );
  D_FF_13 REG_20__reg_s ( .q(s[20]), .d(sum_temp[20]), .clk(clk) );
  D_FF_12 REG_21__reg_s ( .q(s[21]), .d(sum_temp[21]), .clk(clk) );
  D_FF_11 REG_22__reg_s ( .q(s[22]), .d(sum_temp[22]), .clk(clk) );
  D_FF_10 REG_23__reg_s ( .q(s[23]), .d(sum_temp[23]), .clk(clk) );
  D_FF_9 REG_24__reg_s ( .q(s[24]), .d(sum_temp[24]), .clk(clk) );
  D_FF_8 REG_25__reg_s ( .q(s[25]), .d(sum_temp[25]), .clk(clk) );
  D_FF_7 REG_26__reg_s ( .q(s[26]), .d(sum_temp[26]), .clk(clk) );
  D_FF_6 REG_27__reg_s ( .q(s[27]), .d(sum_temp[27]), .clk(clk) );
  D_FF_5 REG_28__reg_s ( .q(s[28]), .d(sum_temp[28]), .clk(clk) );
  D_FF_4 REG_29__reg_s ( .q(s[29]), .d(sum_temp[29]), .clk(clk) );
  D_FF_3 REG_30__reg_s ( .q(s[30]), .d(sum_temp[30]), .clk(clk) );
  D_FF_2 REG_31__reg_s ( .q(s[31]), .d(sum_temp[31]), .clk(clk) );
  D_FF_1 reg_co ( .q(co), .d(carry_temp), .clk(clk) );
endmodule

