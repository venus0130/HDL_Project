// 1-bit Full Adder 使用邏輯閘實作
module FA(sum, c_out, a, b, c_in);
    output sum;
    output c_out;
    input a, b, c_in;

    wire axb, g1, g2, g3;

    xor (axb, a, b);       // axb = a XOR b
    xor (sum, axb, c_in);  // sum = a XOR b XOR c_in

    and (g1, a, b);        // g1 = a AND b
    and (g2, a, c_in);     // g2 = a AND c_in
    and (g3, b, c_in);     // g3 = b AND c_in
    or  (c_out, g1, g2, g3); // c_out = (a&b) | (a&c_in) | (b&c_in)
endmodule


// 32-bit Ripple Carry Adder 結構式串接 32 個 FA
module adder_structure(s, co, a, b, ci);
    parameter width = 32;
    output [width-1:0] s;
    output co;
    input [width-1:0] a, b;
    // output reg ovf;
    input ci;

    wire [width:0] c;  // 進位鏈
    assign c[0] = ci;

    genvar i;
    generate
        for(i = 0; i < width; i = i + 1) begin : FA_CHAIN
            FA fa_inst (
                .sum(s[i]),
                .c_out(c[i+1]),
                .a(a[i]),
                .b(b[i]),
                .c_in(c[i])
            );
            
        //assign co = s[width-1] == 1 ? c[width] == 0 : c[width] == 1;

        end
        

    endgenerate
    assign co = a[width-1] ^ b[width-1] ^ c[width];
endmodule
