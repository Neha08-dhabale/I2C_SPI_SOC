class env_config extends uvm_object;

bit has_i2c_agent=1;
bit has_spi_agent=1;


bit has_scoreboard=1;
bit has_functional_coverage=1;

`uvm_object_utils(env_config)

function new(string name="env_config");
	super.new(name);
endfunction

endclass


