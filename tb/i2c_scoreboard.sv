class i2c_scoreboard extends uvm_scoreboard;

`uvm_component_utils(i2c_scoreboard)

i2c_xtn xtn;

uvm_analysis_imp #(i2c_xtn,i2c_scoreboard)sb_imp;

	int unsigned passed_cases = 0;
  	int unsigned failed_cases = 0;

  	logic [7:0] ref_mem[128] = '{default:0};
  	logic [7:0] ref_dout;

function new(string name="i2c_scoreboard",uvm_component parent);
	super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
	sb_imp=new("sb_imp",this);
endfunction

function void write(i2c_xtn xtn);
       //xtn= t;
	//`uvm_info("SCOREBOARD", $sformatf("GOT: wr=%0h addr=%0h", xtn.wr, xtn.addr), UVM_NONE)
        if (xtn.rst == 1)
        begin
            `uvm_info(get_type_name(), "SYSTEM RESET DETECTED NOW", UVM_NONE);
	return;
        end
        //else begin
          if (xtn.wr == 1)  //write operation
            begin
                ref_mem[xtn.addr] = xtn.din;			//store in ref model
		passed_cases++;
//	`uvm_info(get_type_name(), $sformatf("WRITE: addr=%0h din=%02h PASSED:%0h", xtn.addr, xtn.din, passed_cases), UVM_NONE)
	return;
            end

           // else begin //read operation
		if (!xtn.wr) begin
                    ref_dout = ref_mem[xtn.addr];		//get expected value from ref model
                    if (ref_dout == xtn.datard)			//compare:expected vs actual dut output
                    begin
                        passed_cases++;
                        `uvm_info(get_type_name(), $sformatf("PASSED CASE: %0h", passed_cases), UVM_NONE)
                      //  `uvm_info(get_type_name(), $sformatf("ref_dout: %0h", ref_dout), UVM_NONE)
                      //  `uvm_info(get_type_name(), $sformatf("xtn.datard: %0h", xtn.datard), UVM_NONE)
                    end
                    else begin
                        failed_cases++;
                        `uvm_info(get_type_name(), $sformatf("FAILED CASE: %0h", failed_cases), UVM_NONE)
                   //  `uvm_info(get_type_name(), $sformatf("ref_dout: %0h xtn.datard: %0h ", ref_dout, xtn.datard ), UVM_NONE)
                    end
               // end
        end
      
    endfunction
function void extract_phase(uvm_phase phase);
  super.extract_phase(phase);
    `uvm_info(get_type_name(), $sformatf("PASSED CASE: %0h", passed_cases), UVM_NONE)
    `uvm_info(get_type_name(), $sformatf("FAILED CASE: %0h", failed_cases), UVM_NONE)
endfunction



endclass
