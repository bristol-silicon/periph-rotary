/*
 * Copyright (c) 2026 Bristol Silicon Society
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tqvp_briss_rotary (
    input         clk,          // Clock - BriSS runs at 24 MHz (one tick = ~41.7 ns).
    input         rst_n,        // Reset_n - low to reset.

    input  [7:0]  ui_in,        // The input PMOD, always available.  Note that ui_in[7] is normally used for UART RX.
                                // The inputs are synchronized to the clock, note this will introduce 2 cycles of delay on the inputs.

    output [7:0]  uo_out,       // The output PMOD.  Each wire is only connected if this peripheral is selected.
                                // Note that uo_out[0] is normally used for UART TX.

    input [3:0]   address,      // Address within this peripheral's address space

    input         data_write,   // Data write request from the TinyQV core.
    input [7:0]   data_in,      // Data in to the peripheral, valid when data_write is high.
    
    output [7:0]  data_out      // Data out from the peripheral, set this in accordance with the supplied address
);

    // =====================================================================
    // EXAMPLE CODE: a small working demo, so the tests pass on day one.
    // When you start your own design, DELETE everything from here down to
    // (but not including) `endmodule`, then write your design in its place.
    // This is a BYTE peripheral: up to 16 registers (address 0x0-0xF),
    // 8 bits each, no interrupt. See:
    // https://bristol-silicon.github.io/briss-docs/how-peripherals-work.html#byte-peripherals
    // =====================================================================

    // Example: Implement an 8-bit read/write register at address 0
    reg [7:0] example_data;
    always @(posedge clk) begin
        if (!rst_n) begin
            example_data <= 0;
        end else begin
            if (address == 4'h0) begin
                if (data_write) example_data <= data_in;
            end
        end
    end

    // All output pins must be assigned. If not used, assign to 0.
    assign uo_out  = ui_in + example_data;  // Example: uo_out is the sum of ui_in and the example register

    // Address 0 reads the example data register.  
    // Address 1 reads ui_in
    // All other addresses read 0.
    assign data_out = (address == 4'h0) ? example_data :
                      (address == 4'h1) ? ui_in :
                      8'h0;    

endmodule
