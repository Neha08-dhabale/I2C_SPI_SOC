
#Makefile for SPI UVM Testbench
 
# SIMULATOR = Questa for Mentor's Questasim
# SIMULATOR = VCS for Synopsys's VCS
 
SIMULATOR = Questa
 
RTL= ../rtl/soc_top.sv ../rtl/i2c_if.sv ../rtl/spi_if.sv
ASRT = ../tb/spi_assertions.sv
work= work #library name
SVTB1= ../tb/top.sv
INC =+incdir+../tb +incdir+../i2c_agt_top +incdir+../spi_agt_top +incdir+../test +incdir+../rtl
SVTB2 = ../test/test_pkg.sv
#SVTB3 = ../rtl/spi_if.sv ../rtl/i2c_if.sv
VSIMOPT= -vopt -voptargs=+acc 
VSIMCOV= -coverage -sva 
VSIMBATCH= -c -do "log -r /*; coverage save -onexit spi_cov; run -all; exit"
 
help:
	@echo =============================================================================================================
	@echo "! USAGE      --  make target                                                                  !"
	@echo "! clean      =>  Clean the earlier log and intermediate files.                                !"
	@echo "! sv_cmp     =>  Create library and compile the code.                                         !"

	@echo "! run_test   =>  Clean, compile & run the simulation for i2c_test in batch mode.              !" 
	@echo "! run_test1   =>  Clean, compile & run the simulation for i2c_test in batch mode.              !" 

	@echo "! run_test2   =>  Clean, compile & run the simulation for i2c_test in batch mode.	     !"
	@echo "! run_test3   =>  Clean, compile & run the simulation for i2c_test in batch mode.  	     !"
  #	@echo "! run_test4   =>  Clean, compile & run the simulation for i2c_test in batch mode.  	     !"

	@echo "! run_gui    =>  Clean, compile & run the simulation in GUI mode.                             !"
	@echo "! run_gui1    =>  Clean, compile & run the simulation in GUI mode.                             !"
	@echo "! run_gui2    =>  Clean, compile & run the simulation in GUI mode.                             !"
	@echo "! run_gui3    =>  Clean, compile & run the simulation in GUI mode.                             !"
	@echo "! run_gui4    =>  Clean, compile & run the simulation in GUI mode.                             !"

	@echo "! run_regress => Batch ALL tests (stops on failure)!                  				 !"

	@echo "! view_wave  =>  To view the waveform of i2c_test                                             !" 
	@echo "! cov        =>  To open coverage report in html format.                                      !"
	@echo =============================================================================================================
 
clean      : clean_$(SIMULATOR)
sv_cmp     : sv_cmp_$(SIMULATOR)
run_test   : run_test_$(SIMULATOR)
run_test1   : run_test1_$(SIMULATOR)
run_test2   : run_test2_$(SIMULATOR)
run_test3   : run_test3_$(SIMULATOR)
run_test4   : run_test4_$(SIMULATOR)

run_gui    : run_gui_$(SIMULATOR)
run_gui1    : run_gui1_$(SIMULATOR)
run_gui2    : run_gui2_$(SIMULATOR)
run_gui3    : run_gui3_$(SIMULATOR)
run_gui4    : run_gui4_$(SIMULATOR)

run_regress: run_regress_$(SIMULATOR)
view_wave  : view_wave_$(SIMULATOR)
cov        : cov_$(SIMULATOR)
cov_term   : cov_term_$(SIMULATOR)
# ----------------------------- Mentor's Questa Specific Targets -------------------------------#
 
sv_cmp_Questa:
	vlib $(work)
	vmap work $(work)
	vlog -work $(work) $(RTL) $(ASRT) $(INC) $(SVTB2) $(SVTB1)
 
run_test_Questa: clean_Questa sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH) -wlf i2c_wave.wlf -l i2c_test.log -sv_seed random work.tb_top +UVM_TESTNAME=test
#	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html cov

run_test1_Questa: clean_Questa sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH) -wlf spi_wave.wlf -l i2c_test.log -sv_seed random work.tb_top +UVM_TESTNAME=my_test
#	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html cov

run_test2_Questa: clean_Questa sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH) -wlf spi_wave.wlf -l i2c_test.log -sv_seed random work.tb_top  +UVM_TESTNAME=my_test1
#	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html cov

run_test3_Questa: clean_Questa sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH) -wlf spi_wave.wlf -l i2c_test.log -sv_seed random work.tb_top +UVM_TESTNAME=my_test2
#	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html cov

run_test4_Questa: clean_Questa sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH) -wlf spi_wave.wlf -l i2c_test.log -sv_seed random work.tb_top +UVM_TESTNAME=my_test3
#	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html cov



run_regress_Questa: sv_cmp_Questa
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) -c -do "coverage save -onexit cov0; run -all; exit" work.tb_top +UVM_TESTNAME=test
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) -c -do "coverage save -onexit cov1; run -all; exit" work.tb_top +UVM_TESTNAME=my_test
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) -c -do "coverage save -onexit cov2; run -all; exit" work.tb_top +UVM_TESTNAME=my_test1
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) -c -do "coverage save -onexit cov3; run -all; exit" work.tb_top +UVM_TESTNAME=my_test2
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) -c -do "coverage save -onexit cov4; run -all; exit" work.tb_top +UVM_TESTNAME=my_test3

	vcover merge spi_full_cov cov0 cov1 cov2 cov3 cov4
	@echo "--------------------------------------------------------------"
	@echo "      MERGED REGRESSION COVERAGE SUMMARY (TERMINAL)          "
	@echo "--------------------------------------------------------------"
	vcover report -cvg -totals spi_full_cov

cov_term_Questa:
	vcover report -cvg -totals spi_full_cov




 
run_gui_Questa: clean_Questa sv_cmp_Questa
	vsim $(VSIMOPT) -voptargs=+acc work.tb_top +UVM_TESTNAME=test -do "add wave -r /*; run -all"

run_gui1_Questa: clean_Questa sv_cmp_Questa
	vsim $(VSIMOPT) -voptargs=+acc work.tb_top +UVM_TESTNAME=my_test -do "add wave -r /*; run -all"

run_gui2_Questa: clean_Questa sv_cmp_Questa
	vsim $(VSIMOPT) -voptargs=+acc work.tb_top +UVM_TESTNAME=my_test1 -do "add wave -r /*; run -all"

run_gui3_Questa: clean_Questa sv_cmp_Questa
	vsim $(VSIMOPT) -voptargs=+acc work.tb_top +UVM_TESTNAME=my_test2 -do "add wave -r /*; run -all"

run_gui4_Questa: clean_Questa sv_cmp_Questa
	vsim $(VSIMOPT) -voptargs=+acc work.tb_top +UVM_TESTNAME=my_test3 -do "add wave -r /*; run -all"


#run_regress_Questa: clean_Questa sv_cmp_Questa
#	@echo "=== 1/3 test_reset ===" && \
	vsim -c $(VSIMOPT) $(VSIMBATCH) -l i2c_regress_reset.log \
	     work.tb_top +UVM_TESTNAME=test_reset || exit 1 && \
	echo "=== 2/3 test_base ===" && \
	vsim -c $(VSIMOPT) $(VSIMBATCH) -l i2c_regress_base.log \
	     work.tb_top +UVM_TESTNAME=my_test1 || exit 1 && \
	echo "=== 3/3 test_base_read ===" && \
	vsim -c $(VSIMOPT) $(VSIMBATCH) -l i2c_regress_read.log \
	     work.tb_top +UVM_TESTNAME=my_test2 || exit 1 && \
	echo "=== REGRESSION 100% PASS! ===" && \
	echo "Logs: i2c_regress_*.log"
 
view_wave_Questa:
	vsim -view spi_wave.wlf

cov_Questa:
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html spi_full_cov
	firefox covhtmlreport/index.html &

clean_Questa:
	rm -rf transcript* $(LOG_FILE) covhtml* spi_cov* *.wlf modelsim.ini work
	rm -rf cov0 cov1 cov2 cov3 cov4 spi_full_cov
	clear





