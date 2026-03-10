`timescale 1ns/10ps

// ==========================================
// ★★★ 解決方案：使用 Macro 替代 Task ★★★
// Verilog 不允許將陣列傳入 Task，但 Macro 可以直接展開
// ==========================================
`define LOAD_W(vec, mem, idx) \
    vec = {mem[idx+8], mem[idx+7], mem[idx+6], mem[idx+5], mem[idx+4], mem[idx+3], mem[idx+2], mem[idx+1], mem[idx+0]}

module tb_CNN_Full();

    // ==========================================
    // 參數設定
    // ==========================================
    parameter IMG_H = 224;
    parameter IMG_W = 224;
    parameter IMG_SIZE = 50176; // 224 * 224
    parameter PAD_H = 226;
    parameter PAD_W = 226;
    
    // ==========================================
    // 硬體介面訊號
    // ==========================================
    reg clk;
    reg rst;
    reg relu_control; 
    
    reg signed [8:0] in_ch0, in_ch1, in_ch2, in_ch3;
    
    // Flattened Weights
    reg signed [143:0] w_OC0_IC0, w_OC0_IC1, w_OC0_IC2, w_OC0_IC3;
    reg signed [143:0] w_OC1_IC0, w_OC1_IC1, w_OC1_IC2, w_OC1_IC3;
    reg signed [143:0] w_OC2_IC0, w_OC2_IC1, w_OC2_IC2, w_OC2_IC3;
    reg signed [143:0] w_OC3_IC0, w_OC3_IC1, w_OC3_IC2, w_OC3_IC3;
    
    reg signed [15:0] bias_0, bias_1, bias_2, bias_3;
    wire signed [35:0] out_ch0, out_ch1, out_ch2, out_ch3;

    // ==========================================
    // 記憶體宣告
    // ==========================================
    reg [7:0] img_raw [0:IMG_SIZE*3 - 1]; 
    reg [7:0] bmp_header [0:53];
    
    reg signed [8:0] pad_buf_0 [0:PAD_H*PAD_W-1];
    reg signed [8:0] pad_buf_1 [0:PAD_H*PAD_W-1];
    reg signed [8:0] pad_buf_2 [0:PAD_H*PAD_W-1];
    reg signed [8:0] pad_buf_3 [0:PAD_H*PAD_W-1];

    // L1 結果儲存 (1D Array)
    reg [7:0] L1_storage [0: 3211263]; 

    // L2 累加 Buffer
    reg signed [35:0] L2_acc_0 [0:IMG_SIZE-1];
    reg signed [35:0] L2_acc_1 [0:IMG_SIZE-1];
    reg signed [35:0] L2_acc_2 [0:IMG_SIZE-1];
    reg signed [35:0] L2_acc_3 [0:IMG_SIZE-1];

    // 權重與 Bias 記憶體
    reg signed [15:0] k1_mem [0:2000];   
    reg signed [15:0] b1_mem [0:63];     
    reg signed [15:0] k2_mem [0:40000];  
    reg signed [15:0] b2_mem [0:63];     

    // ==========================================
    // 變數宣告
    // ==========================================
    integer i, j, h, w;
    integer file, cnt;
    integer og, ig;
    integer base_k_idx, pixel_idx;
    integer w_base;
    integer out_idx;
    integer l1_base_addr; 

    reg [35:0] raw_out;
    reg [35:0] final_val;
    reg [7:0] pixel_val_8;
    reg signed [15:0] b_val_16;
    
    reg [1023:0] filename_str; 
    
    // ==========================================
    // DUT 實例化
    // ==========================================
    CNN_Top dut (
        .clk(clk), 
        .rst(rst),
        .relu_en(relu_control),
        .in_ch0(in_ch0), .in_ch1(in_ch1), .in_ch2(in_ch2), .in_ch3(in_ch3),
        .w_OC0_IC0(w_OC0_IC0), .w_OC0_IC1(w_OC0_IC1), .w_OC0_IC2(w_OC0_IC2), .w_OC0_IC3(w_OC0_IC3),
        .w_OC1_IC0(w_OC1_IC0), .w_OC1_IC1(w_OC1_IC1), .w_OC1_IC2(w_OC1_IC2), .w_OC1_IC3(w_OC1_IC3),
        .w_OC2_IC0(w_OC2_IC0), .w_OC2_IC1(w_OC2_IC1), .w_OC2_IC2(w_OC2_IC2), .w_OC2_IC3(w_OC2_IC3),
        .w_OC3_IC0(w_OC3_IC0), .w_OC3_IC1(w_OC3_IC1), .w_OC3_IC2(w_OC3_IC2), .w_OC3_IC3(w_OC3_IC3),
        .bias_0(bias_0), .bias_1(bias_1), .bias_2(bias_2), .bias_3(bias_3),
        .out_ch0(out_ch0), .out_ch1(out_ch1), .out_ch2(out_ch2), .out_ch3(out_ch3)
    );

    // Clock
    initial clk = 0;
    always #5 clk = ~clk;

    // ==========================================
    // Main Process
    // ==========================================
    initial begin
        // -----------------------------
        // Step 0: 讀取檔案
        // -----------------------------
        $display("Loading files...");
        
        file = $fopen("cat224.bmp", "rb");
        if (!file) begin $display("Error: cat224.bmp not found!"); $finish; end
        cnt = $fread(bmp_header, file);
        cnt = $fread(img_raw, file);
        $fclose(file);

        $readmemh("conv1_kernel_hex.txt", k1_mem);
        $readmemh("conv1_bias_hex.txt", b1_mem);
        $readmemh("conv2_kernel_hex.txt", k2_mem);
        $readmemh("conv2_bias_hex.txt", b2_mem);
        
        $display("Files loaded. Starting Layer 1...");

        // =========================================================
        // LAYER 1 EXECUTION
        // =========================================================
        relu_control = 1'b1;

        // 1. Padding
        for (h = 0; h < 226; h = h + 1) begin
            for (w = 0; w < 226; w = w + 1) begin
                if (h==0 || h==225 || w==0 || w==225) begin
                    pad_buf_0[h*226+w] = 0; pad_buf_1[h*226+w] = 0; pad_buf_2[h*226+w] = 0; pad_buf_3[h*226+w] = 0;
                end else begin
                    pixel_idx = ((224 - (h-1) - 1) * 224 + (w-1)) * 3;
                    pad_buf_0[h*226+w] = {1'b0, img_raw[pixel_idx+0]}; // B
                    pad_buf_1[h*226+w] = {1'b0, img_raw[pixel_idx+1]}; // G
                    pad_buf_2[h*226+w] = {1'b0, img_raw[pixel_idx+2]}; // R
                    pad_buf_3[h*226+w] = 0; 
                end
            end
        end

        // 2. Compute Layer 1
        for (og = 0; og < 16; og = og + 1) begin
            $display("Computing Layer 1: Output Group %0d/15", og);
            
            bias_0 = b1_mem[og*4 + 0]; bias_1 = b1_mem[og*4 + 1];
            bias_2 = b1_mem[og*4 + 2]; bias_3 = b1_mem[og*4 + 3];

            base_k_idx = (og * 4) * 3 * 9; 
            
            // 使用 Macro 載入權重
            `LOAD_W(w_OC0_IC0, k1_mem, base_k_idx + 0*9);
            `LOAD_W(w_OC0_IC1, k1_mem, base_k_idx + 1*9);
            `LOAD_W(w_OC0_IC2, k1_mem, base_k_idx + 2*9);
            w_OC0_IC3 = 0; 
            
            base_k_idx = base_k_idx + 27;
            `LOAD_W(w_OC1_IC0, k1_mem, base_k_idx + 0*9);
            `LOAD_W(w_OC1_IC1, k1_mem, base_k_idx + 1*9);
            `LOAD_W(w_OC1_IC2, k1_mem, base_k_idx + 2*9);
            w_OC1_IC3 = 0;

            base_k_idx = base_k_idx + 27;
            `LOAD_W(w_OC2_IC0, k1_mem, base_k_idx + 0*9);
            `LOAD_W(w_OC2_IC1, k1_mem, base_k_idx + 1*9);
            `LOAD_W(w_OC2_IC2, k1_mem, base_k_idx + 2*9);
            w_OC2_IC3 = 0;

            base_k_idx = base_k_idx + 27;
            `LOAD_W(w_OC3_IC0, k1_mem, base_k_idx + 0*9);
            `LOAD_W(w_OC3_IC1, k1_mem, base_k_idx + 1*9);
            `LOAD_W(w_OC3_IC2, k1_mem, base_k_idx + 2*9);
            w_OC3_IC3 = 0;

            rst = 1; #20 rst = 0;
            
            for (i = 0; i < 226*226; i = i + 1) begin
                in_ch0 = pad_buf_0[i]; in_ch1 = pad_buf_1[i];
                in_ch2 = pad_buf_2[i]; in_ch3 = pad_buf_3[i];
                #10;
                
                if (i >= 454) begin 
                   out_idx = i - 454;
                   if (out_idx < 50176) begin
                       // Layer 1 ULP [11:4]
                       raw_out = out_ch0; L1_storage[(og*4+0)*IMG_SIZE + out_idx] = raw_out[11:4];
                       raw_out = out_ch1; L1_storage[(og*4+1)*IMG_SIZE + out_idx] = raw_out[11:4];
                       raw_out = out_ch2; L1_storage[(og*4+2)*IMG_SIZE + out_idx] = raw_out[11:4];
                       raw_out = out_ch3; L1_storage[(og*4+3)*IMG_SIZE + out_idx] = raw_out[11:4];
                   end
                end
            end
            #100; 
        end
        
        // 3. Write Layer 1 Images
        $display("Writing Layer 1 Images...");
        for (i = 0; i < 64; i = i + 1) begin
            $sformat(filename_str, "layer1/L1_out_%0d.bmp", i);
            file = $fopen(filename_str, "wb");
            for(j=0; j<54; j=j+1) $fwrite(file, "%c", bmp_header[j]); 
            for(j=0; j<50176; j=j+1) begin
                l1_base_addr = i * IMG_SIZE + j;
                $fwrite(file, "%c", L1_storage[l1_base_addr]); 
                $fwrite(file, "%c", L1_storage[l1_base_addr]); 
                $fwrite(file, "%c", L1_storage[l1_base_addr]); 
            end
            $fclose(file);
        end

        // =========================================================
        // LAYER 2 EXECUTION
        // =========================================================
        $display("Starting Layer 2...");
        
        relu_control = 1'b0; // 關閉 HW ReLU

        for (og = 0; og < 16; og = og + 1) begin
            $display("Computing Layer 2: Output Group %0d/15", og);
            
            for(j=0; j<50176; j=j+1) begin
                L2_acc_0[j] = 0; L2_acc_1[j] = 0; L2_acc_2[j] = 0; L2_acc_3[j] = 0;
            end

            for (ig = 0; ig < 16; ig = ig + 1) begin
                
                // Prepare Input
                for (h = 0; h < 226; h = h + 1) begin
                    for (w = 0; w < 226; w = w + 1) begin
                        if (h==0 || h==225 || w==0 || w==225) begin
                             pad_buf_0[h*226+w]=0; pad_buf_1[h*226+w]=0; pad_buf_2[h*226+w]=0; pad_buf_3[h*226+w]=0;
                        end else begin
                             pixel_idx = (224 - (h-1) - 1) * 224 + (w-1); 
                             pad_buf_0[h*226+w] = {1'b0, L1_storage[(ig*4+0)*IMG_SIZE + pixel_idx]};
                             pad_buf_1[h*226+w] = {1'b0, L1_storage[(ig*4+1)*IMG_SIZE + pixel_idx]};
                             pad_buf_2[h*226+w] = {1'b0, L1_storage[(ig*4+2)*IMG_SIZE + pixel_idx]};
                             pad_buf_3[h*226+w] = {1'b0, L1_storage[(ig*4+3)*IMG_SIZE + pixel_idx]};
                        end
                    end
                end

                bias_0=0; bias_1=0; bias_2=0; bias_3=0;

                w_base = (og*4) * 64 * 9 + (ig*4) * 9;
                `LOAD_W(w_OC0_IC0, k2_mem, w_base + 0*9); `LOAD_W(w_OC0_IC1, k2_mem, w_base + 1*9);
                `LOAD_W(w_OC0_IC2, k2_mem, w_base + 2*9); `LOAD_W(w_OC0_IC3, k2_mem, w_base + 3*9);

                w_base = (og*4+1) * 64 * 9 + (ig*4) * 9;
                `LOAD_W(w_OC1_IC0, k2_mem, w_base + 0*9); `LOAD_W(w_OC1_IC1, k2_mem, w_base + 1*9);
                `LOAD_W(w_OC1_IC2, k2_mem, w_base + 2*9); `LOAD_W(w_OC1_IC3, k2_mem, w_base + 3*9);

                w_base = (og*4+2) * 64 * 9 + (ig*4) * 9;
                `LOAD_W(w_OC2_IC0, k2_mem, w_base + 0*9); `LOAD_W(w_OC2_IC1, k2_mem, w_base + 1*9);
                `LOAD_W(w_OC2_IC2, k2_mem, w_base + 2*9); `LOAD_W(w_OC2_IC3, k2_mem, w_base + 3*9);

                w_base = (og*4+3) * 64 * 9 + (ig*4) * 9;
                `LOAD_W(w_OC3_IC0, k2_mem, w_base + 0*9); `LOAD_W(w_OC3_IC1, k2_mem, w_base + 1*9);
                `LOAD_W(w_OC3_IC2, k2_mem, w_base + 2*9); `LOAD_W(w_OC3_IC3, k2_mem, w_base + 3*9);

                rst = 1; #20 rst = 0;
                
                for (i = 0; i < 226*226; i = i + 1) begin
                    in_ch0 = pad_buf_0[i]; in_ch1 = pad_buf_1[i];
                    in_ch2 = pad_buf_2[i]; in_ch3 = pad_buf_3[i];
                    #10;
                    if (i >= 454) begin
                        out_idx = i - 454;
                        if (out_idx < 50176) begin
                            L2_acc_0[out_idx] = L2_acc_0[out_idx] + out_ch0;
                            L2_acc_1[out_idx] = L2_acc_1[out_idx] + out_ch1;
                            L2_acc_2[out_idx] = L2_acc_2[out_idx] + out_ch2;
                            L2_acc_3[out_idx] = L2_acc_3[out_idx] + out_ch3;
                        end
                    end
                end
            end 

            // Write Layer 2 Images
            for (i = 0; i < 4; i = i + 1) begin
                b_val_16 = b2_mem[og*4 + i]; 
                $sformat(filename_str, "layer2/L2_out_%0d.bmp", og*4 + i);
                file = $fopen(filename_str, "wb");
                for(j=0; j<54; j=j+1) $fwrite(file, "%c", bmp_header[j]);

                for(j=0; j<50176; j=j+1) begin
                    if(i==0) final_val = L2_acc_0[j];
                    else if(i==1) final_val = L2_acc_1[j];
                    else if(i==2) final_val = L2_acc_2[j];
                    else final_val = L2_acc_3[j];
                    
                    final_val = final_val + b_val_16;

                    if (final_val[35] == 1'b1) pixel_val_8 = 0; 
                    else begin 
                        if (final_val[35:15] != 0) pixel_val_8 = 255;
                        else pixel_val_8 = final_val[14:7];
                    end

                    $fwrite(file, "%c", pixel_val_8); 
                    $fwrite(file, "%c", pixel_val_8); 
                    $fwrite(file, "%c", pixel_val_8);
                end
                $fclose(file);
            end

        end 

        $display("All Done!");
        $finish;
    end

endmodule