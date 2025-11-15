case0: simv
	./simv +UVM_TESTNAME=asyncf_case0 -l case0_run.log 

case1: simv
	./simv +UVM_TESTNAME=asyncf_case1 -l case1_run.log 
simv: 
	vcs -sverilog -kdb -debug_access+all -full64 \
	-ntb_opts uvm-1.1 \
	-timescale=1ns/1ns \
	+incdir+../tb \
	-f ../flist/filelist_uvm.f \
	+notimingcheck \
	+nospecify \
	-l vsim.log \
	-top top_tb 


verdi:
	verdi -f ../flist/filelist_uvm.f -ssf top_tb.fsdb -nologo &

.PHONY: case0 clean verdi 

clean:
	-@rm -rf novas.* verdiLog *.log simv simv.daidir *.fsdb *.key csrc *.h
