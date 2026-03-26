class spi_seq5 extends spi_sequence;
`uvm_object_utils(spi_seq5)

function new(string name = "spi_seq5");
	super.new(name);
  endfunction

  virtual task body();
	spi_transaction tx;

	repeat(2) begin
	  tx = spi_transaction::type_id::create("tx");
	  start_item(tx);

	//assert(tx.randomize() with {din inside {[12'h7D1 : 12'hDAC]};});


	assert(tx.randomize() with {din inside {[12'h7D1 : 12'hDAC]};});
		`uvm_info("DEBUG IN SEQS5 FOR MAX RANGE", $sformatf("RANDOMIZED THE DATA: din = 12'd%0d", tx.din), UVM_NONE)	
	  
		`uvm_info(get_type_name(), $sformatf("generated din = %0d", tx.din), UVM_LOW)
	 
	  finish_item(tx);
	end
  endtask
endclass

