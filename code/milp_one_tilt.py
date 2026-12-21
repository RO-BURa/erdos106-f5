# Exact model of "one tilted square T + n_ax axis-parallel squares" at a FIXED angle t, as a MILP.
# Disjointness of an axis square Q from T <=> Q is separated from T by a box side (4 options)
# or by one of T's 4 edge lines (4 options); axis pairs are separated left/right/below/above.
# With binaries choosing the option, every constraint is linear (t fixed). Solved with HiGHS.
import sys, numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
def build(t, n_ax=4, s_min=0.0, M=4.0):
    c, si = np.cos(t), np.sin(t); Bf = c + si
    nv_cont = 3 + 3*n_ax                       # s, x0, y0, (a,b,d)*n
    pairs = [(i, j) for i in range(n_ax) for j in range(i+1, n_ax)]
    nb = 4*len(pairs) + 8*n_ax
    N = nv_cont + nb
    S, X0, Y0 = 0, 1, 2
    A = lambda i: 3+3*i; Bv = lambda i: 4+3*i; D = lambda i: 5+3*i
    rows, lo, hi = [], [], []
    def add(coef, l, h):
        r = np.zeros(N)
        for k, v in coef: r[k] += v
        rows.append(r); lo.append(l); hi.append(h)
    INF = np.inf
    # containment
    add([(X0, 1), (S, Bf)], -INF, 1); add([(Y0, 1), (S, Bf)], -INF, 1)
    for i in range(n_ax):
        add([(A(i), 1), (D(i), 1)], -INF, 1); add([(Bv(i), 1), (D(i), 1)], -INF, 1)
    zb = nv_cont
    # axis pairs
    for (i, j) in pairs:
        z = [zb+k for k in range(4)]; zb += 4
        add([(k, 1) for k in z], 1, 1)
        add([(A(i), 1), (D(i), 1), (A(j), -1), (z[0], M)], -INF, M)
        add([(A(j), 1), (D(j), 1), (A(i), -1), (z[1], M)], -INF, M)
        add([(Bv(i), 1), (D(i), 1), (Bv(j), -1), (z[2], M)], -INF, M)
        add([(Bv(j), 1), (D(j), 1), (Bv(i), -1), (z[3], M)], -INF, M)
    # axis square vs T
    for i in range(n_ax):
        z = [zb+k for k in range(8)]; zb += 8
        add([(k, 1) for k in z], 1, 1)
        a, b, d = A(i), Bv(i), D(i)
        add([(a, 1), (d, 1), (X0, -1), (z[0], M)], -INF, M)                 # left of box
        add([(X0, 1), (S, Bf), (a, -1), (z[1], M)], -INF, M)                 # right of box
        add([(b, 1), (d, 1), (Y0, -1), (z[2], M)], -INF, M)                  # below box
        add([(Y0, 1), (S, Bf), (b, -1), (z[3], M)], -INF, M)                 # above box
        # BL edge: c(a+d-x0) + si(b+d-y0) <= s c si
        add([(a, c), (d, c+si), (X0, -c), (b, si), (Y0, -si), (S, -c*si), (z[4], M)], -INF, M)
        # TL edge: si(a+d-x0) - c(b-y0) <= -s c^2
        add([(a, si), (d, si), (X0, -si), (b, -c), (Y0, c), (S, c*c), (z[5], M)], -INF, M)
        # TR edge: c(a-x0) + si(b-y0) >= s(1 + c si)
        add([(a, -c), (X0, c), (b, -si), (Y0, si), (S, 1+c*si), (z[6], M)], -INF, M)
        # BR edge: si(a-x0) - c(b+d-y0) >= s si^2
        add([(a, -si), (X0, si), (b, c), (d, c), (Y0, -c), (S, si*si), (z[7], M)], -INF, M)
    cons = LinearConstraint(np.array(rows), np.array(lo), np.array(hi))
    lb = np.zeros(N); ub = np.ones(N); lb[S] = s_min
    integ = np.zeros(N); integ[nv_cont:] = 1
    obj = np.zeros(N); obj[S] = -1
    for i in range(n_ax): obj[D(i)] = -1
    return obj, cons, Bounds(lb, ub), integ, nv_cont
def solve(t, n_ax=4, s_min=0.0):
    obj, cons, bnds, integ, nc = build(t, n_ax, s_min)
    res = milp(obj, constraints=cons, bounds=bnds, integrality=integ,
               options={'mip_rel_gap': 1e-9, 'time_limit': 600})
    return res, nc
if __name__ == '__main__':
    t = float(sys.argv[1]); s_min = float(sys.argv[2]) if len(sys.argv) > 2 else 0.0
    res, nc = solve(t, 4, s_min)
    print(f't={t} s_min={s_min}: status={res.status} max total={-res.fun:.10f}')
    print('  s,x0,y0 =', np.round(res.x[:3], 6)); print('  axis (a,b,d) =', np.round(res.x[3:nc].reshape(-1, 3), 6))
