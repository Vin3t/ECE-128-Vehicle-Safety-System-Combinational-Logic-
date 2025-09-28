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


module Prototype_Vehicle_System(
    // Input Switches
    input  wire DRIVER_SB,      // SW13: Driver seatbelt
    input  wire DRIVER_DOOR,    // SW12: Driver door
    input  wire KEY,            // SW11: Key inserted
    input  wire BRAKE,          // SW10: Brake pedal
    input  wire PARK,           // SW9: Gear in park
    input  wire HOOD,           // SW8: Hood closed
    input  wire BAT_OK,         // SW7 : Battery OK
    input  wire AIRBAG_OK,      // SW6 : Airbag OK
    input  wire TEMP_OK,        // SW5 : Coolant temp OK
    input  wire PASS_OCC,       // SW4 : Passenger occupied
    input  wire PASS_SB,        // SW3 : Passenger seatbelt
    input  wire TRUNK,          // SW2 : Trunk closed
    input  wire PBRK,           // SW1 : Parking brake
    input  wire SRV,            // SW0: Service mode

    // Outputs (LEDs)
    output wire START_PERMIT,   // LED10
    output wire WARN_PRI1,      // LED9
    output wire WARN_PRI2,      // LED8
    output wire CHIME,          // LED7
    output wire SEAT_WARN,      // LED6
    output wire DOOR_WARN,      // LED5
    output wire HOOD_WARN,      // LED4
    output wire TRUNK_WARN,     // LED3
    output wire BAT_WARN,       // LED2
    output wire AIRBAG_WARN,    // LED1
    output wire TEMP_WARN       // LED0
    );
    
    //Seatbelt & Occupancy: SEAT_WARN active if driver/passenger present but seatbelt not fastened
    assign SEAT_WARN = ((~DRIVER_SB)) | ( PASS_OCC & (~PASS_SB));
    
    //Door Logic: 
    assign DOOR_WARN = (~DRIVER_DOOR) & (~PARK | BRAKE);
    
    //Hood & Trunk 
    assign HOOD_WARN  = ~HOOD;
    assign TRUNK_WARN = ~TRUNK;
    
    //Car's condition 
    assign BAT_WARN    = ~BAT_OK;
    assign AIRBAG_WARN = ~AIRBAG_OK;
    assign TEMP_WARN   = ~TEMP_OK;
    
    //Start Engine: key, battery OK, hood closed, and either seatbelt or service override. Additionally if the car is in park the car can turn 
    assign START_PERMIT = (KEY) & (BAT_OK) & (PARK | PBRK); //(DRIVER_SB | SRV)
    
    //Chime
    //Highest-priority warning goes to WARN_PRI1 (Think of it like the chime constantly going off), next to WARN_PRI2 (Think of it like the light is just on) 
    wire Chime_ring = SEAT_WARN | DOOR_WARN | HOOD_WARN | TRUNK_WARN;
    wire WarningLights_on = BAT_WARN | AIRBAG_WARN | TEMP_WARN;
   
    assign WARN_PRI1 = Chime_ring; 
    assign WARN_PRI2 = WarningLights_on;      
    assign CHIME = Chime_ring & (~SRV);
endmodule
