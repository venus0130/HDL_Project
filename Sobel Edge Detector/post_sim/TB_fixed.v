`timescale 1ns / 1ns
`define period          10
`define img_max_size    480*360*3+54
`define padding_img_size 482*362

//---------------------------------------------------------------
// Define Paths
//---------------------------------------------------------------
`define path_img_in     "./cat.bmp"
`define path_img_out_x  "./cat_x.bmp"
`define path_img_out_y  "./cat_y.bmp"

module HDL_HW4_TB;
    integer img_in;
    integer img_out_x;
    integer img_out_y;
    integer offset;
    integer img_h;
    integer img_w;
    integer idx, h, w;
    integer header;

    reg         clk;
    reg         rst;
    reg  [7:0]  img_data [0:`img_max_size-1];
    reg  [7:0]  padding_img [2:0][0:`padding_img_size-1];
    reg  [7:0]  R;
    reg  [7:0]  G;
    reg  [7:0]  B;
    
    // Outputs from DUT
    wire [7:0]  edge_x;
    wire [7:0]  edge_y;

    // Counters for output alignment
    integer delayed_idx;
    integer out_row;
    integer out_col;
    
    // Calculated Latency:
    // Input -> R8 -> R7 -> R6 (3 cycles)
    // R6 -> LineBuff1 (479 cycles)
    // LineBuff1 -> R5 (1 cycle)
    // R5 -> R4 (Center) (1 cycle)
    // R4 -> Gx Calculation -> Output Reg (2 cycles)
    // Total Latency = 3 + 479 + 1 + 1 + 2 = 486 cycles (approx)
    parameter LATENCY = 486; 

    //---------------------------------------------------------------
    // Instantiate the Verilog Module (Edge Detector)
    //---------------------------------------------------------------
    Edge u_Edge (
        .clk        (clk),
        .rst        (rst),
        .in_R       (R),
        .in_G       (G),
        .in_B       (B),
        .out_edge_x (edge_x),
        .out_edge_y (edge_y)
    );

    //---------------------------------------------------------------
    // Clock Generation
    //---------------------------------------------------------------
    always begin
        #(`period/2.0) clk <= ~clk;
    end

    //---------------------------------------------------------------
    // Image Processing Flow
    //---------------------------------------------------------------

    initial
        $sdf_annotate("/MasterClass/M143010071_HDL/HW4/SYN/Edge_syn.sdf", u_Edge);

    initial begin
        clk = 1'b1;
        rst = 1'b1;
        R = 0; G = 0; B = 0;
        
        #(`period*2);
        rst = 1'b0; 
        #(`period);

        // Loop through the entire PADDED image + flush time
        for(idx = 0; idx < `padding_img_size + LATENCY + 100; idx = idx+1) begin 
            
            // 1. Feed Input Data
            if (idx < `padding_img_size) begin
                R <= padding_img[2][idx];
                G <= padding_img[1][idx];
                B <= padding_img[0][idx];
            end else begin
                R <= 0; G <= 0; B <= 0;
            end

            // 2. Wait for Clock
            @(negedge clk);

            // 3. Calculate Output Coordinates
            // We map the current Output back to where it was in the 482x362 grid
            delayed_idx = idx - LATENCY;

            if (delayed_idx >= 0) begin
                // Calculate which row/col of the PADDED image this pixel belongs to
                out_row = delayed_idx / 482;
                out_col = delayed_idx % 482;

                // FIX 4: Cropping / Filtering
                // The padded image is 482 wide (Cols 0..481).
                // Valid image data is at Cols 1..480 (Center 480 pixels).
                // Valid rows are 1..360.
                // We ONLY write to file if it is a valid image pixel.
                // This removes the extra 2 pixels per row, fixing the skew.
                if (out_col >= 1 && out_col <= 480 && out_row >= 1 && out_row <= 360) begin
                     
                     // Write 3 times for 24-bit BMP format (B, G, R)
                     $fwrite(img_out_x, "%c%c%c", edge_x, edge_x, edge_x);
                     $fwrite(img_out_y, "%c%c%c", edge_y, edge_y, edge_y);
                end
            end
        end
        
        #(`period);
        $fclose(img_in);
        $fclose(img_out_x);
        $fclose(img_out_y);
        $display("Processing Done. Skew fixed.");
        $finish;
    end

    //---------------------------------------------------------------
    // Read BMP and Padding
    //---------------------------------------------------------------
    initial begin
        img_in    = $fopen(`path_img_in, "rb");
        img_out_x = $fopen(`path_img_out_x, "wb");
        img_out_y = $fopen(`path_img_out_y, "wb");

        if (img_in == 0) begin
            $display("Error: Could not open input file.");
            $stop;
        end

        $fread(img_data, img_in);

        img_w   = {img_data[21],img_data[20],img_data[19],img_data[18]};
        img_h   = {img_data[25],img_data[24],img_data[23],img_data[22]};
        offset  = {img_data[13],img_data[12],img_data[11],img_data[10]};
        
        $display("Original Image: %d x %d", img_w, img_h);

        // Write Header
        for(header = 0; header < 54; header = header + 1) begin
            $fwrite(img_out_x, "%c", img_data[header]);
            $fwrite(img_out_y, "%c", img_data[header]);
        end

        // Zero padding initialization
        for(idx=0; idx<`padding_img_size; idx=idx+1) begin
            padding_img[0][idx] = 0;
            padding_img[1][idx] = 0;
            padding_img[2][idx] = 0;
        end

        // Padding Logic
        for(h = 0; h < img_h; h = h+1) begin
            for(w = 0; w < img_w; w = w+1) begin
                padding_img[2][h*482+w+483] = img_data[(h*img_w+w)*3 + offset + 2]; // R
                padding_img[1][h*482+w+483] = img_data[(h*img_w+w)*3 + offset + 1]; // G
                padding_img[0][h*482+w+483] = img_data[(h*img_w+w)*3 + offset + 0]; // B
            end
        end
    end

endmodule