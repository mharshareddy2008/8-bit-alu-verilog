`timescale 1ns / 1ps

module tb_alu_8_bit;

    // Inputs to the ALU (declared as reg so we can drive them in initial block)
    reg  [7:0] a;
    reg  [7:0] b;
    reg  [2:0] sel;

    // Outputs from the ALU (declared as wire)
    wire [7:0] result;
    wire       zero;
    wire       carry_out;
    wire       negative;

    // Instantiate the Device Under Test (DUT)
    alu_8_bit dut (
        .a(a),
        .b(b),
        .sel(sel),
        .result(result),
        .zero(zero),
        .carry_out(carry_out),
        .negative(negative)
    );

    integer i;

    initial begin
        // Optional: Dump waveforms for GTKWave
        $dumpfile("alu_8_bit.vcd");
        $dumpvars(0, tb_alu_8_bit);

        // Print header and automatically display changes
        $display("Time  | sel |    a    |    b    |  result | C | Z | N");
        $display("-----------------------------------------------------");
        $monitor("%4t  | %b | %3d(%b) | %3d(%b) | %3d(%b) | %b | %b | %b",
                 $time, sel, a, a, b, b, result, result, carry_out, zero, negative);

        // Test 1: Sweep through all 8 operations with a = 10, b = 5
        a = 8'd10;
        b = 8'd5;
        for (i = 0; i < 8; i = i + 1) begin
            sel = i[2:0];
            #10;
        end

        // Test 2: Carry-out check (255 + 1 = 0 with carry_out = 1, zero = 1)
        a   = 8'd255;
        b   = 8'd1;
        sel = 3'b000;
        #10;

        // Test 3: Zero flag check (15 - 15 = 0 with zero = 1)
        a   = 8'd15;
        b   = 8'd15;
        sel = 3'b001;
        #10;

        // Test 4: Negative flag check (5 - 10 = -5 in two's complement, MSB = 1)
        a   = 8'd5;
        b   = 8'd10;
        sel = 3'b001;
        #10;

        $display("Simulation finished.");
        $finish;
    end

endmodule
