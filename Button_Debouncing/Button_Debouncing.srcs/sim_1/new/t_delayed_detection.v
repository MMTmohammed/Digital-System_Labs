`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2026 10:06:14 PM
// Design Name: 
// Module Name: t_delayed_detection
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


module t_delayed_detection();
    parameter STOP_TIME = 85;
    parameter T_FINAL_VALUE = 3;
    
    reg t_clk, t_reset, t_noisy;
    wire t_timer_reset, t_timer_done;
    wire t_debounced;
    
    delayed_detection #(.FINAL_VALUE(T_FINAL_VALUE)) 
        D_det (
            .clk(t_clk),
            .reset(t_reset),
            .noisy(t_noisy),
            .timer_reset(t_timer_reset),
            .timer_done(t_timer_done),
            .debounced(t_debounced)
        );
    
    initial forever #1 t_clk = ~t_clk;
    
    initial begin 
        t_reset = 0; t_clk = 1;
        #1 t_reset = 1;        
    end 
    
    initial begin 
        t_noisy = 0; 
        #2 t_noisy = 1;
        #2 t_noisy = 0;
        #2 t_noisy = 1;
        #2 t_noisy = 0; 
        #2 t_noisy = 1; // start stabelization = 12ns 
        #2 t_noisy = 1;
        #2 t_noisy = 1;
        #2 t_noisy = 1;
        #2 t_noisy = 1;
        #2 t_noisy = 1; // end 
        #2 t_noisy = 0; 
        #2 t_noisy = 0; 
        #2 t_noisy = 0; 
        #2 t_noisy = 1; // 28-30
        #2 t_noisy = 1;
        #2 t_noisy = 1;
        #2 t_noisy = 1; 
        #2 t_noisy = 1;
        #2 t_noisy = 0;
        #2 t_noisy = 1;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        #2 t_noisy = 1; // start stabelization = 12ns 
        #2 t_noisy = 1;
        #2 t_noisy = 1;
        #2 t_noisy = 1;
        #2 t_noisy = 1;
        #2 t_noisy = 1; // end 
        #2 t_noisy = 0;
        #2 t_noisy = 1;
        #2 t_noisy = 0;
        #2 t_noisy = 1;
        #2 t_noisy = 0;
        #2 t_noisy = 1;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        #2 t_noisy = 0;
        
    end  
    
    
    initial #STOP_TIME $finish;

endmodule
