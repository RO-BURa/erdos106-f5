#!/bin/sh
# Prepared by AI Assistant. Runs every interval check used for Theorem A with smallest side m <= 0.14 (version 3.8)
# and writes logs to ../../results/g4_m014/. Needs Python 3 with numpy, scipy and mpmath. Total time on one core:
# several days (the small-tilt (P+) pieces are the longest); the pieces are independent and can run in parallel.
set -e
cd "$(dirname "$0")/cert_m014"
R=../../../results/g4_m014
mkdir -p $R
run() { name=$1; shift; echo "== $name"; python3 "$@" | tee $R/$name.log; }
for P in $(seq 0 63); do python3 span_cert.py 0.16 $P 64 | tail -n 1; done | tee $R/span_cert_m016.log
run G_cert_m015              G_cert_m015.py
run caseb_cert_m015          caseb_cert_m015.py
run case_e_cert_m014         case_e_cert_m014.py
run dn_tilt_cert_m014        dn_tilt_cert_m014.py
run star_farkas_m014         star_farkas_m014.py
run star_farkas_sub2_m014    star_farkas_sub2_m014.py
run channel_tri_cert_m014    channel_tri_cert.py 0.14
run s96_cert_m014            s96_cert.py 0.14 1/9
run single_fail_cert_m014    single_fail_cert.py 0.14
run dbl_reduced_cert_m014    dbl_reduced_cert.py 0.14
for p in 0 1 2 3; do run no_triple_fail_cert_m014_part$p no_triple_fail_cert.py 0.14 $p; done
run plus_cert_m014           plus_cert_m014.py
run plus_cert_lowt_m014_plus plus_cert_lowt_part_m014.py 0.004 0.0400001 +
run small_t_hand_m014        small_t_hand.py
for piece in "0.0081 0.0085" "0.0085 0.009" "0.009 0.0100001"; do python3 plus_cert_lowt_part_m014.py $piece - | tail -n 1; done | tee $R/plus_cert_lowt_m014_minus_a.log
run plus_cert_lowt_m014_minus_b plus_cert_lowt_part_m014.py 0.01 0.02 -
run plus_cert_lowt_m014_minus_c plus_cert_lowt_part_m014.py 0.02 0.0400001 -
