`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2026 08:25:01 PM
// Design Name: 
// Module Name: timer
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


module timer #(
    parameter FINAL_VALUE = 8
    )(
    input clk, timer_reset,  
    output timer_done
    );
    
    reg [FINAL_VALUE - 1: 0] count;
    always @(posedge clk, posedge timer_reset) begin // i modify edge tirgger for timer_reset
        if(timer_reset) 
            count <= 'b0;
        else if (count < (FINAL_VALUE - 1))
            count <= count + 1;
        else 
            count <= 0;       
    end 
    
    assign timer_done = (count == (FINAL_VALUE - 1));  
endmodule
