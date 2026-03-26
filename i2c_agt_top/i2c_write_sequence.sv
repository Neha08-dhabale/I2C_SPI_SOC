
class i2c_seqs extends i2c_seqs_base;

i2c_xtn xtn;
int temp=128;

`uvm_object_utils(i2c_seqs)

function new(string name ="i2c_seqs");
	super.new(name);
endfunction


task pre_body();
	xtn=i2c_xtn::type_id::create("xtn");
endtask

virtual task body();
	`uvm_info("SEQ", "=== SEQUENCE BODY STARTED ===", UVM_LOW) 	
	//	xtn=i2c_xtn::type_id::create("xtn");
		for(int i=0;i<temp;i++)
		begin
	
 `uvm_info("SEQ", $sformatf("Starting xtn %0h", i), UVM_LOW)
			start_item(xtn);
			assert(xtn.randomize() with {wr==1 ;});
			`uvm_info("DEBUB IN SEQS",$sformatf("RANDOMIZED THE DATA"),UVM_NONE)

			finish_item(xtn);
		end

endtask

endclass


