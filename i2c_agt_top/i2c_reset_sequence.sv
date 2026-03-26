class i2c_reset extends i2c_seqs_base;
i2c_xtn xtn;

`uvm_object_utils(i2c_reset)

function new (string name = "i2c_reset");
    super.new(name);
endfunction

  task pre_body();
        xtn = i2c_xtn::type_id::create("xtn");
    endtask

    task body();
            start_item(xtn);
            void'(xtn.randomize() with {
                                  rst == 1;});
            finish_item(xtn);
    
    endtask

  endclass

