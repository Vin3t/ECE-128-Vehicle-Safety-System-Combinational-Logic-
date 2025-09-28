`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Lehigh University
// Engineer: Vincent Langford
// 
// Create Date: 09/25/2025 11:26:48 AM
// Design Name: Vehicle Safety System Prototype
// Module Name: Prototype_Vehicle_System
// Project Name: Vehicle Safety System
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


module Vehicle_Safety_tb;
  reg DRIVER_SB;
  reg DRIVER_DOOR;
  reg KEY;
  reg BRAKE;
  reg PARK;
  reg HOOD;
  reg BAT_OK;
  reg AIRBAG_OK;
  reg TEMP_OK;
  reg PASS_OCC;
  reg PASS_SB;
  reg TRUNK;
  reg PBRK;
  reg SRV;
  
  wire START_PERMIT;
  wire WARN_PRI1;
  wire WARN_PRI2;
  wire CHIME;
  wire SEAT_WARN;
  wire DOOR_WARN;
  wire HOOD_WARN;
  wire TRUNK_WARN;
  wire BAT_WARN;
  wire AIRBAG_WARN;
  wire TEMP_WARN;
  
     Prototype_Vehicle_System dut (
        .DRIVER_SB(DRIVER_SB),
        .DRIVER_DOOR(DRIVER_DOOR),
        .KEY(KEY),
        .BRAKE(BRAKE),
        .PARK(PARK),
        .HOOD(HOOD),
        .BAT_OK(BAT_OK),
        .AIRBAG_OK(AIRBAG_OK),
        .TEMP_OK(TEMP_OK),
        .PASS_OCC(PASS_OCC),
        .PASS_SB(PASS_SB),
        .TRUNK(TRUNK),
        .PBRK(PBRK),
        .SRV(SRV),
        
        .START_PERMIT(START_PERMIT),
        .WARN_PRI1(WARN_PRI1),
        .WARN_PRI2(WARN_PRI2),
        .CHIME(CHIME),
        .SEAT_WARN(SEAT_WARN),
        .DOOR_WARN(DOOR_WARN),
        .HOOD_WARN(HOOD_WARN),
        .TRUNK_WARN(TRUNK_WARN),
        .BAT_WARN(BAT_WARN),
        .AIRBAG_WARN(AIRBAG_WARN),
        .TEMP_WARN(TEMP_WARN)
    );
    
    initial begin
        // Default safe state
        DRIVER_SB   = 1;
        DRIVER_DOOR = 1;
        KEY         = 0;
        BRAKE       = 0;
        PARK        = 1;
        HOOD        = 1;
        BAT_OK      = 1;
        AIRBAG_OK   = 1;
        TEMP_OK     = 1;
        PASS_OCC    = 0;
        PASS_SB     = 0;
        TRUNK       = 1;
        PBRK        = 0;
        SRV         = 0;
        
        #10
        
        // Case 1: Insert key and allow start
        KEY = 1; 
        #10;
    
        // Case 2: Driver seatbelt unbuckled
        DRIVER_SB = 0;
        #10;
    
        // Case 3: Passenger present without seatbelt
        DRIVER_SB = 1; PASS_OCC = 1; PASS_SB = 0;
        #10;
    
        // Case 4: Hood open
        HOOD = 0; 
        #10; 
        HOOD = 1;
    
        // Case 5: Battery fail
        BAT_OK = 0; 
        #10; 
        BAT_OK = 1;
    
        // Case 6: Service override ON
        DRIVER_SB = 0; SRV = 1; 
        #10;
    
        $stop;
    end
endmodule
