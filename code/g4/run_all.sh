#!/bin/sh
# Prepared by AI Assistant. Runs every check used for Theorem A (smallest side m <= 1/10) and writes logs to
# ../../results/g4/. Needs Python 3 with numpy, scipy, mpmath. Total time on one core: a few hours
# (plus_cert.py and plus_cert_lowt.py are the longest). The m = 0.0858 versions of version 3.1 are in cert_m0858/.
set -e
cd "$(dirname "$0")"
R=../../results/g4
mkdir -p $R
for f in cert/wall_pair01_cert.py cert/G_cert.py cert/caseb_cert.py cert/case_e01_cert.py cert/dn_tilt_cert.py \
         cert/star_farkas.py cert/star_farkas_sub2.py cert/channel_tri_cert.py cert/plus_cert.py cert/plus_cert_lowt.py \
         checks/wall_pair.py checks/tri_support.py checks/pp_vertex2.py checks/gq_check.py checks/tp_claims.py checks/tp_families.py; do
  echo "== $f"; python3 $f | tee $R/$(basename $f .py).log
done
