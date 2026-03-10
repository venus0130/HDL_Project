module Edge (
    input          clk,
    input          rst,
    input  [7:0]   in_R,
    input  [7:0]   in_G,
    input  [7:0]   in_B,
    output reg [7:0]  out_edge_x,
    output reg [7:0]  out_edge_y
);

    // Parameters
    parameter THRESHOLD = 90; // Threshold for binary edge map

    //--------------------------------------------------------------------------
    // 1. RGB to Grayscale Conversion
    // Y = 0.299R + 0.587G + 0.114B
    // Approximations (from slides):
    // 0.299 ~ 2^-2 + 2^-5
    // 0.587 ~ 2^-1 + 2^-4
    // 0.114 ~ 2^-3 - 2^-6 (Note the minus sign from slide 3 & 8)
    //--------------------------------------------------------------------------
    wire [9:0] Y_calc;
    reg  [7:0] Y;

    // Shift operations automatically handle the power of 2 division
    assign Y_calc = (in_R >> 2) + (in_R >> 5) + 
                    (in_G >> 1) + (in_G >> 4) + 
                    (in_B >> 3) - (in_B >> 6);

    always @(posedge clk or posedge rst) begin
        if (rst) Y <= 0;
        else     Y <= (Y_calc > 255) ? 255 : Y_calc[7:0]; // Saturate just in case
    end

    //--------------------------------------------------------------------------
    // 2. Line Buffers & Shift Registers (Slide 8 Architecture)
    // Image Width (Padded) = 482. Window Size = 3.
    // Buffer Size = 482 - 3 = 479.
    //--------------------------------------------------------------------------
    
    // The 3x3 Window Registers
    // Row 0 (Top):    R0, R1, R2
    // Row 1 (Middle): R3, R4, R5
    // Row 2 (Bottom): R6, R7, R8
    reg [7:0] R0, R1, R2;
    reg [7:0] R3, R4, R5;
    reg [7:0] R6, R7, R8;

    // Long Line Buffers (FIFOs)
    reg [7:0] line_buff_1 [0:478]; // Between Row 2 and Row 1
    reg [7:0] line_buff_2 [0:478]; // Between Row 1 and Row 0
    
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            R0<=0; R1<=0; R2<=0;
            R3<=0; R4<=0; R5<=0;
            R6<=0; R7<=0; R8<=0;
            for(i=0; i<479; i=i+1) begin
                line_buff_1[i] <= 0;
                line_buff_2[i] <= 0;
            end
        end else begin
            // Data flow: Input -> Bottom Row -> Buffer 1 -> Middle Row -> Buffer 2 -> Top Row
            
            // Row 2 (Bottom) - Shift Left
            R8 <= Y;       // Newest pixel enters R8
            R7 <= R8;
            R6 <= R7;

            // Buffer 1 (Shift chain)
            line_buff_1[0] <= R6;
            for(i=1; i<479; i=i+1) begin
                line_buff_1[i] <= line_buff_1[i-1];
            end

            // Row 1 (Middle)
            R5 <= line_buff_1[478]; // Output of Buffer 1 enters R5
            R4 <= R5;
            R3 <= R4;

            // Buffer 2 (Shift chain)
            line_buff_2[0] <= R3;
            for(i=1; i<479; i=i+1) begin
                line_buff_2[i] <= line_buff_2[i-1];
            end

            // Row 0 (Top)
            R2 <= line_buff_2[478]; // Output of Buffer 2 enters R2
            R1 <= R2;
            R0 <= R1;
        end
    end

    //--------------------------------------------------------------------------
    // 3. Sobel Convolution & Thresholding
    // Masks:
    // Gx: [-1 0 +1]   Gy: [+1 +2 +1]
    //     [-2 0 +2]       [ 0  0  0]
    //     [-1 0 +1]       [-1 -2 -1]
    //
    // Mapping to Registers:
    // [R0 R1 R2]
    // [R3 R4 R5]
    // [R6 R7 R8]
    //--------------------------------------------------------------------------
    
    reg signed [11:0] Gx;
    reg signed [11:0] Gy;
    reg [7:0] abs_Gx;
    reg [7:0] abs_Gy;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            Gx <= 0;
            Gy <= 0;
            out_edge_x <= 0;
            out_edge_y <= 0;
        end else begin
            // Calculate Gx
            // Formula: (R2 - R0) + 2*(R5 - R3) + (R8 - R6)
            Gx <= ( {4'b0, R2} - {4'b0, R0} ) + 
                  ( ({4'b0, R5} - {4'b0, R3}) << 1 ) + 
                  ( {4'b0, R8} - {4'b0, R6} );

            // Calculate Gy
            // Formula: (R0 - R6) + 2*(R1 - R7) + (R2 - R8)
            // Note: Standard Sobel Y usually has Top Row as Positive, Bottom as Negative (or vice versa)
            // Using: Top(+) - Bottom(-) based on slide mask
            Gy <= ( {4'b0, R0} - {4'b0, R6} ) + 
                  ( ({4'b0, R1} - {4'b0, R7}) << 1 ) + 
                  ( {4'b0, R2} - {4'b0, R8} );

            // Absolute Value
            abs_Gx = (Gx < 0) ? -Gx : Gx;
            abs_Gy = (Gy < 0) ? -Gy : Gy;

            // Thresholding
            out_edge_x <= (abs_Gx > THRESHOLD) ? 255 : 0;
            out_edge_y <= (abs_Gy > THRESHOLD) ? 255 : 0;
        end
    end

endmodule