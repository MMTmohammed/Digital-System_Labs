`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2026 08:56:52 PM
// Design Name: 
// Module Name: delayed_detection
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


module delayed_detection #(
    parameter FINAL_VALUE = 10
    )(
    input clk, reset, noisy, 
    output reg timer_reset, 
    output timer_done,
    output reg debounced 
    );
    
    reg [1: 0] current_state, next_state;
    
    parameter S0 = 2'b00, 
              S1 = 2'b01,
              S2 = 2'b10,
              S3 = 2'b11;
              
    timer #(.FINAL_VALUE(FINAL_VALUE)) T (
        .clk(clk),
        .timer_reset(timer_reset),
        .timer_done(timer_done)
    );
              
    always @(posedge clk, negedge reset) begin 
        if (!reset) 
            current_state = S0;
        else 
            current_state = next_state;            
    end 
    
    always @(*) begin 
        case (current_state) 
            S0: begin 
                if(noisy)
                    next_state =  S1;
                else 
                    next_state = S0;
            end 
                
            S1: begin 
                if(noisy && !timer_done)
                    next_state = S1;
                else if(noisy && timer_done)
                    next_state = S2;
                else 
                    next_state = S0;
            end 
            
            S2: begin 
                if(noisy)
                    next_state = S2;
                 else 
                    next_state = S3;
            end 
            
            S3: begin 
                if(!noisy && !timer_done)
                    next_state = S3;
                 else if(!noisy && timer_done)
                    next_state = S0;
                else 
                    next_state = S2;
            end 
            
            default next_state = S0;
        endcase 
    end 
    
    always @(*)begin 
        
        case(current_state)
            S0: begin 
                timer_reset = 0; debounced = 0;
            end 
            
            S1: begin 
                timer_reset = 1; debounced = 0;
            end 
            
            S2: begin 
                timer_reset = 0; debounced = 1;
            end 
            
            S3: begin 
                timer_reset = 1; debounced = 1;
            end  
            
            default begin 
                timer_reset = 0; debounced = 0;
            end 
        endcase 
    end
    
    
              
              
endmodule
