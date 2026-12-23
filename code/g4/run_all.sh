#!/bin/sh
# Prepared by AI Assistant. Runs every check used for the case m < 3/2 - sqrt(2) and writes logs to ../../results/g4/.
# Needs Python 3 with numpy, scipy, mpmath. Total time on one core: roughly 20-40 minutes (plus_cert.py is the longest).
set -e
cd "$(dirname "$0")"
R=../../results/g4
mkdir -p $R
for f in cert/G_cert.py cert/Q2_cert.py cert/caseb_cert.py cert/dn_tilt_cert.py cert/star_farkas.py cert/star_farkas_sub2.py cert/channel_tri_cert.py cert/plus_cert.py \
         checks/wall_pair.py checks/tri_support.py checks/pp_vertex2.py checks/gq_check.py checks/tp_claims.py checks/tp_families.py; do
  echo "== $f"; python3 $f | tee $R/$(basename $f .py).log
done
