/**
 * Testbench for 8-bit Pipelined ALU
 * 
 * PipeCore-GDS Project
 * Person A: Nandhika
 * 
 * This testbench verifies all 8 ALU operations by applying test vectors
 * and checking outputs. It generates a VCD file for waveform viewing.
 * 
 * How to run:
 *   iverilog -o sim rtl/alu_pipeline.v rtl/alu_tb.v
 *   vvp sim
 *   gtkwave dump.vcd
 */

`timescale 1ns / 1ps

module alu_tb;

    // ==========================================
    // Testbench Signals
    // ==========================================
    reg         clk;
    reg         rst;
    reg  [7:0]  a;
    reg  [7:0]  b;
    reg  [2:0]  opcode;
    wire [7:0]  result;
    wire        valid;

    // Test tracking
    integer test_count;
    integer pass_count;
    integer fail_count;

    // ALU operation names (for display)
    reg [32*8-1:0] op_name;

    // ==========================================
    // Instantiate the Device Under Test (DUT)
    // ==========================================
    alu_pipeline dut (
        .clk     (clk),
        .rst     (rst),
        .a       (a),
        .b       (b),
        .opcode  (opcode),
        .result  (result),
        .valid   (valid)
    );

    // ==========================================
    // Clock Generation (10ns period = 100MHz)
    // ==========================================
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // ==========================================
    // Waveform Dump (for GTKWave)
    // ==========================================
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, alu_tb);
    end

    // ==========================================
    // Task: Apply one test vector
    // ==========================================
    task apply_test;
        input [7:0]  test_a;
        input [7:0]  test_b;
        input [2:0]  test_opcode;
        input [7:0]  expected;
        input [32*8-1:0] name;
        begin
            // Apply inputs
            a = test_a;
            b = test_b;
            opcode = test_opcode;
            op_name = name;

            // Wait for Stage 1 (inputs registered)
            @(posedge clk);
            #1;  // Small delay after clock edge

            // Wait for Stage 2 (result computed and registered)
            @(posedge clk);
            #1;  // Small delay to let signals settle

            // Check result
            test_count = test_count + 1;
            if (result === expected && valid === 1'b1) begin
                $display("[PASS] Test %0d: %s | a=%h, b=%h | result=%h (expected %h)",
                         test_count, op_name, test_a, test_b, result, expected);
                pass_count = pass_count + 1;
            end else begin
                $display("[FAIL] Test %0d: %s | a=%h, b=%h | result=%h (expected %h) | valid=%b",
                         test_count, op_name, test_a, test_b, result, expected, valid);
                fail_count = fail_count + 1;
            end
        end
    endtask

    // ==========================================
    // Main Test Sequence
    // ==========================================
    initial begin
        // Initialize
        test_count = 0;
        pass_count = 0;
        fail_count = 0;
        a = 0;
        b = 0;
        opcode = 0;

        // Reset sequence
        $display("========================================");
        $display("PipeCore-GDS: 8-bit Pipelined ALU Test");
        $display("========================================");
        $display("");
        $display("Applying reset...");
        rst = 1;
        #20;  // Hold reset for 2 clock cycles
        rst = 0;
        #10;  // Wait one more cycle before starting tests

        $display("");
        $display("Starting ALU operation tests...");
        $display("----------------------------------------");

        // ======================================
        // Test OP_ADD (000): a + b
        // ======================================
        apply_test(8'h05, 8'h03, 3'b000, 8'h08, "ADD");
        apply_test(8'hFF, 8'h01, 3'b000, 8'h00, "ADD (overflow)");
        apply_test(8'h00, 8'h00, 3'b000, 8'h00, "ADD (zero)");
        apply_test(8'h7F, 8'h01, 3'b000, 8'h80, "ADD (boundary)");

        // ======================================
        // Test OP_SUB (001): a - b
        // ======================================
        apply_test(8'h08, 8'h03, 3'b001, 8'h05, "SUB");
        apply_test(8'h00, 8'h01, 3'b001, 8'hFF, "SUB (underflow)");
        apply_test(8'hFF, 8'hFF, 3'b001, 8'h00, "SUB (equal)");

        // ======================================
        // Test OP_AND (010): a & b
        // ======================================
        apply_test(8'hFF, 8'h0F, 3'b010, 8'h0F, "AND");
        apply_test(8'hAA, 8'h55, 3'b010, 8'h00, "AND (no overlap)");
        apply_test(8'hFF, 8'hFF, 3'b010, 8'hFF, "AND (all bits)");

        // ======================================
        // Test OP_OR (011): a | b
        // ======================================
        apply_test(8'hF0, 8'h0F, 3'b011, 8'hFF, "OR");
        apply_test(8'h00, 8'h00, 3'b011, 8'h00, "OR (zeros)");
        apply_test(8'hAA, 8'h55, 3'b011, 8'hFF, "OR (complement)");

        // ======================================
        // Test OP_XOR (100): a ^ b
        // ======================================
        apply_test(8'hFF, 8'hFF, 3'b100, 8'h00, "XOR (same)");
        apply_test(8'hFF, 8'h00, 3'b100, 8'hFF, "XOR (all)");
        apply_test(8'hA5, 8'h5A, 3'b100, 8'hFF, "XOR (pattern)");

        // ======================================
        // Test OP_NOT (101): ~a (b is ignored)
        // ======================================
        apply_test(8'hFF, 8'h00, 3'b101, 8'h00, "NOT");
        apply_test(8'h00, 8'hFF, 3'b101, 8'hFF, "NOT (zeros)");
        apply_test(8'hA5, 8'h00, 3'b101, 8'h5A, "NOT (pattern)");

        // ======================================
        // Test OP_SLL (110): a << 1
        // ======================================
        apply_test(8'h01, 8'h00, 3'b110, 8'h02, "SLL");
        apply_test(8'h80, 8'h00, 3'b110, 8'h00, "SLL (overflow)");
        apply_test(8'h55, 8'h00, 3'b110, 8'hAA, "SLL (pattern)");

        // ======================================
        // Test OP_SRL (111): a >> 1
        // ======================================
        apply_test(8'h02, 8'h00, 3'b111, 8'h01, "SRL");
        apply_test(8'h01, 8'h00, 3'b111, 8'h00, "SRL (underflow)");
        apply_test(8'hAA, 8'h00, 3'b111, 8'h55, "SRL (pattern)");

        // ======================================
        // Summary
        // ======================================
        #20;  // Wait a bit before summary
        $display("");
        $display("========================================");
        $display("TEST SUMMARY");
        $display("========================================");
        $display("Total tests: %0d", test_count);
        $display("Passed:      %0d", pass_count);
        $display("Failed:      %0d", fail_count);
        $display("========================================");

        if (fail_count == 0)
            $display("ALL TESTS PASSED! ✓");
        else
            $display("SOME TESTS FAILED! ✗");

        $display("");
        $display("Waveform saved to dump.vcd");
        $display("View with: gtkwave dump.vcd");
        $display("");

        #10;
        $finish;
    end

endmodule
