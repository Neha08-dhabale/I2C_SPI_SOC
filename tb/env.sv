class env extends uvm_env;

`uvm_component_utils(env)

spi_scb spi_sb;
i2c_scoreboard i2c_sb;
spi_cov covh;
spi_agent agent;
i2c_agent agnth;
env_config ecfg;
soc_virtual_sequencer vsqrh;


function new(string name="env",uvm_component parent);
	super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
super.build_phase(phase);

if(!uvm_config_db #(env_config)::get(this,"","env_config",ecfg))
                `uvm_fatal("CONFIG","cannot get() ecfg from uvm_config_db. Have you set() it?")
                if(ecfg.has_i2c_agent) begin
		agnth=i2c_agent::type_id::create("agnth",this);

		end
		
		if(ecfg.has_spi_agent)begin
		agent=spi_agent::type_id::create("agent",this);
		
		end

		vsqrh = soc_virtual_sequencer::type_id::create("vsqrh", this);

		if(ecfg.has_scoreboard)begin
		spi_sb=spi_scb::type_id::create("spi_sb",this);
		i2c_sb=i2c_scoreboard::type_id::create("i2c_sb",this);
		end

		if(ecfg.has_functional_coverage)begin
		covh=spi_cov::type_id::create("covh",this);
		end
endfunction
function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);


	if(ecfg.has_i2c_agent) begin
            vsqrh.seqrh = agnth.seqrh; // Pointing to I2C sequencer
        end
        
        if(ecfg.has_spi_agent) begin
            vsqrh.seqr = agent.seqr;    // Pointing to SPI sequencer
        end

    // Only connect if scoreboards and agents exist
    if(ecfg.has_scoreboard) begin
        
        // Connect SPI Agent to SPI Scoreboard
        if(ecfg.has_spi_agent) begin
            // Assuming the monitor port name is 'monitor_port'
            agent.mon.mon_ap.connect(spi_sb.sb_imp);
		
        end
	

        // Connect I2C Agent to I2C Scoreboard
        if(ecfg.has_i2c_agent) begin
            // Assuming the monitor port name is 'monitor_port'
            agnth.monh.mon_port.connect(i2c_sb.sb_imp);
        end
 end


	if(ecfg.has_functional_coverage)begin
		`uvm_info(get_type_name(),"cov connected",UVM_LOW)
	agent.mon.mon_ap.connect(covh.analysis_export);
	end


        
   endfunction
endclass


