package test_pkg;

import uvm_pkg::*;

`include "uvm_macros.svh"

`include "i2c_xtn.sv"
//`include "i2c_seqs.sv"
`include "i2c_base_sequence.sv"
`include "i2c_reset_sequence.sv"
`include "i2c_write_sequence.sv"
`include "i2c_read.sv"
`include "i2c_write_read.sv"
`include "env_config.sv"
`include "i2c_sequencer.sv"
`include "i2c_driver.sv"
`include "i2c_monitor.sv"
`include "i2c_agent.sv"

`include "spi_transaction.sv"
`include "spi_sequencer.sv"
`include "spi_base_sequence.sv"
`include "spi_seq1.sv"
`include "spi_seq2.sv"
`include "spi_seq5.sv"
`include "spi_driver.sv"
`include "spi_monitor.sv"
`include "spi_agent.sv"

`include "soc_virtual_sequencer.sv"
`include "soc_virtual_sequences.sv"

`include "spi_scoreboard.sv"	
`include "i2c_scoreboard.sv"
`include "spi_cov.sv"

`include "env.sv"

`include "test.sv"


endpackage
