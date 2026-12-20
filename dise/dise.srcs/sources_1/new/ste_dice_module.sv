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
// Description       Dice module (student task, see DCD_Lab3_Task.pdf).
//                     - the implementation is free (explain it in the protocol)
//                     - all six values 1..6 equally likely
//                     - dice_done_o = 1 while dice_dout_o is valid and stable
//
//  ----------------------------------------------------------------------------
//                    Revision History (written manually)
//  ----------------------------------------------------------------------------
//
//  Date        Author     Change Description
//  ==========  =========  ========================================================
//  2019-01-09  strohmay   Initial version       

`default_nettype none
module ste_dice_module #(
  parameter bit [7:0] INITIAL_VALUE = 8'b0000_0001  // Different start value per die (e.g. LFSR seed, non-zero)
) (
  input   wire                clk             , // I; System clock 
  input   wire                reset_ni        , // I; system clock reset (active low)  

  //Push Button Inputs	 
  input  wire                 trig_pls        , // I  1; Center 

  // Seven Segment Display Outputs
  output logic                dice_done_o     , // O 1; Dice rolling done  
  output logic [2:0]          dice_dout_o       // O 3; Dice result
);
  

  
  // -------------------------------------------------------------------------
  // Definition 
  // -------------------------------------------------------------------------
  // 17-bit seed, never zero
  localparam logic [16:0] SEED = {1'b1, ~INITIAL_VALUE, INITIAL_VALUE};

  logic [16:0] lfsr_ff;   // free running LFSR, x^17 + x^14 + 1, period 131071
  logic [2:0]  mod6_ff;   // free running modulo-6 counter (0..5)
  logic [12:0] down_ff;   // roll duration counter
  logic        busy_ff;   // roll in progress

  // -------------------------------------------------------------------------
  // Implementation
  // -------------------------------------------------------------------------
  always_ff @(posedge clk or negedge reset_ni) begin
    if (!reset_ni) begin
      lfsr_ff <= SEED;
      mod6_ff <= 3'd0;
    end else begin
      lfsr_ff <= {lfsr_ff[15:0], lfsr_ff[16] ^ lfsr_ff[13]};
      mod6_ff <= (mod6_ff == 3'd5) ? 3'd0 : mod6_ff + 3'd1;
    end
  end

  // trig_pls: load 256 + 12 LFSR bits, count down, then take the mod-6 value.
  // A trigger during a running roll is ignored.
  always_ff @(posedge clk or negedge reset_ni) begin
    if (!reset_ni) begin
      down_ff     <= '0;
      busy_ff     <= 1'b0;
      dice_done_o <= 1'b0;
      dice_dout_o <= 3'd1;
    end else if (!busy_ff) begin
      if (trig_pls) begin
        down_ff     <= 13'd256 + {1'b0, lfsr_ff[11:0]};
        busy_ff     <= 1'b1;
        dice_done_o <= 1'b0;
      end
    end else if (down_ff != '0) begin
      down_ff <= down_ff - 13'd1;
    end else begin
      busy_ff     <= 1'b0;
      dice_done_o <= 1'b1;
      dice_dout_o <= mod6_ff + 3'd1;
    end
  end

endmodule
`default_nettype wire  