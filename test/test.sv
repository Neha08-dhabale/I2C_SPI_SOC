class test extends uvm_test;
`uvm_component_utils(test)

env envh;
env_config ecfg;
bit has_spi_agent=1;
bit has_i2c_agent=1;
bit has_scoreboard=1;

i2c_reset seq_rst;
i2c_seqs seqh;
spi_sequence seq;
//soc_vbase_seq v_seq;

function new(string name="test",uvm_component parent);
	super.new(name,parent);
endfunction


virtual function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	ecfg=env_config::type_id::create("ecfg",this);
	envh=env::type_id::create("env",this);

 	uvm_config_db#(env_config)::set(this,"*","env_config",ecfg);

			//	seq_rst=i2c_reset::type_id::create("seq_rst");
			//	seqh=i2c_seqs::type_id::create("seqh");
			//	seq = spi_sequence::type_id::create("seq");	

		
endfunction
		

function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    `uvm_info("TOPOLOGY", "=== UVM HIERARCHY ===", UVM_LOW)
    uvm_top.print_topology();  // Prints full tree
  endfunction
endclass

/*
class my_test extends test;
`uvm_component_utils(my_test)

//my_vseqs v_seq;

function new(string name="my_vseqs",uvm_component parent);
	super.new(name,parent);
endfunction

task run_phase(uvm_phase phase);
my_vseqs v_seq;
spi_vsequence spi_vseq;
spi_vsequence1 spi_vseq1;
spi_vsequence2 spi_vseq2;
spi_vsequence5 spi_vseq5;
`uvm_info("TEST", "=== RUN_PHASE STARTED ===", UVM_LOW)  
super.run_phase(phase);	
	phase.raise_objection(this,"TEST STARTED");
		 begin
				`uvm_info("TEST", "STARTING SEQUENCE...", UVM_NONE)
			//	seq_rst.start(envh.agnth.seqrh);
			//	seqh.start(envh.agnth.seqrh);
 			//	seq.start(envh.agent.sqr);
				fork
				`uvm_info("TEST", "STARTING VIRTUAL SEQUENCE...", UVM_NONE)	
					begin
						v_seq = my_vseqs::type_id::create("v_seq");
						v_seq.start(envh.vsqrh);
					end
					begin
						spi_vseq=spi_vsequence::type_id::create("spi_vseq");
						spi_vseq.start(envh.vsqrh);
					end
					begin
						spi_vseq1=spi_vsequence1::type_id::create("spi_vseq1");
						spi_vseq1.start(envh.vsqrh);
					end
					begin
						spi_vseq2=spi_vsequence2::type_id::create("spi_vseq2");
						spi_vseq2.start(envh.vsqrh);
					end
					begin
						spi_vseq5=spi_vsequence5::type_id::create("spi_vseq5");
						spi_vseq5.start(envh.vsqrh);
					end

				join
			//	#100ns;
			end
	 phase.phase_done.set_drain_time(this, 50ns);
	phase.drop_objection(this,"TEST FINISHED");
endtask
endclass
*/




class my_test extends test;
`uvm_component_utils(my_test)

//my_vseqs v_seq;

function new(string name="my_vseqs",uvm_component parent);
	super.new(name,parent);
endfunction

task run_phase(uvm_phase phase);
my_vseqs v_seq;
`uvm_info("TEST", "=== RUN_PHASE STARTED ===", UVM_LOW)  
super.run_phase(phase);	
	phase.raise_objection(this,"TEST STARTED");
		 begin
				`uvm_info("TEST", "STARTING SEQUENCE...", UVM_NONE)
			//	seq_rst.start(envh.agnth.seqrh);
			//	seqh.start(envh.agnth.seqrh);
 			//	seq.start(envh.agent.sqr);
				
				`uvm_info("TEST", "STARTING VIRTUAL SEQUENCE...", UVM_NONE)	
					begin
						v_seq = my_vseqs::type_id::create("v_seq");
						v_seq.start(envh.vsqrh);
					end
			//	#100ns;
			end
	 phase.phase_done.set_drain_time(this, 50ns);
	phase.drop_objection(this,"TEST FINISHED");
endtask
endclass


class my_test1 extends test;
`uvm_component_utils(my_test1)

//my_vseqs v_seq;

function new(string name="my_test1",uvm_component parent);
	super.new(name,parent);
endfunction

task run_phase(uvm_phase phase);
my_vsequence1 v_seq1;
`uvm_info("TEST1", "=== RUN_PHASE STARTED ===", UVM_LOW)  
super.run_phase(phase);	
	phase.raise_objection(this,"TEST STARTED");
		 begin
				`uvm_info("TEST", "STARTING SEQUENCE...", UVM_NONE)
			//	seq_rst.start(envh.agnth.seqrh);
			//	seqh.start(envh.agnth.seqrh);
 			//	seq.start(envh.agent.sqr);
				
				`uvm_info("TEST", "STARTING VIRTUAL SEQUENCE...", UVM_NONE)	
					begin
						v_seq1 = my_vsequence1::type_id::create("v_seq1");
						#50;
						v_seq1.start(envh.vsqrh);
					end
			//	#100ns;
			end
	 phase.phase_done.set_drain_time(this, 50ns);
	phase.drop_objection(this,"TEST FINISHED");
endtask
endclass

class my_test2 extends test;
`uvm_component_utils(my_test2)

//my_vseqs v_seq;

function new(string name="my_test2",uvm_component parent);
	super.new(name,parent);
endfunction

task run_phase(uvm_phase phase);
my_vsequence2 v_seq2;

`uvm_info("TEST2", "=== RUN_PHASE STARTED ===", UVM_LOW)  
super.run_phase(phase);	
	phase.raise_objection(this,"TEST STARTED");
		 begin
				`uvm_info("TEST", "STARTING SEQUENCE...", UVM_NONE)
			//	seq_rst.start(envh.agnth.seqrh);
			//	seqh.start(envh.agnth.seqrh);
 			//	seq.start(envh.agent.sqr);
				
				`uvm_info("TEST", "STARTING VIRTUAL SEQUENCE...", UVM_NONE)	
					begin
						v_seq2 = my_vsequence2::type_id::create("v_seq2");
						v_seq2.start(envh.vsqrh);
					end
			//	#100ns;
			end
	 phase.phase_done.set_drain_time(this, 50ns);
	phase.drop_objection(this,"TEST FINISHED");
endtask
endclass


class my_test3 extends test;
`uvm_component_utils(my_test3)

//my_vseqs v_seq;

function new(string name="my_test3",uvm_component parent);
	super.new(name,parent);
endfunction

task run_phase(uvm_phase phase);
my_vsequence3 v_seq3;
`uvm_info("TEST1", "=== RUN_PHASE STARTED ===", UVM_LOW)  
super.run_phase(phase);	
	phase.raise_objection(this,"TEST STARTED");
		 begin
				`uvm_info("TEST", "STARTING SEQUENCE...", UVM_NONE)
			//	seq_rst.start(envh.agnth.seqrh);
			//	seqh.start(envh.agnth.seqrh);
 			//	seq.start(envh.agent.sqr);
				
				`uvm_info("TEST", "STARTING VIRTUAL SEQUENCE...", UVM_NONE)	
					begin
						v_seq3 = my_vsequence3::type_id::create("v_seq3");
						#50;
						v_seq3.start(envh.vsqrh);
					end
			//	#100ns;
			end
	 phase.phase_done.set_drain_time(this, 50ns);
	phase.drop_objection(this,"TEST FINISHED");
endtask
endclass

