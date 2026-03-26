class seq_read extends i2c_seqs_base;
`uvm_object_utils(seq_read)
i2c_xtn xtn;
int temp=128;


function new(string name="seq_read");
super.new(name);
endfunction

task pre_body();
        xtn = i2c_xtn::type_id::create("xtn");
endtask

virtual task body();

      for(int i = 0; i < temp; i++) begin

            start_item(xtn);
            assert(xtn.randomize() with {
                                    rst == 0;
                                    wr == 0;});
	`uvm_info("DEBUB IN SEQS1",$sformatf("RANDOMIZED THE DATA"),UVM_NONE)

            finish_item(xtn);
        end

  endtask
endclass
