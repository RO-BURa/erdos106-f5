# Certificates for Theorem A with m ≤ 1/9 (version 3.4)

Prepared by AI Assistant. Each script is run at the value of m in its file name (or given on the command line), which
is at least 1/9; every checked expression is monotone in m in the favourable direction, and the size ranges used are
supersets of the true ranges at m ≤ 1/9 (big sides in (1/2 − m, (1 + m)/2), two big sides differ by less than m).
The headers state the value of m actually used. Since version 3.5 the branch-and-bound scripts also print the number
of unprocessed boxes; the logs here were made just before that change, and none of them contains a "too many" line,
so every queue was emptied.

| File | m used | What it certifies (F5_PROOF.md section) | Log (results/g4_m0111/) |
|---|---|---|---|
| G_cert_m015.py | 0.15 | S3′ tilted partner, G ≥ 0 (§7) | G_cert_m015.log |
| caseb_cert_m015.py | 0.15 (κ = 0.35/0.15) | case (b) reduced inequality (§9.3) | caseb_cert_m015.log |
| plus_cert_m0125.py | 0.125 | (P+) for t ∈ [0.04, π/4] with exact size ranges (§8) | plus_cert_m0125.log |
| plus_cert_lowt_m0111.py | 0.1112 | (P+) for t ∈ [0.02, 0.04] (§8) | plus_cert_lowt_m0111.log |
| dn_tilt_cert_m012.py | 0.12 | double notch: t + t_L < 1 (§9.4) | dn_tilt_cert_m012.log |
| star_farkas_m012.py, star_farkas_sub2_m012.py | 0.12 | (★) both sub-cases (§8) | star_farkas*_m012.log |
| channel_tri_cert.py | 0.1112 | channel lemma, triangle exclusion (§8) | channel_tri_cert_m0111.log |
| case_e_cert_m012.py | 0.12 | case (e) split with LB's left gap (§9.3) | case_e_cert_m012.log |
| single_fail_cert.py | 0.14 | band failure of one wall pair (§5) | single_fail_cert_m014.log |
| dbl_reduced_cert.py | 0.13 | band failure of two adjacent wall pairs (§5) | dbl_reduced_cert_m013.log |
| no_triple_fail_cert.py | 0.13 | at most two wall pairs fail (§5), four parts | no_triple_fail_cert_m013_part*.log |
| top_vertex_cert.py | 0.1112 | top vertex of a type '+' square, width bound (§6, §9.6) | top_vertex_cert_m0111.log |
