class i2c_monitor extends uvm_monitor;
`uvm_component_utils(i2c_monitor)

virtual i2c_if vif;

uvm_analysis_port#(i2c_xtn)mon_port;

i2c_xtn xtn;

function new(string name="i2c_monitor",uvm_component parent);
	super.new(name,parent);

	xtn=i2c_xtn::type_id::create("xtn");
	mon_port=new("mon_port",this);

endfunction

virtual function void build_phase(uvm_phase phase);

	super.build_phase(phase);
	
	if(!uvm_config_db#(virtual i2c_if)::get(this,"","vif",vif))
		`uvm_fatal("Monitor","Cannot get vif in Monitor?")

endfunction

virtual task run_phase(uvm_phase phase);
	super.run_phase(phase);
	//forever begin
	//	collect_data();
	//	end
	
//endtask

//`uvm_info("I2C DEBUG FROM MONITOR", $sformatf("Monitoring in monitor"), UVM_NONE)
        forever
		 begin
		//`uvm_info("I2C DEBUG FROM MONITOR", $sformatf("Monitoring in monitor task"), UVM_NONE)

	//	xtn = i2c_xtn::type_id::create("xtn");
            @(posedge vif.clk);
            if(vif.rst == 1) begin 
                xtn.rst = 1;
                mon_port.write(xtn);
            end
            else begin
            @(posedge vif.done);
		#1ns;
	xtn = i2c_xtn::type_id::create("xtn");

            xtn.rst = 0;
            xtn.wr = vif.wr;
            xtn.addr = vif.addr;
            xtn.din = vif.din;

//	wait(vif.done==1'b1);
            xtn.done = vif.done;
            xtn.datard = vif.datard;
            #1step;
//	#10ns;
//	`uvm_info("DEBUG FROM I2C MONITOR AFTER DATA", $sformatf("Monitoring in monitor task : wr=%0h addr=%0h din=%0h",xtn.wr,xtn.addr,xtn.din), UVM_NONE)
	//	xtn = i2c_xtn::type_id::create("xtn");  // Fresh clone
    	//	$cast(xtn, xtn.clone());       
            mon_port.write(xtn); 
	//	@(negedge vif.done);
            end
            
        end
endtask
	
	
endclass




