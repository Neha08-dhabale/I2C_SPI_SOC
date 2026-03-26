module spi_assertions (
    input logic clk,
    input logic rst,
    input logic sclk,
    input logic cs,
    input logic mosi,
    input logic newd,
    input logic [1:0] state // Mapping to your state_type
);

       		 // 1. CS must be low during data transfer
   		 // Logic: If state is 'send' (2'b10), cs must be 0.

       property p_cs_low_during_send;
        @(posedge clk) (state == 2'b10) |-> (cs == 1'b0);
    endproperty
    assert_cs_low: assert property(p_cs_low_during_send)
                   else $error("SVA Error: CS went HIGH during SEND state!");

      		 // 2. No SCLK in reset condition
   		 // Logic: While rst is active, sclk must remain at its reset value (0).
  
    property p_no_sclk_in_reset;
        @(posedge clk) $fell(rst) |-> (sclk == 1'b0);
    endproperty
    assert_no_sclk_reset: assert property(p_no_sclk_in_reset)
                          else $error("SVA Error: SCLK toggled while RST was active!");

   		    // 3. Correct number of clk cycles per transfer
   		 // Logic: From the moment CS falls until it rises, 
   		 // should have exactly 12 posedges of SCLK.
      
	property p_twelve_bit_transfer;
    		@(posedge sclk) 
   	 $fell(cs) |-> (cs == 0)[*13] ##1 $rose(cs);
	endproperty

	assert_12_bits: assert property(p_twelve_bit_transfer)
                else $error("SVA Error: CS was not low for exactly 12 bits!");
	

property p_newd_starts_transfer;
    @(posedge sclk) disable iff (rst)
    (state == 2'b00 && newd == 1'b1) |=> (state == 2'b10);
endproperty

assert_newd_trigger: assert property(p_newd_starts_transfer)
                     else $error("SVA Error: newd=1 failed to trigger SEND state!");



   
		    // 4. Reset to Idle check 
 /*     
 property p_reset_to_idle;
        @(posedge clk) rst |=> (state == 2'b00);
    endproperty
    assert_reset_idle: assert property(p_reset_to_idle)
                       else $error("SVA Error: System did not return to IDLE state on reset!");

*/

endmodule
