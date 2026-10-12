`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2026 01:45:39 PM
// Design Name: 
// Module Name: t_meally_011_detector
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


module t_mealy_011_detector();
    parameter STOP_TIME = 40;

    reg t_clk, t_rst, t_in;
    wire t_out;
    
    mealy_011_detector M001D (
        .clk(t_clk),
        .rst(t_rst),
        .in(t_in),
        .out(t_out)        
    ); 
    
    initial begin 
        t_rst = 0;
        #4 t_rst = 1;
    end 
    
    initial begin 
        t_clk = 0;
        repeat(STOP_TIME) 
            #2 t_clk = ~t_clk;
    end 
    
    initial begin 
        t_in = 0;
        #9 t_in = 1;          
        #6 t_in = 0;          
//        #6 t_in = 1;
//        #2 t_in = 0;                    
                         
    end 
    
    initial $monitor("out= %d", t_out);
    
    initial #STOP_TIME $finish;

endmodule


