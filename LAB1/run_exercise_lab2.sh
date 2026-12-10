#!/usr/bin/env bash

if [[ -d xsim.dir ]]; then
    rm -rf xsim.dir
fi

xvlog -sv sim/zadanie_tb.sv rtl/zadanie.sv 
xelab --debug typical zadanie_tb --snapshot top_sim
xsim -t xsim_run.tcl top_sim