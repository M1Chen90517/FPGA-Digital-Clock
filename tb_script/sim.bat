@echo off
cd /d "%~dp0"
if not exist work vlib work
vlog -f modelsim_filelist.f > vlog.log 2>&1 || exit /b 1
type nul > checks.log
vsim -c -onfinish stop work.clock_tb -do modelsim_sim.do > vsim.log 2>&1 || exit /b 1
type checks.log >> vsim.log
findstr /L "TB_ERROR" vsim.log && exit /b 1
findstr /C:"Simulation Finished!" vsim.log || exit /b 1

