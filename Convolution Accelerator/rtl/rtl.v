/* 檔名: CNN_Design.v
   整合模組: LineBuffer, PE, AdderTree, ReLU, Top Module
   修改: 
     1. 權重介面改為 [143:0] 以避免 Unpacked Array 錯誤。
     2. CNN_Top 新增 'relu_en' 訊號，以支援 Layer 2 的 Partial Sum 累加。
*/

// ============================================================================
// 模組 1: PE_Unit (PE 5% + AdderTree 5%)
// 功能: 計算單一通道的 3x3 卷積 (9個乘法器 + 加法樹)
// ============================================================================
module PE_Unit (
    // 3x3 視窗輸入 (來自 LineBuffer)
    input signed [8:0] w00, w01, w02,
    input signed [8:0] w10, w11, w12,
    input signed [8:0] w20, w21, w22,
    // 3x3 權重輸入 (16-bit)
    input signed [15:0] k00, k01, k02, 
    input signed [15:0] k10, k11, k12,
    input signed [15:0] k20, k21, k22,
    // 輸出部分和
    output signed [28:0] partial_sum 
);
    // 1. 乘法運算 (PE 核心功能)
    wire signed [24:0] mult[0:8];
    assign mult[0] = w00 * k00;
    assign mult[1] = w01 * k01;
    assign mult[2] = w02 * k02;
    assign mult[3] = w10 * k10;
    assign mult[4] = w11 * k11;
    assign mult[5] = w12 * k12;
    assign mult[6] = w20 * k20;
    assign mult[7] = w21 * k21;
    assign mult[8] = w22 * k22;

    // 2. 加法樹 (Adder Tree)
    wire signed [25:0] sum1 = mult[0] + mult[1];
    wire signed [25:0] sum2 = mult[2] + mult[3];
    wire signed [25:0] sum3 = mult[4] + mult[5];
    wire signed [25:0] sum4 = mult[6] + mult[7];
    
    wire signed [26:0] sum5 = sum1 + sum2;
    wire signed [26:0] sum6 = sum3 + sum4;
    
    // 最終加總
    assign partial_sum = sum5 + sum6 + mult[8];

endmodule

// ============================================================================
// 模組 2: PE_Group (整合 4 個通道)
// 功能: 將 4 個 Input Channel 的結果相加
// ============================================================================
module PE_Group (
    // 來自 4 個 Line Buffer 的視窗資料
    input signed [8:0] ch0_w00, ch0_w01, ch0_w02, ch0_w10, ch0_w11, ch0_w12, ch0_w20, ch0_w21, ch0_w22,
    input signed [8:0] ch1_w00, ch1_w01, ch1_w02, ch1_w10, ch1_w11, ch1_w12, ch1_w20, ch1_w21, ch1_w22,
    input signed [8:0] ch2_w00, ch2_w01, ch2_w02, ch2_w10, ch2_w11, ch2_w12, ch2_w20, ch2_w21, ch2_w22,
    input signed [8:0] ch3_w00, ch3_w01, ch3_w02, ch3_w10, ch3_w11, ch3_w12, ch3_w20, ch3_w21, ch3_w22,
    
    // Flattened Weights: 9 * 16-bit = 144 bits
    input signed [143:0] k_ch0,
    input signed [143:0] k_ch1,
    input signed [143:0] k_ch2,
    input signed [143:0] k_ch3,

    output signed [31:0] group_sum
);

    wire signed [28:0] p_sum0, p_sum1, p_sum2, p_sum3;

    // 實例化 4 個 PE Unit (ICP=4)
    // 使用 Slice 語法連接 Flattened Weights
    PE_Unit pe0 ( 
        .w00(ch0_w00), .w01(ch0_w01), .w02(ch0_w02), .w10(ch0_w10), .w11(ch0_w11), .w12(ch0_w12), .w20(ch0_w20), .w21(ch0_w21), .w22(ch0_w22),
        .k00(k_ch0[15:0]),    .k01(k_ch0[31:16]),   .k02(k_ch0[47:32]), 
        .k10(k_ch0[63:48]),   .k11(k_ch0[79:64]),   .k12(k_ch0[95:80]), 
        .k20(k_ch0[111:96]),  .k21(k_ch0[127:112]), .k22(k_ch0[143:128]), 
        .partial_sum(p_sum0)
    );
    
    PE_Unit pe1 ( 
        .w00(ch1_w00), .w01(ch1_w01), .w02(ch1_w02), .w10(ch1_w10), .w11(ch1_w11), .w12(ch1_w12), .w20(ch1_w20), .w21(ch1_w21), .w22(ch1_w22),
        .k00(k_ch1[15:0]),    .k01(k_ch1[31:16]),   .k02(k_ch1[47:32]), 
        .k10(k_ch1[63:48]),   .k11(k_ch1[79:64]),   .k12(k_ch1[95:80]), 
        .k20(k_ch1[111:96]),  .k21(k_ch1[127:112]), .k22(k_ch1[143:128]), 
        .partial_sum(p_sum1)
    );

    PE_Unit pe2 ( 
        .w00(ch2_w00), .w01(ch2_w01), .w02(ch2_w02), .w10(ch2_w10), .w11(ch2_w11), .w12(ch2_w12), .w20(ch2_w20), .w21(ch2_w21), .w22(ch2_w22),
        .k00(k_ch2[15:0]),    .k01(k_ch2[31:16]),   .k02(k_ch2[47:32]), 
        .k10(k_ch2[63:48]),   .k11(k_ch2[79:64]),   .k12(k_ch2[95:80]), 
        .k20(k_ch2[111:96]),  .k21(k_ch2[127:112]), .k22(k_ch2[143:128]), 
        .partial_sum(p_sum2)
    );

    PE_Unit pe3 ( 
        .w00(ch3_w00), .w01(ch3_w01), .w02(ch3_w02), .w10(ch3_w10), .w11(ch3_w11), .w12(ch3_w12), .w20(ch3_w20), .w21(ch3_w21), .w22(ch3_w22),
        .k00(k_ch3[15:0]),    .k01(k_ch3[31:16]),   .k02(k_ch3[47:32]), 
        .k10(k_ch3[63:48]),   .k11(k_ch3[79:64]),   .k12(k_ch3[95:80]), 
        .k20(k_ch3[111:96]),  .k21(k_ch3[127:112]), .k22(k_ch3[143:128]), 
        .partial_sum(p_sum3)
    );

    // 加法樹整合
    assign group_sum = p_sum0 + p_sum1 + p_sum2 + p_sum3;

endmodule

// ============================================================================
// 模組 3: LineBuffer (LineBuffer 5%)
// 功能: 使用 Shift Register 產生 3x3 滑動視窗
// ============================================================================
module LineBuffer (
    input clk,
    input rst,
    input signed [8:0] data_in,
    output reg signed [8:0] window_00, window_01, window_02,
    output reg signed [8:0] window_10, window_11, window_12,
    output reg signed [8:0] window_20, window_21, window_22
);
    parameter IMG_WIDTH = 226; 

    reg signed [8:0] lb0 [0:IMG_WIDTH-1];
    reg signed [8:0] lb1 [0:IMG_WIDTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                lb0[i] <= 0;
                lb1[i] <= 0;
            end
            window_00 <= 0; window_01 <= 0; window_02 <= 0;
            window_10 <= 0; window_11 <= 0; window_12 <= 0;
            window_20 <= 0; window_21 <= 0; window_22 <= 0;
        end else begin
            window_00 <= window_01;
            window_01 <= window_02;
            window_02 <= data_in;

            window_10 <= window_11;
            window_11 <= window_12;
            window_12 <= lb1[0];

            window_20 <= window_21;
            window_21 <= window_22;
            window_22 <= lb0[0];

            for (i = 0; i < IMG_WIDTH-1; i = i + 1) begin
                lb1[i] <= lb1[i+1];
                lb0[i] <= lb0[i+1];
            end
            
            lb1[IMG_WIDTH-1] <= data_in; 
            lb0[IMG_WIDTH-1] <= lb1[0];  
        end
    end
endmodule

// ============================================================================
// 模組 4: CNN_Top (ReLU 5% + Integration)
// 修改: 新增 relu_en 控制訊號
// ============================================================================
module CNN_Top (
    input clk,
    input rst,
    // ★★★ 新增：ReLU 啟用開關 (1=開, 0=關) ★★★
    input relu_en, 
    
    input signed [8:0] in_ch0,
    input signed [8:0] in_ch1,
    input signed [8:0] in_ch2,
    input signed [8:0] in_ch3,
    
    // 權重 (144-bit Flattened)
    input signed [143:0] w_OC0_IC0, input signed [143:0] w_OC0_IC1, input signed [143:0] w_OC0_IC2, input signed [143:0] w_OC0_IC3,
    input signed [143:0] w_OC1_IC0, input signed [143:0] w_OC1_IC1, input signed [143:0] w_OC1_IC2, input signed [143:0] w_OC1_IC3,
    input signed [143:0] w_OC2_IC0, input signed [143:0] w_OC2_IC1, input signed [143:0] w_OC2_IC2, input signed [143:0] w_OC2_IC3,
    input signed [143:0] w_OC3_IC0, input signed [143:0] w_OC3_IC1, input signed [143:0] w_OC3_IC2, input signed [143:0] w_OC3_IC3,
    
    input signed [15:0] bias_0,
    input signed [15:0] bias_1,
    input signed [15:0] bias_2,
    input signed [15:0] bias_3,

    output reg signed [35:0] out_ch0,
    output reg signed [35:0] out_ch1,
    output reg signed [35:0] out_ch2,
    output reg signed [35:0] out_ch3
);

    wire signed [8:0] win0[0:8], win1[0:8], win2[0:8], win3[0:8];

    // 1. Line Buffers
    LineBuffer lb0 (.clk(clk), .rst(rst), .data_in(in_ch0), 
                    .window_00(win0[0]), .window_01(win0[1]), .window_02(win0[2]), 
                    .window_10(win0[3]), .window_11(win0[4]), .window_12(win0[5]), 
                    .window_20(win0[6]), .window_21(win0[7]), .window_22(win0[8]));

    LineBuffer lb1 (.clk(clk), .rst(rst), .data_in(in_ch1), 
                    .window_00(win1[0]), .window_01(win1[1]), .window_02(win1[2]), 
                    .window_10(win1[3]), .window_11(win1[4]), .window_12(win1[5]), 
                    .window_20(win1[6]), .window_21(win1[7]), .window_22(win1[8]));

    LineBuffer lb2 (.clk(clk), .rst(rst), .data_in(in_ch2), 
                    .window_00(win2[0]), .window_01(win2[1]), .window_02(win2[2]), 
                    .window_10(win2[3]), .window_11(win2[4]), .window_12(win2[5]), 
                    .window_20(win2[6]), .window_21(win2[7]), .window_22(win2[8]));

    LineBuffer lb3 (.clk(clk), .rst(rst), .data_in(in_ch3), 
                    .window_00(win3[0]), .window_01(win3[1]), .window_02(win3[2]), 
                    .window_10(win3[3]), .window_11(win3[4]), .window_12(win3[5]), 
                    .window_20(win3[6]), .window_21(win3[7]), .window_22(win3[8]));

    wire signed [31:0] sum_grp0, sum_grp1, sum_grp2, sum_grp3;

    // 2. PE Groups
    PE_Group pe_grp0 (
        .ch0_w00(win0[0]), .ch0_w01(win0[1]), .ch0_w02(win0[2]), .ch0_w10(win0[3]), .ch0_w11(win0[4]), .ch0_w12(win0[5]), .ch0_w20(win0[6]), .ch0_w21(win0[7]), .ch0_w22(win0[8]),
        .ch1_w00(win1[0]), .ch1_w01(win1[1]), .ch1_w02(win1[2]), .ch1_w10(win1[3]), .ch1_w11(win1[4]), .ch1_w12(win1[5]), .ch1_w20(win1[6]), .ch1_w21(win1[7]), .ch1_w22(win1[8]),
        .ch2_w00(win2[0]), .ch2_w01(win2[1]), .ch2_w02(win2[2]), .ch2_w10(win2[3]), .ch2_w11(win2[4]), .ch2_w12(win2[5]), .ch2_w20(win2[6]), .ch2_w21(win2[7]), .ch2_w22(win2[8]),
        .ch3_w00(win3[0]), .ch3_w01(win3[1]), .ch3_w02(win3[2]), .ch3_w10(win3[3]), .ch3_w11(win3[4]), .ch3_w12(win3[5]), .ch3_w20(win3[6]), .ch3_w21(win3[7]), .ch3_w22(win3[8]),
        .k_ch0(w_OC0_IC0), .k_ch1(w_OC0_IC1), .k_ch2(w_OC0_IC2), .k_ch3(w_OC0_IC3),
        .group_sum(sum_grp0)
    );

    PE_Group pe_grp1 (
        .ch0_w00(win0[0]), .ch0_w01(win0[1]), .ch0_w02(win0[2]), .ch0_w10(win0[3]), .ch0_w11(win0[4]), .ch0_w12(win0[5]), .ch0_w20(win0[6]), .ch0_w21(win0[7]), .ch0_w22(win0[8]),
        .ch1_w00(win1[0]), .ch1_w01(win1[1]), .ch1_w02(win1[2]), .ch1_w10(win1[3]), .ch1_w11(win1[4]), .ch1_w12(win1[5]), .ch1_w20(win1[6]), .ch1_w21(win1[7]), .ch1_w22(win1[8]),
        .ch2_w00(win2[0]), .ch2_w01(win2[1]), .ch2_w02(win2[2]), .ch2_w10(win2[3]), .ch2_w11(win2[4]), .ch2_w12(win2[5]), .ch2_w20(win2[6]), .ch2_w21(win2[7]), .ch2_w22(win2[8]),
        .ch3_w00(win3[0]), .ch3_w01(win3[1]), .ch3_w02(win3[2]), .ch3_w10(win3[3]), .ch3_w11(win3[4]), .ch3_w12(win3[5]), .ch3_w20(win3[6]), .ch3_w21(win3[7]), .ch3_w22(win3[8]),
        .k_ch0(w_OC1_IC0), .k_ch1(w_OC1_IC1), .k_ch2(w_OC1_IC2), .k_ch3(w_OC1_IC3),
        .group_sum(sum_grp1)
    );
    
    PE_Group pe_grp2 (
        .ch0_w00(win0[0]), .ch0_w01(win0[1]), .ch0_w02(win0[2]), .ch0_w10(win0[3]), .ch0_w11(win0[4]), .ch0_w12(win0[5]), .ch0_w20(win0[6]), .ch0_w21(win0[7]), .ch0_w22(win0[8]),
        .ch1_w00(win1[0]), .ch1_w01(win1[1]), .ch1_w02(win1[2]), .ch1_w10(win1[3]), .ch1_w11(win1[4]), .ch1_w12(win1[5]), .ch1_w20(win1[6]), .ch1_w21(win1[7]), .ch1_w22(win1[8]),
        .ch2_w00(win2[0]), .ch2_w01(win2[1]), .ch2_w02(win2[2]), .ch2_w10(win2[3]), .ch2_w11(win2[4]), .ch2_w12(win2[5]), .ch2_w20(win2[6]), .ch2_w21(win2[7]), .ch2_w22(win2[8]),
        .ch3_w00(win3[0]), .ch3_w01(win3[1]), .ch3_w02(win3[2]), .ch3_w10(win3[3]), .ch3_w11(win3[4]), .ch3_w12(win3[5]), .ch3_w20(win3[6]), .ch3_w21(win3[7]), .ch3_w22(win3[8]),
        .k_ch0(w_OC2_IC0), .k_ch1(w_OC2_IC1), .k_ch2(w_OC2_IC2), .k_ch3(w_OC2_IC3),
        .group_sum(sum_grp2)
    );

    PE_Group pe_grp3 (
        .ch0_w00(win0[0]), .ch0_w01(win0[1]), .ch0_w02(win0[2]), .ch0_w10(win0[3]), .ch0_w11(win0[4]), .ch0_w12(win0[5]), .ch0_w20(win0[6]), .ch0_w21(win0[7]), .ch0_w22(win0[8]),
        .ch1_w00(win1[0]), .ch1_w01(win1[1]), .ch1_w02(win1[2]), .ch1_w10(win1[3]), .ch1_w11(win1[4]), .ch1_w12(win1[5]), .ch1_w20(win1[6]), .ch1_w21(win1[7]), .ch1_w22(win1[8]),
        .ch2_w00(win2[0]), .ch2_w01(win2[1]), .ch2_w02(win2[2]), .ch2_w10(win2[3]), .ch2_w11(win2[4]), .ch2_w12(win2[5]), .ch2_w20(win2[6]), .ch2_w21(win2[7]), .ch2_w22(win2[8]),
        .ch3_w00(win3[0]), .ch3_w01(win3[1]), .ch3_w02(win3[2]), .ch3_w10(win3[3]), .ch3_w11(win3[4]), .ch3_w12(win3[5]), .ch3_w20(win3[6]), .ch3_w21(win3[7]), .ch3_w22(win3[8]),
        .k_ch0(w_OC3_IC0), .k_ch1(w_OC3_IC1), .k_ch2(w_OC3_IC2), .k_ch3(w_OC3_IC3),
        .group_sum(sum_grp3)
    );

    // 3. Bias Sum
    wire signed [35:0] total_sum0, total_sum1, total_sum2, total_sum3;
    
    assign total_sum0 = sum_grp0 + bias_0;
    assign total_sum1 = sum_grp1 + bias_1;
    assign total_sum2 = sum_grp2 + bias_2;
    assign total_sum3 = sum_grp3 + bias_3;

    // 4. Output Logic with ReLU Control (ReLU 5%)
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            out_ch0 <= 0; out_ch1 <= 0; out_ch2 <= 0; out_ch3 <= 0;
        end else begin
            if (relu_en) begin
                // ReLU Mode (啟用激活函數: 負值歸零)
                // 用於 Layer 1 計算
                out_ch0 <= (total_sum0 > 0) ? total_sum0 : 0;
                out_ch1 <= (total_sum1 > 0) ? total_sum1 : 0;
                out_ch2 <= (total_sum2 > 0) ? total_sum2 : 0;
                out_ch3 <= (total_sum3 > 0) ? total_sum3 : 0;
            end else begin
                // Raw Mode (輸出原始值: 保留負值)
                // 用於 Layer 2 累加 Partial Sum
                out_ch0 <= total_sum0;
                out_ch1 <= total_sum1;
                out_ch2 <= total_sum2;
                out_ch3 <= total_sum3;
            end
        end
    end

endmodule