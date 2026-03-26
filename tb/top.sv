module tb_top();


import test_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh"
//i2c_if vif;


reg clk;

initial begin
	clk=0;
	vif.rst=1;
	#50;
	vif.rst=0;
end


initial begin 
    clk = 0 ;
    forever begin
    clk = #10ns ~clk ;
    end 
end 

i2c_if vif (clk);
spi_if spif (clk);

//soc_top DUV (.cif0(vif),.cif1(spif));

soc_top DUV (
        .clk      (clk),
        .rst_n    (rst_n),
        // I2C Pin Mapping
        .wr       (vif.wr),
        .addr     (vif.addr),
        .din      (vif.din),
        .datard   (vif.datard),
        .i2c_done (vif.done),
        // SPI Pin Mapping
        .newd     (spif.newd),
        .spi_din  (spif.din),
        .dout     (spif.dout),
        .spi_done (spif.done)
    );

bind spi_master spi_assertions u_spi_assert_bind (
        .clk   (clk),
        .rst   (rst),
        .sclk  (sclk),
        .cs    (cs),
        .mosi  (mosi),
        .newd  (newd),
        .state (state) // This binds directly to the internal state of spi_master
    );


initial begin
		//$dumpfile("dump.vcd");
	//	$dumpvars;	
		uvm_config_db#(virtual i2c_if)::set(null,"*","vif",vif);
		uvm_config_db#(virtual spi_if)::set(null,"*","spi_vif",spif);

		run_test();
	end
	i2c_mem DUT_I2C (.clk(clk),.rst(vif.rst),.wr(vif.wr),.addr(vif.addr),.din(vif.din),.datard(vif.datard),.done(vif.done));
	top DUT_SPI (.clk(clk),.rst(spif.rst),.newd(spif.newd),.din(spif.din),.dout(spif.dout),.done(spif.done));

endmodule
