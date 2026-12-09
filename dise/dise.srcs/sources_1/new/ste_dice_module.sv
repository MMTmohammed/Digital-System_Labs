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
  
  
  // -------------------------------------------------------------------------
  // Implementation
  // -------------------------------------------------------------------------
  // TODO (students): replace the placeholder below by your dice implementation
  //   1. a new roll starts with trig_pls
  //   2. dice_dout_o: values 1..6, all equally likely
  //   3. dice_done_o: low while rolling, high when dice_dout_o is valid

  assign dice_done_o = trig_pls;
  assign dice_dout_o = {trig_pls, ~trig_pls, trig_pls};  

endmodule
`default_nettype wire  