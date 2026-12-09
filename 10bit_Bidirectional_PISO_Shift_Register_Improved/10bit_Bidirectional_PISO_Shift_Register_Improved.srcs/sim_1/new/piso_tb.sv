`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/11/2026 06:03:16 PM
// Design Name: 
// Module Name: piso_tb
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

class Transaction #(parameter int SHIFT_SIZE = 10);
    rand bit load;
    rand bit dir;
    rand bit serial_in;
    rand bit [SHIFT_SIZE - 1: 0] in;
    
    covergroup cp;
        cp_load: coverpoint load;
        cp_dir: coverpoint dir;
     
        cp_serial_in: coverpoint serial_in;
        cp_in: coverpoint in {
            option.auto_bin_max = 16; // to force covering all the 16bits 
        }
        
        cross_dir_serial: cross cp_dir, cp_serial_in;
    endgroup
    
    function new();
        cp = new();
    endfunction
    
    function void dispaly();
        $display("dir = %0b | load =%0b in = %0b | serial_in = %0b", 
                  dir, load, in, serial_in);
    endfunction
endclass 


module piso_tb();
    localparam _REPEAT = 350;
    localparam SHIFT_SIZE = 10;
    localparam SHIFT_SIZE_VECTOR = SHIFT_SIZE - 1;

    reg rst, clk;
    
    reg serial_in, load, dir;
    
    reg [SHIFT_SIZE - 1:0] in;

    wire [SHIFT_SIZE - 1:0] out;
    wire serial_out;
    
    
    Transaction #(SHIFT_SIZE) tr;


    piso #(.SHIFT_SIZE(SHIFT_SIZE)) DUT (
        .rst(rst),
        .clk(clk),
        .load(load),
        .dir(dir),
        .in(in),
        .out(out),
        .serial_in(serial_in),
        .serial_out(serial_out)
    );
    
    
    bit [SHIFT_SIZE - 1:0] expected;
    bit serial_expected;
    
    int Total_test = 0;
    real pass_persentage;
    int passed = 0;
    int failed = 0;    

    
    always #14 clk = ~clk; // 35.71 MHz, T = 28 ns
    
    
    
    initial begin 
        clk = 0;
        rst = 0;
    
        load = 0;
        dir = 0;
        serial_in = 0;
        in = '0;
    
        expected = '0;
    
        if(tr == null) 
            tr = new();
    
        // Reset verification
        #1 rst = 1;
        #1;
    
        Total_test++;
    
        assert(out === expected)
            passed++;
        else begin
            failed++;
            $error("Reset Failed");
        end
    
        #3 rst = 0;    
        
           
        repeat (_REPEAT) begin 
            
            // 2.1. Randomization 
            if(!tr.randomize())
                $fatal(1, "Randomization Failed");
                
            @(negedge clk);
            // 2.2. Apply input to DUT    
            load = tr.load;
            dir = tr.dir;
            serial_in = tr.serial_in;
            in = tr.in;
                       
            // 2.3 Function coverage
            tr.cp.sample();
            
            Total_test ++;
            
            // 2.4 Checking 
            if (load) 
                expected = in; 
            else if(dir) 
                expected = {serial_in, expected[SHIFT_SIZE_VECTOR: 1]};         
            else 
                expected = {expected[SHIFT_SIZE_VECTOR - 1: 0], serial_in};
                        
            @(posedge clk);
            #1; // Allow DUT to update 
            
            serial_expected = dir? expected[0] : expected[SHIFT_SIZE_VECTOR];
            
            assert((out === expected) && 
                   (serial_out === serial_expected))
                passed ++;
            else begin 
                failed ++;
                $error("[Fail] Expected = %010b, Actual = %010b",expected, out); 
                tr.dispaly();
            end 
        end 
        
        // 3. Final report
        pass_persentage = (100.0 * passed) / Total_test;
        
        $display("\n================================");
        $display("       VERIFICATION REPORT");
        $display("================================");
        $display("Metric                | Value");
        $display("--------------------------------");
        $display("Total Test            : %0d", Total_test);
        $display("Passed                : %0d", passed);
        $display("Failed                : %0d", failed);
        $display("Pass Persentage       : %0.2f%%", pass_persentage);
        $display("Coverage Persentage   : %0.2f%%", tr.cp.get_inst_coverage());
        $display("================================\n");        
        
        $finish;        
    end 
endmodule
