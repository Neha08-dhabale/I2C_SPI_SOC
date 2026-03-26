class i2c_agent extends uvm_agent;
`uvm_component_utils(i2c_agent)

i2c_monitor monh;
i2c_driver drvh;
i2c_sequencer seqrh;

function new(string name="i2c_agent",uvm_component parent);
	super.new(name,parent);
endfunction


virtual function void build_phase(uvm_phase phase);

	super.build_phase(phase);

	drvh=i2c_driver::type_id::create("drvh",this);
	monh=i2c_monitor::type_id::create("monh",this);
	seqrh=i2c_sequencer::type_id::create("seqrh",this);
endfunction


virtual function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	`uvm_info("DEBUG", $sformatf("Hello from i2c agent connect phase"), UVM_NONE)
	drvh.seq_item_port.connect(seqrh.seq_item_export);
endfunction

endclass
