`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2026 05:07:32 AM
// Design Name: 
// Module Name: TextDisplayInterface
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


module TextDisplayInterface
#(parameter CLOCK_FREQUENCY = 100000000,
  parameter LCD_ADDRESS = 7'h27,
  parameter BACKLIGHT_ENABLE = 1)
( input wire clk,
  input wire reset,
  input wire Start,
  input wire Initialize,
  input wire RS,
  input wire [7:0] DataIn,
  input wire I2CBusy,
  input wire I2CDone,
  input wire I2CAcknowledgeError,
  output reg I2CStart,
  output wire [6:0] I2CSlaveAddress,
  output reg [7:0] I2CData,
  output reg Busy,
  output reg Done,
  output reg Error);

      localparam [7:0] LCD_FUNCTION_SET = 8'b00101000;  // h'28
      localparam [7:0] LCD_DISPLAY_OFF = 8'b00001000;   // h'08
      localparam [7:0] LCD_CLEAR_DISPLAY = 8'b00000001; // h'01
      localparam [7:0] LCD_ENTRY_MODE = 8'b00000110;    // h'06
      localparam [7:0] LCD_DISPLAY_ON = 8'b00001100;    // h'0C

      localparam integer POWER_ON_DELAY = CLOCK_FREQUENCY / 50;
      localparam integer FIRST_WAKEUP_DELAY = CLOCK_FREQUENCY / 200;
      localparam integer SECOND_WAKEUP_DELAY = CLOCK_FREQUENCY / 10000;
      localparam integer SHORT_DELAY = CLOCK_FREQUENCY / 20000;
      localparam integer CLEAR_DELAY = CLOCK_FREQUENCY / 500;
      localparam integer DELAY_WIDTH = (POWER_ON_DELAY > 1) ? $clog2(POWER_ON_DELAY + 1) : 1;

      localparam [3:0] STATE_IDLE = 4'b0000;
      localparam [3:0] STATE_PREPARE = 4'b0001;
      localparam [3:0] STATE_SEND = 4'b0010;
      localparam [3:0] STATE_WAIT_BUSY = 4'b0011;
      localparam [3:0] STATE_WAIT_DONE = 4'b0100;
      localparam [3:0] STATE_DELAY = 4'b0101;
      localparam [3:0] STATE_NEXT = 4'b0110;
      localparam [3:0] STATE_COMPLETE = 4'b0111;
      localparam [3:0] STATE_ERROR = 4'b1000;

      localparam [1:0] PHASE_ENABLE_HIGH = 2'b00;
      localparam [1:0] PHASE_ENABLE_LOW = 2'b01;

      reg [3:0] CurrentState;

      reg [7:0] CommandRegister;
      reg CommandRS;

      reg [3:0] NibbleRegister;
      reg [1:0] TransferPhase;

      reg [3:0] InitializationStep;
      reg InitializationActive;

      reg [DELAY_WIDTH - 1:0] DelayCounter;
      reg [DELAY_WIDTH - 1:0] DelayTarget;

      reg LowerNibblePending;

      wire BacklightBit;

      assign I2CSlaveAddress = LCD_ADDRESS;

      assign BacklightBit = (BACKLIGHT_ENABLE != 0) ? 1'b1 : 1'b0;

      always @(posedge clk) begin
        if (reset) begin
            CurrentState <= STATE_IDLE;
            CommandRegister <= 8'b00000000;
            CommandRS <= 1'b0;
            NibbleRegister <= 4'b0000;
            TransferPhase <= PHASE_ENABLE_HIGH;
            InitializationStep <= 4'b0000;
            InitializationActive <= 1'b0;
            DelayCounter <= {DELAY_WIDTH{1'b0}};
            DelayTarget <= {DELAY_WIDTH{1'b0}};
            LowerNibblePending <= 1'b0;
            I2CStart <= 1'b0;
            I2CData <= 8'b00000000;
            Busy <= 1'b0;
            Done <= 1'b0;
            Error <= 1'b0;
        end
        else
        begin
            I2CStart <= 1'b0;
            Done <= 1'b0;

            case (CurrentState)
                STATE_IDLE: begin
                    Busy <= 1'b0;
                    if (Start) begin
                        Busy <= 1'b1;
                        Error <= 1'b0;
                        InitializationActive <= Initialize;
                        InitializationStep <= 4'b0000;
                        CommandRegister <= DataIn;
                        CommandRS <= RS;
                        TransferPhase <= PHASE_ENABLE_HIGH;
                        LowerNibblePending <= 1'b0;
                        DelayCounter <= {DELAY_WIDTH{1'b0}};
                        if (Initialize) begin
                            DelayTarget <= POWER_ON_DELAY;
                            CurrentState <= STATE_DELAY;
                        end
                        else
                        begin
                            NibbleRegister <= DataIn[7:4];
                            LowerNibblePending <= 1'b1;
                            CurrentState <= STATE_PREPARE;
                        end
                    end
                end

                STATE_PREPARE: begin
                    I2CData <= {NibbleRegister, BacklightBit, (TransferPhase == PHASE_ENABLE_HIGH), 1'b0, CommandRS};
                    CurrentState <= STATE_SEND;
                end

                STATE_SEND: begin
                    if (!I2CBusy) begin
                        I2CStart <= 1'b1;
                        CurrentState <= STATE_WAIT_BUSY;
                    end
                end

                STATE_WAIT_BUSY: begin
                    if (I2CBusy) begin
                        CurrentState <= STATE_WAIT_DONE;
                    end
                end

                STATE_WAIT_DONE: begin
                    if (I2CDone) begin
                        if (I2CAcknowledgeError) begin
                            Error <= 1'b1;
                            CurrentState <= STATE_ERROR;
                        end
                        else
                        begin
                            CurrentState <= STATE_NEXT;
                        end
                    end
                end

                STATE_NEXT: begin
                    if (TransferPhase == PHASE_ENABLE_HIGH) begin
                        TransferPhase <= PHASE_ENABLE_LOW;
                        CurrentState <= STATE_PREPARE;
                    end
                    else
                    begin
                        TransferPhase <= PHASE_ENABLE_HIGH;
                        if (LowerNibblePending) begin
                            NibbleRegister <= CommandRegister[3:0];
                            LowerNibblePending <= 1'b0;
                            CurrentState <= STATE_PREPARE;
                        end
                        else
                        begin
                            DelayCounter <= {DELAY_WIDTH{1'b0}};
                            if (InitializationActive) begin
                                case (InitializationStep)
                                    4'b0001: begin
                                        DelayTarget <= FIRST_WAKEUP_DELAY;
                                    end

                                    4'b0010: begin
                                        DelayTarget <= SECOND_WAKEUP_DELAY;
                                    end

                                    4'b0111: begin
                                        DelayTarget <= CLEAR_DELAY;
                                    end

                                    default: begin
                                        DelayTarget <= SHORT_DELAY;
                                    end
                                endcase
                            end
                            else
                                if (!CommandRS && CommandRegister == LCD_CLEAR_DISPLAY) begin
                                    DelayTarget <= CLEAR_DELAY;
                                end
                                else
                                begin
                                    DelayTarget <= SHORT_DELAY;
                                end
                            CurrentState <= STATE_DELAY;
                        end
                    end
                end

                STATE_DELAY: begin
                    if (DelayCounter >= DelayTarget - 1'b1) begin
                        DelayCounter <= {DELAY_WIDTH{1'b0}};
                        if (InitializationActive) begin
                            case (InitializationStep)
                                4'b0000: begin
                                    CommandRS <= 1'b0;
                                    NibbleRegister <= 4'b0011;
                                    LowerNibblePending <= 1'b0;
                                    InitializationStep <= 4'b0001;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b0001: begin
                                    NibbleRegister <= 4'b0011;
                                    LowerNibblePending <= 1'b0;
                                    InitializationStep <= 4'b0010;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b0010: begin
                                    NibbleRegister <= 4'b0011;
                                    LowerNibblePending <= 1'b0;
                                    InitializationStep <= 4'b0011;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b0011: begin
                                    NibbleRegister <= 4'b0010;
                                    LowerNibblePending <= 1'b0;
                                    InitializationStep <= 4'b0100;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b0100: begin
                                    CommandRegister <= LCD_FUNCTION_SET;
                                    NibbleRegister <= LCD_FUNCTION_SET[7:4];
                                    LowerNibblePending <= 1'b1;
                                    InitializationStep <= 4'b0101;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b0101: begin
                                    CommandRegister <= LCD_DISPLAY_OFF;
                                    NibbleRegister <= LCD_DISPLAY_OFF[7:4];
                                    LowerNibblePending <= 1'b1;
                                    InitializationStep <= 4'b0110;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b0110: begin
                                    CommandRegister <= LCD_CLEAR_DISPLAY;
                                    NibbleRegister <= LCD_CLEAR_DISPLAY[7:4];
                                    LowerNibblePending <= 1'b1;
                                    InitializationStep <= 4'b0111;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b0111: begin
                                    CommandRegister <= LCD_ENTRY_MODE;
                                    NibbleRegister <= LCD_ENTRY_MODE[7:4];
                                    LowerNibblePending <= 1'b1;
                                    InitializationStep <= 4'b1000;
                                    CurrentState <= STATE_PREPARE;
                                end

                                4'b1000: begin
                                    CommandRegister <= LCD_DISPLAY_ON;
                                    NibbleRegister <= LCD_DISPLAY_ON[7:4];
                                    LowerNibblePending <= 1'b1;
                                    InitializationStep <= 4'b1001;
                                    CurrentState <= STATE_PREPARE;
                                end

                                default: begin
                                    InitializationActive <= 1'b0;
                                    CurrentState <= STATE_COMPLETE;
                                end
                            endcase
                        end
                        else
                        begin
                            CurrentState <= STATE_COMPLETE;
                        end
                    end
                    else
                    begin
                        DelayCounter <= DelayCounter + 1'b1;
                    end
                end

                STATE_COMPLETE: begin
                    Busy <= 1'b0;
                    Done <= 1'b1;
                    CurrentState <= STATE_IDLE;
                end

                STATE_ERROR: begin
                    Busy <= 1'b0;
                    Done <= 1'b1;
                    CurrentState <= STATE_IDLE;
                end

                default: begin
                    CurrentState <= STATE_IDLE;
                end
            endcase
        end
      end
endmodule