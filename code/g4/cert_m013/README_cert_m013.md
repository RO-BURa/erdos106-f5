# Certificates for Theorem A with m ≤ 0.13 (version 3.7)

Prepared by AI Assistant. Version 3.7. Each script is run at the value of m in its file name (or given on the command line), which
is at least 0.13, except `s96_cert.py`, which treats m as a box variable on [1/9, 0.13] (for m ≤ 1/9 the hand argument of
§9.6 applies). Every other checked expression is monotone in m in the favourable direction, and the size ranges used
contain the true ranges for every m ≤ 0.13 (big sides in (1/2 − m, (1 + m)/2), two big sides differ by less than m).

| File | m used | What it certifies (F5_PROOF.md section) | Log (results/g4_m013/) |
|---|---|---|---|
| G_cert_m015.py | 0.15 | S3′ tilted partner, G ≥ 0 (§7) | G_cert_m015.log |
| caseb_cert_m015.py | 0.15 (κ = 0.35/0.15) | case (b) reduced inequality (§9.3) | caseb_cert_m015.log |
| plus_cert_m013.py | 0.13 | (P+) for t ∈ [0.04, π/4] (§8) | plus_cert_m013.log |
| plus_cert_lowt_m013.py | 0.13 | (P+) for t ∈ [0.008, 0.04] (§8) | plus_cert_lowt_m013.log |
| dn_tilt_cert_m013.py | 0.13 | double notch: t + t_L < 1 (§9.4) | dn_tilt_cert_m013.log |
| star_farkas_m013.py, star_farkas_sub2_m013.py | 0.13 | (★) both sub-cases, with the size facts as linear rows (§8) | star_farkas*_m013.log |
| channel_tri_cert.py | 0.13 | channel lemma, triangle exclusion, with x2 < m − k_L(1/c_L − 1) (§8) | channel_tri_cert_m013.log |
| case_e_cert_m013.py | 0.13 | case (e) split with LB's left gap (§9.3) | case_e_cert_m013.log |
| s96_cert.py | [1/9, 0.13] | §9.6 case (b) without X ≥ G | s96_cert_m013.log |
| single_fail_cert.py | 0.14 | band failure of one wall pair (§5) | single_fail_cert_m014.log |
| dbl_reduced_cert.py | 0.13 | band failure of two adjacent wall pairs (§5) | dbl_reduced_cert_m013.log |
| no_triple_fail_cert.py | 0.13 | at most two wall pairs fail (§5), four parts | no_triple_fail_cert_m013_part*.log |

The logs of G_cert, caseb_cert, dbl_reduced_cert and no_triple_fail_cert were made before the
scripts printed an "unprocessed" count; none of them contains a "too many" line, so every queue was emptied.
