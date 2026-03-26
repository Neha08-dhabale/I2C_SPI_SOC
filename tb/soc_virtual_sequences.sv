class soc_vbase_seq extends uvm_sequence #(uvm_sequence_item);
	`uvm_object_utils(soc_vbase_seq)

i2c_sequencer seqrh;
spi_sequencer seqr;

//soc_virtual_sequencer vsqrh;
`uvm_declare_p_sequencer(soc_virtual_sequencer)
//i2c_reset seq_rst;
i2c_seqs seqh;
spi_sequence seq;
spi_seq1 seq1;

env_config ecfg;

function new(string name="soc_vbase_seq");
	super.new(name);
endfunction

task body();

if(!uvm_config_db #(env_config)::get(null, get_full_name(), "env_config", ecfg))
	`uvm_fatal("CONFIG", "cannot get() ecfg from uvm_config_db. have you set() it?")

/*
  assert($cast(vsqrh,m_sequencer)) else begin
    `uvm_error("BODY", "Error in $cast of virtual sequencer")
  end
*/
seqrh=p_sequencer.seqrh;
seqr=p_sequencer.seqr;


endtask
endclass


class my_vseqs extends soc_vbase_seq;

`uvm_object_utils(my_vseqs)
i2c_seqs seqh;
spi_sequence seq;

function new(string name="my_vseqs");
	super.new(name);
endfunction

task body();
	super.body();
	seqh=i2c_seqs::type_id::create("seqh");
	seq=spi_sequence::type_id::create("seq");

	`uvm_info("MY_VSEQ", "Starting I2C-SPI WRITE SEQUENCE", UVM_NONE)

	fork
	seqh.start(seqrh);
	seq.start(seqr);
	join

	`uvm_info("VSEQ", "I2C-SPI WRITE sequence finished!", UVM_NONE)

endtask

endclass


/*
class spi_vsequence extends soc_vbase_seq;

`uvm_object_utils(spi_vsequence)
spi_sequence seq;


function new(string name="spi_vsequence");
	super.new(name);
endfunction

task body();
	super.body();
	`uvm_info("SPI_VSEQ", "Starting SPI WRITE sequence", UVM_NONE)
	
		`uvm_info("VSEQ", "SPI WRITE sequence finished!", UVM_NONE)
	endtask

endclass
*/

class my_vsequence1 extends soc_vbase_seq;

`uvm_object_utils(my_vsequence1)
spi_seq1 seq1;
seq_read seqh1;

function new(string name="my_vsequence1");
	super.new(name);
endfunction

task body();
	super.body();
	seq1=spi_seq1::type_id::create("seq1");
	seqh1=seq_read::type_id::create("seqh1");
	`uvm_info("SPI_VSEQ1", "Starting SPI LOW RANGE & I2C READ sequence", UVM_NONE)
		fork
		seq1.start(seqr);
		seqh1.start(seqrh);
		join
`uvm_info("VSEQ1", "SPI LOW RANGE & I2C READ sequence finished!", UVM_NONE)
	endtask

endclass

class my_vsequence2 extends soc_vbase_seq;

`uvm_object_utils(my_vsequence2)
spi_seq2 seq2;
i2c_write_read_seqs seqh2;

function new(string name="my_vsequence2");
	super.new(name);
endfunction

task body();
	super.body();
	seq2=spi_seq2::type_id::create("seq2");
	seqh2=i2c_write_read_seqs::type_id::create("seqh2");
	`uvm_info("SPI_VSEQ2", "Starting SPI MID RANGE & I2C WRITE/READ sequence", UVM_NONE)
	fork
		seq2.start(seqr);
		seqh2.start(seqrh);
	join

`uvm_info("VSEQ2", "SPI MID RANGE & I2C WRITE/READ sequence finished!", UVM_NONE)
	endtask

endclass

class my_vsequence3 extends soc_vbase_seq;

`uvm_object_utils(my_vsequence3)
i2c_seqs seqh;
seq_read seqh1;


function new(string name="my_vsequence3");
	super.new(name);
endfunction

task body();
	super.body();
	seqh=i2c_seqs::type_id::create("seqh");
	seqh1=seq_read::type_id::create("seqh1");
	`uvm_info("SPI_VSEQ1", "Starting I2C WRITE & I2C READ sequence", UVM_NONE)
		fork
			begin
		seqh.start(seqrh);
			end
			begin
		seqh1.start(seqrh);
			end
		join
`uvm_info("VSEQ3", "I2C WRITE & I2C READ sequence finished!", UVM_NONE)
	endtask

endclass



class spi_vsequence5 extends soc_vbase_seq;

`uvm_object_utils(spi_vsequence5)
spi_seq5 seq5;


function new(string name="spi_vsequence5");
	super.new(name);
endfunction

task body();
	super.body();
	seq5=spi_seq5::type_id::create("seq5");
	`uvm_info("SPI_VSEQ5", "Starting SPI MAX RANGE sequence", UVM_NONE)
	
		seq5.start(seqr);
`uvm_info("VSEQ5", "SPI MAX RANGE sequence finished!", UVM_NONE)
	endtask

endclass



