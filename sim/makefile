
sim: 
	vcs -sverilog -debug_access+all -full64 \
	+incdir+../tb \
	-f ../flist/filelist.f \
	+notimingcheck \
	+nospecify \
	-l sim.log \
	-top top_tb \
	-R \

verdi:
	verdi -f ../flist/filelist.f &

.PHONY: sim clean verdi 

clean:
	-@rm -rf novas.* verdiLog *.log simv simv.daidir *.fsdb *.key csrc
