#!/bin/sh
# Prepared by AI Assistant. Runs every interval check used for Theorem A with smallest side m <= 1/8 (version 3.6)
# and writes logs to ../../results/g4_m0125/. Needs Python 3 with numpy, scipy and mpmath. Total time on one core:
# about two days (the two plus_cert scripts and the four parts of no_triple_fail_cert.py are the longest).
set -e
cd "$(dirname "$0")/cert_m0125"
R=../../../results/g4_m0125
mkdir -p $R
run() { name=$1; shift; echo "== $name"; python3 "$@" | tee $R/$name.log; }
run G_cert_m015              G_cert_m015.py
run caseb_cert_m015          caseb_cert_m015.py
run case_e_cert_m0125        case_e_cert_m0125.py
run dn_tilt_cert_m0125       dn_tilt_cert_m0125.py
run star_farkas_m0125        star_farkas_m0125.py
run star_farkas_sub2_m0125   star_farkas_sub2_m0125.py
run channel_tri_cert_m0125   channel_tri_cert.py 0.125
run s96_cert_m0125           s96_cert.py 0.125 1/9
run single_fail_cert_m014    single_fail_cert.py 0.14
run dbl_reduced_cert_m013    dbl_reduced_cert.py 0.13
for p in 0 1 2 3; do run no_triple_fail_cert_m013_part$p no_triple_fail_cert.py 0.13 $p; done
run plus_cert_lowt_m0125     plus_cert_lowt_m0125.py
run plus_cert_m0125          plus_cert_m0125.py
