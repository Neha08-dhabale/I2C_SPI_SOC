`ifndef SPI_COV
`define SPI_COV

class spi_cov extends uvm_subscriber #(spi_transaction);
  `uvm_component_utils(spi_cov)

  // Data variables to sample
  logic [11:0] din;
  logic        newd;
  logic        rst;
 logic 		cs;

  covergroup spi_cg;
    option.per_instance = 1;

    // 1. Fixed DIN (Added a 'default' bin to catch anything outside your ranges)
    cp_din: coverpoint din {
      bins low_range  = {[12'h000 : 12'h320]};
      bins mid_range  = {[12'h321 : 12'h7D0]};
      bins high_range = {[12'h7D1 : 12'hFFF]}; 
    }
/*
    // 2. Fixed NEWD: Use individual bins to see exactly what is missing
    cp_newd: coverpoint newd {
      bins idle         = {0};
      bins active       = {1};
      bins pos_edge     = (0 => 1);
      bins neg_edge     = (1 => 0);
    }
*/
    // 3. Fixed RST: Use explicit casting to bit to avoid "non-integral" errors
    cp_rst: coverpoint bit'(rst) {
      bins rst_active   = {1}; 
      bins rst_inactive = {0};
    }
  endgroup

  function new(string name = "spi_cov", uvm_component parent);
    super.new(name, parent);
    spi_cg = new();
  endfunction

  // The write method called by the monitor's analysis port
  virtual function void write(spi_transaction t);
    this.din  = t.din;
    this.newd = t.newd;
    this.rst  = t.rst;
    spi_cg.sample();
  endfunction

endclass

`endif
