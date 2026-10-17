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
    timer #(.FINALE_VALUE(FINALE_VALUE1)) T1 (.clk(clk), .rst(rst), .done(T1_done));
    timer #(.FINALE_VALUE(FINALE_VALUE2)) T2 (.clk(clk), .rst(rst), .done(T2_done));
    timer #(.FINALE_VALUE(FINALE_VALUE3)) T3 (.clk(clk), .rst(rst), .done(T3_done));
    
    localparam S0 = 000,
               S1 = 001,
               S2 = 010,
               S3 = 011,
               S4 = 100,
               S5 = 101,
               S6 = 110;
    
    reg [2: 0] current_state, next_state;
    
    always @(posedge clk, negedge rst) begin 
        if(!rst) 
            current_state <= S0;
        else 
            current_state <= next_state;
    end 
    
    always @(*) begin 
        next_state = current_state;
        
        case(current_state)
            S0: next_state = (sb && T3_done)? S1 : S0; 
             
            S1: next_state = S2;  
            
            S2: begin 
                if(T1_done && sa)
                    next_state = S3;
                else if(T1_done && sb)
                    next_state = S4;
                else 
                    next_state = S2;
            end 
            
            S3: next_state = S0;  
            
            S4: begin 
                if (sa && T2_done)
                    next_state = S0;
                else if (sb && T2_done) 
                    next_state = S5;
                else 
                    next_state = S4;
            end  
            
            S5: next_state = (sa)? S6 : S5;  
            
            S6: next_state = S0;  
        endcase 
    end 
    
    always @(*) begin 
        gyr = 6'b000000;
        case(current_state) 
            S0: gyr <= 6'b100001;
            S1: gyr <= 6'b010001;
            S2: gyr <= 6'b001100;
            S3: gyr <= 6'b001010;
            S4: gyr <= 6'b001100;
            S5: gyr <= 6'b001100;
            S6: gyr <= 6'b001010;
            default: gyr = 6'b000000;
        endcase 
    end 
    
endmodule
