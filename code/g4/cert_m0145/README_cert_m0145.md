# Certificates for Theorem A with m ≤ 0.1449 (version 3.9, run at m = 0.145)

Prepared by AI Assistant. Each script is run at the value of m in its file name (or given on the command line), which
is at least 0.145, except `s96_cert.py` (m a box variable on [1/9, 0.145], t on [0, π/4]) and `span_cert.py` (m a box
variable on [0.13288, 0.16]). Every other checked expression is monotone in m in the favourable direction, and the size
ranges used contain the true ranges for every m ≤ 0.1449 (big sides in (1/2 − m, (1 + m)/2), two big sides differ by
less than m). In the scripts copied from earlier versions π/4 is rounded to the float just below it; every checked
margin is continuous in t, so the endpoint t = π/4 is covered by continuity (`span_cert.py` and `s96_cert.py` use the
float just above π/4). A few box ends are floats about 1e-16 below 0.145 (for example float(0.145) itself), so
the runs are used for m ≤ 0.1449 (F5_PROOF.md, top note).

| File | m used | What it certifies (F5_PROOF.md section) | Log (results/g4_m0145/) |
|---|---|---|---|
| span_cert.py | [0.13288, 0.16] | no big square spans an axis (§4) | span_cert_m016.log |
| G_cert_m015.py | 0.15 | S3′ tilted partner, G ≥ 0 (§7) | G_cert_m015.log |
| caseb_cert_m015.py | 0.15 (κ = 0.35/0.15) | case (b) reduced inequality (§9.3) | caseb_cert_m015.log |
| plus_cert_m0145.py | 0.145 | (P+) or total ≤ 2 for t ∈ [0.04, π/4], with k + b > 1 − m and the right pair's own loss (§8) | plus_cert_m0145.log |
| plus_cert_lowt_part_m0145.py | 0.145 | (P+) for t ∈ [0.0055, 0.04]: type '+' in one run, type '−' on [0.0055, 0.0063], [0.01, 0.02], [0.02, 0.04] (§8) | plus_cert_lowt_m0145_*.log |
| plus_cert_lowt_part_v2_m0145.py | 0.145 | (P+) or total ≤ 2, type '−' on [0.0063, 0.01] in five pieces, with the rows k + b > 1 − m and the right pair's own loss (§8) | plus_cert_lowt_v2_m0145_*.log |
| small_t_hand.py | 0.145 | (P+) for t < 0.0055 by the hand bound of §8, on a (k, t) grid | small_t_hand_m0145.log |
| dn_tilt_cert_m0145.py | 0.145 | double notch: t + t_L < 1, or the own losses pay m (§9.4) | dn_tilt_cert_m0145.log |
| star_farkas_m0145.py, star_farkas_sub2_m0145.py | 0.145 | (★) or total ≤ 2, both sub-cases (§8) | star_farkas*_m0145.log |
| channel_tri_cert.py | 0.145 | channel lemma, triangle exclusion (§8) | channel_tri_cert_m0145.log |
| case_e_cert_m0145.py | 0.145 | case (e) split with LB's left gap (§9.3) | case_e_cert_m0145.log |
| s96_cert.py | [1/9, 0.145] | §9.6 case (b) without X ≥ G, every tilt | s96_cert_m0145.log |
| single_fail_cert.py | 0.145 | band failure of one wall pair (§5) | single_fail_cert_m0145.log |
| dbl_reduced_cert.py | 0.145 | band failure of two adjacent wall pairs, with max(L′, 1 − sum of sides) (§5) | dbl_reduced_cert_m0145.log |
| no_triple_fail_cert.py | 0.145 | at most two wall pairs fail, with the total-sum prune (§5), four parts | no_triple_fail_cert_m0145_part*.log |
