#!/bin/sh
# Prepared by AI Assistant. Runs every interval check used for Theorem A (version 3.9; checks run at m = 0.145, theorem stated for m <= 0.1449)
# and writes logs to ../../results/g4_m0145/. Needs Python 3 with numpy, scipy and mpmath. Total time on one core:
# several days (the small-tilt (P+) pieces are the longest); the pieces are independent and can run in parallel.
set -e
set -o pipefail 2>/dev/null || true
cd "$(dirname "$0")/cert_m0145"
R=../../../results/g4_m0145
mkdir -p $R
run() { name=$1; shift; echo "== $name"; python3 "$@" | tee $R/$name.log; }
for P in $(seq 0 63); do python3 span_cert.py 0.16 $P 64 | tail -n 1; done | tee $R/span_cert_m016.log
run G_cert_m015               G_cert_m015.py
run caseb_cert_m015           caseb_cert_m015.py
run case_e_cert_m0145         case_e_cert_m0145.py
run dn_tilt_cert_m0145        dn_tilt_cert_m0145.py
run star_farkas_m0145         star_farkas_m0145.py
run star_farkas_sub2_m0145    star_farkas_sub2_m0145.py
run channel_tri_cert_m0145    channel_tri_cert.py 0.145
run s96_cert_m0145            s96_cert.py 0.145 1/9
run single_fail_cert_m0145    single_fail_cert.py 0.145
run dbl_reduced_cert_m0145    dbl_reduced_cert.py 0.145
for p in 0 1 2 3; do run no_triple_fail_cert_m0145_part$p no_triple_fail_cert.py 0.145 $p; done
run plus_cert_m0145           plus_cert_m0145.py
run plus_cert_lowt_m0145_plus plus_cert_lowt_part_m0145.py 0.0055 0.0400001 +
run small_t_hand_m0145        small_t_hand.py
for piece in "0.0055 0.0063" "0.01 0.02" "0.02 0.0400001"; do
  set -- $piece; run plus_cert_lowt_m0145_minus_$1 plus_cert_lowt_part_m0145.py $1 $2 -
done
for piece in "0.0063 0.007" "0.007 0.0075" "0.0075 0.008" "0.008 0.009" "0.009 0.0100001"; do
  set -- $piece; run plus_cert_lowt_v2_m0145_minus_$1 plus_cert_lowt_part_v2_m0145.py $1 $2 -
done
