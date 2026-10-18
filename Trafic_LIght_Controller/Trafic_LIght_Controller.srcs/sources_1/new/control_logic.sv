`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/17/2026 04:34:49 PM
// Design Name: 
// Module Name: control_logic
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module control_logic #(
    parameter FINALE_VALUE1 = 25,
              FINALE_VALUE2 = 5, 
              FINALE_VALUE3 = 30 
    )(
    input clk, rst, sa, sb,
    output reg [5: 0] gyr
    );
    
    wire T1_done, T2_done, T3_done;
    reg T1_en, T2_en, T3_en;
    timer #(.FINALE_VALUE(FINALE_VALUE1)) T1 (.clk(clk), .rst(rst), .en(T1_en), .done(T1_done));
    timer #(.FINALE_VALUE(FINALE_VALUE2)) T2 (.clk(clk), .rst(rst), .en(T2_en), .done(T2_done));
    timer #(.FINALE_VALUE(FINALE_VALUE3)) T3 (.clk(clk), .rst(rst), .en(T3_en), .done(T3_done));
    
    localparam S0 = 0000,
               S1 = 0001,
               S2 = 0010,
               S3 = 0011,
               S4 = 0100,
               S5 = 0101,
               S6 = 0110,
               S7 = 0111,
               S8 = 1000;
    
    reg [3: 0] current_state, next_state;
    
    always @(posedge clk, negedge rst) begin 
        if(!rst) 
            current_state <= S0;
        else 
            current_state <= next_state;
    end 
    
    always @(*) begin 
        next_state = current_state;
        
        case(current_state)
            S0: next_state <= (T3_done)? S1 : S0;
            S1: next_state <= (sb)? S2 : S1;
            S2: next_state <= S3;
            S3: next_state <= (T1_done)? S4 : S3;
            S4: next_state <= (!sa && sb)? S6 : S5;
            S5: next_state <= S0;
            S6: next_state <= (T2_done)? S7 : S6;
            S7: next_state <= (!sa && sb)? S7 : S8;
            S8: next_state <= S0;
            default next_state <= S0;
        endcase 
    end 
    
    always @(*) begin 
        gyr = 6'b000000;
        case(current_state) 
            S0: begin 
                gyr <= 6'b100001; 
                T1_en = 0; T2_en = 0; T3_en = 1; 
            end
            
            S1: begin 
                gyr <= 6'b100001;
                T1_en = 0; T2_en = 0; T3_en = 0;
            end 
            
            S2: begin 
                gyr <= 6'b010001;
                T1_en = 0; T2_en = 0; T3_en = 0;
            end 
            
            S3: begin 
                gyr <= 6'b001100;
                T1_en = 1; T2_en = 0; T3_en = 0;
            end 
            
            S4: begin 
                gyr <= 6'b001100;
                T1_en = 0; T2_en = 0; T3_en = 0;
            end 
            
            S5: begin 
                gyr <= 6'b001010;
                T1_en = 0; T2_en = 0; T3_en = 0;
            end 
            
            S6: begin 
                gyr <= 6'b001100;
                T1_en = 0; T2_en = 1; T3_en = 0;
            end 
            
            S7: begin 
                gyr <= 6'b001100;
                T1_en = 0; T2_en = 0; T3_en = 0;
            end 
            
            S8: begin 
                gyr <= 6'b001010;
                T1_en = 0; T2_en = 0; T3_en = 0;
            end 
            
            default: gyr <= 6'b100001;
        endcase 
    end 
    
endmodule
