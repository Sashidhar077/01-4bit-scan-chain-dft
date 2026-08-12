`timescale 1ns/1ps

module tb_scan_chain_4bit;

    reg        clk;
    reg        reset;
    reg        scan_enable;
    reg        scan_in;
    reg  [3:0] data_in;

    wire       scan_out;
    wire [3:0] q;

    // DUT = Design Under Test
    scan_chain_4bit DUT (
        .clk(clk),
        .reset(reset),
        .scan_enable(scan_enable),
        .scan_in(scan_in),
        .data_in(data_in),
        .scan_out(scan_out),
        .q(q)
    );

    // Clock
    always #5 clk = ~clk;

    initial begin

       $dumpfile("waveforms/scan_chain.vcd");
       $dumpvars(0, tb_scan_chain_4bit);
        // Initial values
        clk = 0;
        reset = 1;
        scan_enable = 0;
        scan_in = 0;
        data_in = 4'b0000;

        // Reset
        #10;
        reset = 0;

        // FUNCTIONAL MODE

        $display("===== FUNCTIONAL MODE =====");

        scan_enable = 0;
        data_in = 4'b1010;

        #10;

        $display("Data = %b, Q = %b", data_in, q);

        // SCAN MODE
      

        $display("===== SCAN MODE =====");

        scan_enable = 1;

        // Shift 1
        scan_in = 1;
        #10;
        $display("Scan In = %b | Q = %b | Scan Out = %b",
                 scan_in, q, scan_out);

        // Shift 0
        scan_in = 0;
        #10;
        $display("Scan In = %b | Q = %b | Scan Out = %b",
                 scan_in, q, scan_out);

        // Shift 1
        scan_in = 1;
        #10;
        $display("Scan In = %b | Q = %b | Scan Out = %b",
                 scan_in, q, scan_out);

        // Shift 1
        scan_in = 1;
        #10;
        $display("Scan In = %b | Q = %b | Scan Out = %b",
                 scan_in, q, scan_out);

        
        // BACK TO FUNCTIONAL MODE
    

        $display("===== FUNCTIONAL MODE AGAIN =====");

        scan_enable = 0;
        data_in = 4'b1100;

        #10;

        $display("Data = %b, Q = %b", data_in, q);

        #10;

        $finish;

    end

endmodule