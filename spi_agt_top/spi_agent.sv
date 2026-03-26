class spi_agent extends uvm_agent;
	`uvm_component_utils(spi_agent)
  
  

  spi_driver drv;
  spi_monitor mon;
spi_sequencer seqr;
 function new(string name , uvm_component parent);
	super.new(name , parent);
 endfunction

 function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	`uvm_info(get_type_name(), "SPI AGENT Build phase", UVM_NONE)
	drv = spi_driver::type_id::create("drv",this);
	mon = spi_monitor::type_id::create("mon",this);
	seqr = spi_sequencer::type_id::create("seqr",this);
 endfunction

 function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	`uvm_info(get_type_name(),"SPI AGENT Connect phase", UVM_NONE)
	drv.seq_item_port.connect(seqr.seq_item_export);
	`uvm_info(get_type_name(), "Driver and sequencer connection is done",UVM_NONE)
 endfunction
endclass
