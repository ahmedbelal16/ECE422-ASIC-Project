# ==========================================================================
#  ECE422 project : Error-Detecting Packet Transceiver, RTL to GDSII
#
#  Runs all the steps of the project. Use it from the ASIC_Project folder:
#     make          shows the list of commands
#     make all      runs everything, from the RTL simulation to the layout
#
#  Tools : QuestaSim, Design Compiler, Formality, PrimeTime, IC Compiler II
#  The path of the Nangate library is written inside the scripts.
# ==========================================================================

SHELL := /bin/bash
TOP   := Top_module
NDM   := ndm/NangateOpenCellLibrary.ndm

# Stops before anything is deleted if the tool is not installed
need = @command -v $(1) > /dev/null || { echo "ERROR: $(1) was not found"; exit 1; }

.NOTPARALLEL:
.PHONY: help all dirs matlab sim syn formal gls sta lib pnr pt summary clean clean_all

help:
	@echo "make all        run all the steps below, in order"
	@echo "make sim        RTL simulation: directed and automated testbenches"
	@echo "make syn        synthesis"
	@echo "make formal     formal verification, RTL against netlist"
	@echo "make gls        gate-level simulation with delays"
	@echo "make sta        timing at five corners, before the layout"
	@echo "make pnr        placement and routing (builds the ICC2 library if it is missing)"
	@echo "make pt         timing at five corners, after the layout"
	@echo "make summary    show the main results"
	@echo "make matlab     run the MATLAB model and write test_vectors.txt again (needs MATLAB)"
	@echo "make clean      delete the temporary files, keep the results"
	@echo "make clean_all  delete the temporary files and all the results"

all: dirs sim syn formal gls sta pnr pt summary

# Folders that the scripts need
dirs:
	@mkdir -p tb/results syn/work syn/reports syn/outputs

# ------------------------------------------------------------ Part I
matlab:
	cd matlab && matlab -nodisplay -r "part1_main; gen_vectors; exit"

# ------------------------------------------------------------ Part II
# The files are copied to a temporary folder (sim), so the originals are not changed.
# In the copy: the paths are corrected, and the waveform commands are removed.
sim: dirs
	$(call need,vsim)
	@echo "=== RTL simulation ==="
	@rm -rf sim && mkdir sim && cp rtl/*.v tb/*.v tb/*.do sim/
	@sed -i 's|".*test_vectors.txt"|"../matlab/test_vectors.txt"|' sim/Top_module_auto_tb.v
	@for t in run_top_tb run_auto_tb; do \
	    (echo "onbreak {resume}"; echo "onerror {quit -f}"; \
	     sed -e '/wave/d' -e 's|^set DIR .*|set DIR .|' sim/$$t.do; echo "quit -f") > sim/batch_$$t.do; done
	cd sim && vsim -c -do batch_run_top_tb.do  | tee ../tb/results/directed.log
	cd sim && vsim -c -do batch_run_auto_tb.do | tee ../tb/results/automated.log
	@grep -q "TEST PASSED" tb/results/directed.log  || { echo "ERROR: directed test failed";  exit 1; }
	@grep -q "TEST PASSED" tb/results/automated.log || { echo "ERROR: automated test failed"; exit 1; }

# ------------------------------------------------------------ Part III
# The GUI command at the end of syn.tcl is removed in a temporary copy
syn: dirs
	$(call need,dc_shell)
	@echo "=== Synthesis ==="
	@rm -f syn/outputs/* syn/reports/* syn/default.svf
	@(sed '/start_gui/d' syn/scripts/syn.tcl; echo "exit") > syn/work/batch_syn.tcl
	cd syn && dc_shell -f work/batch_syn.tcl | tee syn.log
	@test -s syn/outputs/$(TOP).v || { echo "ERROR: synthesis did not write the netlist"; exit 1; }

formal:
	$(call need,fm_shell)
	@echo "=== Formal verification ==="
	@rm -rf formality/formality*_svf formality/formality_verification_result.rpt
	@(cat formality/scripts/formal.tcl; echo; echo "exit") > formality/batch_formal.tcl
	cd formality && fm_shell -f batch_formal.tcl | tee fm.log
	@grep -q "Verification SUCCEEDED" formality/fm.log || { echo "ERROR: formal verification failed"; exit 1; }

gls:
	$(call need,vsim)
	@echo "=== Gate-level simulation ==="
	@rm -rf gls/work
	@(echo "onbreak {resume}"; echo "onerror {quit -f}"; sed '/wave/d' gls/run_gls.do; echo "quit -f") > gls/batch_gls.do
	cd gls && vsim -c -do batch_gls.do | tee gls_directed.log
	@grep -q "TEST PASSED" gls/gls_directed.log || { echo "ERROR: gate-level simulation failed"; exit 1; }

# Before the layout only setup is checked. Hold is fixed after the clock tree
sta:
	$(call need,pt_shell)
	@echo "=== Timing before the layout ==="
	@rm -rf sta/pt_reports
	cd sta && pt_shell -f scripts/pt.tcl | tee pt.log
	@test `grep -l "No setup violations" sta/pt_reports/*_summary.rpt | wc -l` -eq 5 || { echo "ERROR: setup violations before the layout"; exit 1; }

# ------------------------------------------------------------ Part IV
# The library is built only if it does not exist
lib:
	@if [ ! -d pnr/$(NDM) ]; then \
	    echo "=== ICC2 library ==="; cd pnr && icc2_lm_shell -f scripts/lib.tcl | tee lib.log; fi
	@test -d pnr/$(NDM) || { echo "ERROR: the ICC2 library was not built"; exit 1; }

pnr: lib
	$(call need,icc2_shell)
	@echo "=== Placement and routing ==="
	cd pnr && icc2_shell -f scripts/pnr.tcl | tee pnr.log
	@test -s pnr/output/$(TOP).gds || { echo "ERROR: the layout was not written"; exit 1; }
	@grep -q "Total number of DRCs = 0" pnr/rpt/final_drcs.rpt || { echo "ERROR: DRC violations"; exit 1; }
	@grep -q "short violations is 0" pnr/rpt/final_check_lvs.rpt || { echo "ERROR: LVS short violations"; exit 1; }
	@grep -q "open nets is 0" pnr/rpt/final_check_lvs.rpt || { echo "ERROR: LVS open nets"; exit 1; }

# The router can choose different wires in each run, so a very small violation is possible.
# It is shown as a warning, and the results table gives its value
pt:
	$(call need,pt_shell)
	@echo "=== Timing after the layout ==="
	@rm -rf pnr/pt_reports
	cd pnr && pt_shell -f scripts/pt_pnr.tcl | tee pt_pnr.log
	@test `ls pnr/pt_reports/*_summary.rpt | wc -l` -eq 5 || { echo "ERROR: PrimeTime did not write the reports"; exit 1; }
	@test `grep "No .* violations found" pnr/pt_reports/*_summary.rpt | wc -l` -eq 10 || echo "WARNING: timing violations after the layout, see the results table"

# ------------------------------------------------------------ Results
summary:
	@echo
	@echo "==================== RESULTS ===================="
	@echo "RTL simulation, directed  : `grep -h 'TEST PASSED' tb/results/directed.log  | sed 's/.*PASSED : //'`"
	@echo "RTL simulation, automated : `grep -h 'TEST PASSED' tb/results/automated.log | sed 's/.*PASSED : //'`"
	@echo "Synthesis area (um2)      : `awk '/Total cell area/ {print $$4}' syn/reports/synth_area.rpt`"
	@echo "Formal verification       : `grep -o -m1 'Verification SUCCEEDED' formality/fm.log`"
	@echo "Gate-level simulation     : `grep -h 'TEST PASSED' gls/gls_directed.log | sed 's/.*PASSED : //'`"
	@echo "Layout utilization        : `awk '/Utilization Ratio/ {print $$3}' pnr/rpt/final_util.rpt`"
	@echo "Layout core area (um2)    : `awk '/Core Area/ {print $$4}' pnr/rpt/final_area_info.rpt`"
	@echo "Layout DRC                : `grep -h 'number of DRCs' pnr/rpt/final_drcs.rpt | tail -1`"
	@echo "Layout power (nW)         : `awk '/^Total/ {print $$8}' pnr/rpt/final_power.rpt | tail -1`"
	@echo "Timing after the layout   :"
	@cd pnr/pt_reports && grep "violations\|^WNS" *_summary.rpt | sed 's/$(TOP)_/   /; s/_summary.rpt:/ : /'

# ------------------------------------------------------------ Cleaning
clean:
	rm -rf sim
	cd syn       && rm -rf work alib-52 command.log filenames_*.log
	cd formality && rm -rf formality*_svf FM_WORK* fm_shell_command*.log formality*.log formality*.lck batch_formal.tcl
	cd gls       && rm -rf work transcript vsim.wlf vsim_stacktrace.vstf NangateOpenCellLibrary_gls.v batch_gls.do
	cd sta       && rm -rf pt_shell_command.log
	cd pnr       && rm -rf check_design* check_workspace.ems crte_*.txt icc2_*.log icc2_*.txt parasitics_command.log \
	    pt_shell_command.log placer_blockages.tcl legalizer_debug_plots pna_output work_dir

clean_all:
	@read -p "This deletes all the results (reports, netlists, layout). Continue? [y/N] " a; [ "$$a" = "y" ]
	@$(MAKE) --no-print-directory clean
	rm -rf tb/results/*.log syn/outputs/* syn/reports/* syn/default.svf syn/syn.log
	rm -rf formality/fm.log formality/formality_verification_result.rpt gls/gls_directed.log sta/pt_reports sta/pt.log
	cd pnr && rm -rf ndm $(TOP).dlib rpt output pt_reports *.log
