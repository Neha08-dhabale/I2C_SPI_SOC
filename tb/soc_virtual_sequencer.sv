class soc_virtual_sequencer extends uvm_sequencer#(uvm_sequence_item);
	`uvm_component_utils(soc_virtual_sequencer)

i2c_sequencer seqrh;
spi_sequencer seqr;

env_config ecfg;

function new(string name="soc_virtual_sequencer",uvm_component parent);
	super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
	super.build_phase(phase);

	 if(!uvm_config_db #(env_config)::get(this,"","env_config",ecfg))
		`uvm_fatal("CONFIG","cannot get() m_cfg from uvm_config_db. Have you set() it?")
endfunction
endclass

