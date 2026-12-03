`timescale 1ns / 1ps

/**
 * 8-bit Pipelined ALU (2-stage pipeline)
 * 
 * PipeCore-GDS Project
 * Person A: Nandhika
 * 
 * This module implements a 2-stage pipelined ALU that performs 8 operations
 * on two 8-bit inputs. The pipeline increases throughput by allowing a new
 * operation to start every clock cycle once the pipeline is full.
 * 
 * Pipeline stages:
 *   Stage 1: Register inputs and opcode
 *   Stage 2: Compute result and register output
 */

module alu_pipeline (
    input  wire        clk,
    input  wire        rst,
    input  wire [7:0]  a,
    input  wire [7:0]  b,
    input  wire [2:0]  opcode,
    output reg  [7:0]  result,
    output reg         valid
);

    // Stage 1 registers - hold the inputs for one clock cycle
    reg [7:0]  a_reg;
    reg [7:0]  b_reg;
    reg [2:0]  opcode_reg;
    reg        valid_stage1;

    // ALU operation encoding
    localparam OP_ADD  = 3'b000;
    localparam OP_SUB  = 3'b001;
    localparam OP_AND  = 3'b010;
    localparam OP_OR   = 3'b011;
    localparam OP_XOR  = 3'b100;
    localparam OP_NOT  = 3'b101;
    localparam OP_SLL  = 3'b110;
    localparam OP_SRL  = 3'b111;

    // Intermediate result wire
    reg [7:0] alu_result;

    // ==========================================
    // Stage 1: Input Registration
    // ==========================================
    // On every clock edge, we "latch" (save) the inputs.
    // This means the ALU computation happens on the PREVIOUS cycle's inputs.
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a_reg        <= 8'b0;
            b_reg        <= 8'b0;
            opcode_reg   <= 3'b0;
            valid_stage1 <= 1'b0;
        end else begin
            a_reg        <= a;
            b_reg        <= b;
            opcode_reg   <= opcode;
            valid_stage1 <= 1'b1;  // Data is valid after first non-reset cycle
        end
    end

    // ==========================================
    // ALU Combinational Logic
    // ==========================================
    // This block computes the result based on the REGISTERED inputs
    // (from Stage 1), not the direct inputs. This is what makes it pipelined.
    always @(*) begin
        case (opcode_reg)
            OP_ADD:  alu_result = a_reg + b_reg;
            OP_SUB:  alu_result = a_reg - b_reg;
            OP_AND:  alu_result = a_reg & b_reg;
            OP_OR:   alu_result = a_reg | b_reg;
            OP_XOR:  alu_result = a_reg ^ b_reg;
            OP_NOT:  alu_result = ~a_reg;
            OP_SLL:  alu_result = a_reg << 1;
            OP_SRL:  alu_result = a_reg >> 1;
            default: alu_result = 8'b0;
        endcase
    end

    // ==========================================
    // Stage 2: Output Registration
    // ==========================================
    // Register the computed result before sending to output.
    // This completes the 2-stage pipeline.
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 8'b0;
            valid  <= 1'b0;
        end else begin
            result <= alu_result;
            valid  <= valid_stage1;
        end
    end

endmodule
