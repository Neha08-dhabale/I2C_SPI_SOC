`include "i2c_rtl.sv"
`include "spi_rtl.sv"

module soc_top (
  input  logic clk, rst_n,
  
  // I2C control
  input  logic wr,
  input  logic [6:0] addr,
  input  logic [7:0] din,
  output logic [7:0] datard,
  output logic i2c_done,
  
  // SPI control  
  input  logic newd,
  input  logic [11:0] spi_din,
  output logic [11:0] dout,
  output logic spi_done
);

  // Reset conversion (your modules expect active HIGH rst)
  //logic rst;
  //assign rst = ~rst_n;

 
  i2c_mem u_i2c_mem (
    .clk(clk),
    .rst(rst),
    .wr(wr),
    .addr(addr),
    .din(din),
    .datard(datard),
    .done(i2c_done)
  );

  top u_spi_top (
    .clk(clk),
    .rst(rst),
    .newd(newd),
    .din(spi_din),
    .dout(dout),
    .done(spi_done)
  );

endmodule

