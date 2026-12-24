# Certificates for Theorem A with m ≤ 0.14 (version 3.8)

Prepared by AI Assistant. Each script is run at the value of m in its file name (or given on the command line), which
is at least 0.14, except `s96_cert.py` (m a box variable on [1/9, 0.14]) and `span_cert.py` (m a box variable on
[0.13288, 0.16]). Every other checked expression is monotone in m in the favourable direction, and the size ranges used
contain the true ranges for every m ≤ 0.14 (big sides in (1/2 − m, (1 + m)/2), two big sides differ by less than m).
In the scripts copied from earlier versions π/4 is rounded to the float just below it; every checked margin is
continuous in t, so the endpoint t = π/4 is covered by continuity (`span_cert.py` uses the float just above π/4).

| File | m used | What it certifies (F5_PROOF.md section) | Log (results/g4_m014/) |
|---|---|---|---|
| span_cert.py | [0.13288, 0.16] | no big square spans an axis (§4) | span_cert_m016.log |
| G_cert_m015.py | 0.15 | S3′ tilted partner, G ≥ 0 (§7) | G_cert_m015.log |
| caseb_cert_m015.py | 0.15 (κ = 0.35/0.15) | case (b) reduced inequality (§9.3) | caseb_cert_m015.log |
| plus_cert_m014.py | 0.14 | (P+) for t ∈ [0.04, π/4] (§8) | plus_cert_m014.log |
| plus_cert_lowt_part_m014.py | 0.14 | (P+) for t ∈ [0.004, 0.04], run as type '+' on [0.004, 0.04] and type '−' on [0.0081, 0.04] in five pieces (§8) | plus_cert_lowt_m014_*.log |
| small_t_hand.py | 0.14 | (P+) for t < 0.0081 by the hand bound of §8, on a (k, t) grid | small_t_hand_m014.log |
| dn_tilt_cert_m014.py | 0.14 | double notch: t + t_L < 1, or the own losses pay m (§9.4) | dn_tilt_cert_m014.log |
| star_farkas_m014.py, star_farkas_sub2_m014.py | 0.14 | (★) or total ≤ 2, both sub-cases (§8) | star_farkas*_m014.log |
| channel_tri_cert.py | 0.14 | channel lemma, triangle exclusion (§8) | channel_tri_cert_m014.log |
| case_e_cert_m014.py | 0.14 | case (e) split with LB's left gap (§9.3) | case_e_cert_m014.log |
| s96_cert.py | [1/9, 0.14] | §9.6 case (b) without X ≥ G | s96_cert_m014.log |
| single_fail_cert.py | 0.14 | band failure of one wall pair (§5) | single_fail_cert_m014.log |
| dbl_reduced_cert.py | 0.14 | band failure of two adjacent wall pairs, with max(L′, 1 − sum of sides) (§5) | dbl_reduced_cert_m014.log |
| no_triple_fail_cert.py | 0.14 | at most two wall pairs fail, with the total-sum prune (§5), four parts | no_triple_fail_cert_m014_part*.log |
