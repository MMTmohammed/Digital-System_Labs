//  --------------------------------------------------------------------------
//                    Copyright Message
//  --------------------------------------------------------------------------
//
//  CONFIDENTIAL and PROPRIETARY
//  COPYRIGHT (c) XXXX 2019
//
//  All rights are reserved. Reproduction in whole or in part is
//  prohibited without the written consent of the copyright owner.
//
//
//  ----------------------------------------------------------------------------
//                    Design Information
//  ----------------------------------------------------------------------------
//
//  File             $URL: http://.../ste.sv $
//  Author
//  Date             $LastChangedDate: 2019-02-15 08:18:28 +0100 (Fri, 15 Feb 2019) $
//  Last changed by  $LastChangedBy: kstrohma $
//  Version          $Revision: 2472 $
//
// Description       Dice implementation. 
//                     Includes a synchronization and debouncer for input trig_i
//
//  ----------------------------------------------------------------------------
//                    Revision History (written manually)
//  ----------------------------------------------------------------------------
//
//  Date        Author     Change Description
//  ==========  =========  ========================================================
//  2019-01-09  strohmay   Initial version
//  2026-12-03  strohmay   Pmod JA port added (outputs tied to 0)
//  2026-12-20             Board-specific settings, JA debug signals
 
`default_nettype none
module ste_dice_top #(
  // >>> SET YOUR BOARD NUMBER HERE <<<
  parameter integer BOARD_NUMBER    = 17,
  // btnC debounce time in clock cycles (100 MHz -> 100000 cycles per ms)
  parameter integer DEBOUNCE_CYCLES = BOARD_NUMBER * 100_000
) (
  input   wire                clk   , // I; System clock (100MHz)
 
  // Switches
  input  wire  [15:0]         sw    , // I 16; Switches
  
  // LEDs
  output logic [15:0]         led   , // O 16; LEDs
 
  // Push Button Inputs	 
  input  wire                 btnC  , // I  1; Center 
  input  wire                 btnU  , // I  1; Up 
  input  wire                 btnD  , // I  1; Down 
  input  wire                 btnR  , // I  1; Right 
  input  wire                 btnL  , // I  1; Left 
 
  // Seven Segment Display Outputs
  output logic [6:0]          seg   , // O 7; Segment  
  output logic [3:0]          an    , // O 4; Anode of Seg0 ..3
  output logic                dp    , // O 1; Segment dot
 
  // Pmod JA: debug signals for the Analog Discovery 3
  output logic [7:0]          JA      // O 8; Pmod JA1..4, JA7..10
);
  
 
  
  // -------------------------------------------------------------------------
  // Definition 
  // -------------------------------------------------------------------------
  logic               reset_ni        ; // I; system clock reset (active low)  
 
  // Trigger
  logic               trig_sync_deb;
  logic               trig_sync_deb_pls;
  logic [3:0]         sw_syn_deb;
  
  logic [3:0]         dice_done_o      ; // one done flag per dice
  logic [2:0]         dice_dout_o [3:0]; //  
    
  // Board specific values
  localparam integer     DEB_W    = $clog2(DEBOUNCE_CYCLES);
  localparam logic [3:0] DIM      = 4'(BOARD_NUMBER % 10);
  // delay of ste_debounce: rise = value + 2, fall = value + 3
  localparam logic [DEB_W-1:0] DEB_RISE = DEB_W'(DEBOUNCE_CYCLES - 2);
  localparam logic [DEB_W-1:0] DEB_FALL = DEB_W'(DEBOUNCE_CYCLES - 3);
 
  // Roll trigger pulse stretcher for the logic analyzer (2^17-1 clk = ~1.3 ms)
  logic [16:0] roll_str_ff;
  logic        roll_trig;
 
  logic [15:0] x;    
  logic  [3:0] x_dp;   
  
 
  // -------------------------------------------------------------------------
  // Implementation
  // -------------------------------------------------------------------------
  assign led[15:0]  = sw[15:0];
  
  assign reset_ni = sw[4];   
  
  // Trigger signal handling -------------------------------------------------
  // Debounce & Sync 
  ste_debounce #(
    .SYNC (1), 
    .CNT_W(DEB_W)
  ) i0_debounce (
    .clk         (clk),                 // I; System clock 
    .reset_ni    (reset_ni),            // I; active low reset 
    .din_i       (btnC),                // I; Data in to be debounced
    .deb_rise_i  (DEB_RISE),            // I; debounce time 0->1
    .deb_fall_i  (DEB_FALL),            // I; debounce time 1->0
    .dout_o      (trig_sync_deb)        // O; Debounced data out
  );
  
  // Pulse generation
  ste_edge #(
    .SYNC (0),
    .RISE (1),
    .FALL (0) 
  ) i0_pls(
    .clk            (clk              ), // I; System clock 
    .reset_ni       (reset_ni         ), // I; system clock reset (active low)  
    .din_i          (trig_sync_deb    ), // I; Input data
    .edge_det_o     (trig_sync_deb_pls)  // O; Edge detected
  );
  
 
  // Dice function -----------------------------------------------------------
  genvar i;
  generate   
    for (i=0; i<4; i++) begin: dice
      ste_debounce #(
        .SYNC (1), 
        .CNT_W(4)
       ) i0_debounce (
         .clk         (clk          ),   // I; System clock 
         .reset_ni    (reset_ni     ),   // I; active low reset 
         .din_i       (sw[i]        ),   // I; Data in to be debounced
         .deb_rise_i  (4'hf         ),   // I; maximal count value
         .deb_fall_i  (4'hf         ),   // I; maximal count value
         .dout_o      (sw_syn_deb[i])    // O; Debounced data out
       );
    
      // Dice 
      ste_dice_module #(
        .INITIAL_VALUE(3*i+5)
      ) iu_ste_dice_module(
        .clk            (clk              ), // I 1; System clock 
        .reset_ni       (reset_ni         ), // I 1; system clock reset (active low)  
        .trig_pls       (trig_sync_deb_pls), // I 1; trigger pulse 
        .dice_done_o    (dice_done_o[i]   ), // O 1; Done  
        .dice_dout_o    (dice_dout_o[i]   )  // O 3; Value
      );
      
      assign x[(4*(i+1)-1) -: 4] = (sw_syn_deb[i]) ? {1'b0, dice_dout_o[i]} : 4'hb;
      assign x_dp[i]             = ~sw_syn_deb[i];
      
    end      
  endgenerate  
 
  // Seven segment controller  
  seg7_ctrl_lint i0_seg7_ctrl(
    .rst_ni(reset_ni   ),
    .clk   (clk        ),
    .en    (1'b1       ),
    .dim   (DIM        ), // I  4; Dimming 
    .x     (x[15:0]    ),
    .x_dp  (x_dp       ), 
    .seg   (seg        ),
    .an    (an         ),
    .dp    (dp         )
  );
 
  // Debug signals on Pmod JA ------------------------------------------------
  // Stretch the 10 ns roll trigger so the logic analyzer can see it (~1.3 ms)
  always_ff @(posedge clk or negedge reset_ni) begin
    if (!reset_ni)                roll_str_ff <= '0;
    else if (trig_sync_deb_pls)   roll_str_ff <= '1;
    else if (roll_str_ff != '0)   roll_str_ff <= roll_str_ff - 17'd1;
  end
  assign roll_trig = (roll_str_ff != '0);
 
  assign JA[3:0] = an[3:0];     // JA1..JA4  anodes (active low)
  assign JA[4]   = btnC;        // JA7       raw button
  assign JA[5]   = trig_sync_deb; // JA8     synchronized + debounced
  assign JA[6]   = roll_trig;   // JA9       roll trigger (stretched)
  assign JA[7]   = dice_done_o[0]; // JA10   die 0 done
 
  
endmodule
`default_nettype wire
 