class spi_seq1 extends spi_sequence ;
`uvm_object_utils(spi_seq1)

function new(string name = "spi_seq1");
	super.new(name);
  endfunction

  virtual task body();
	spi_transaction tx;

	repeat(2) begin
	  tx = spi_transaction::type_id::create("tx");
	  start_item(tx);

	//assert(xtn.randomize() with {soft din inside {[12'h000 : 12'h320]};});


	assert(tx.randomize() with {din inside {[12'h000 : 12'h320]};});
		`uvm_info("DEBUG IN SEQS1", $sformatf("RANDOMIZED THE DATA: din = 12'd%0d", tx.din), UVM_NONE)	
	  
		`uvm_info(get_type_name(), $sformatf("generated din = %0d", tx.din), UVM_LOW)
	 
	  finish_item(tx);
	end
  endtask
endclass

