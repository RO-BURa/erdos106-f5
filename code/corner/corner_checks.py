# Checks for the Corner Lemma (see CORNER.md). Prepared by AI Assistant.
# Self-contained: Python 3, NumPy, SciPy (HiGHS), SymPy.
#  1. half-plane formula: x-width of C below the diagonal through its centre = d(1 + sc)/(s + c);
#  2. the single-line formulas lambda, kappa used in case (iii) agree with clipped geometry;
#  3. the identity  cols - 1 = c(1-c)(1-s)/(s(c-s))  in region R4 (SymPy);
#  4. grid check of max(rows, cols) >= 1 in case (iii) via the formulas;
#  5. direct adversarial check of the lemma: d + (best corner sides) <= 2.
import itertools, sys
import numpy as np
import sympy as sp
from scipy.optimize import linprog

def sq(cx, cy, d, t):
    R = np.array([[np.cos(t), -np.sin(t)], [np.sin(t), np.cos(t)]])
    return [np.array([cx, cy]) + R @ np.array(v) * d / 2 for v in [(1, 1), (-1, 1), (-1, -1), (1, -1)]]

def clip(P, a, b, c):  # keep a x + b y <= c
    out = []; n = len(P)
    for i in range(n):
        p = P[i]; q = P[(i + 1) % n]; fp = a * p[0] + b * p[1] - c; fq = a * q[0] + b * q[1] - c
        if fp <= 0: out.append(p)
        if fp * fq < 0: out.append(p + (q - p) * fp / (fp - fq))
    return out

def width(P, ax):
    return (max(p[ax] for p in P) - min(p[ax] for p in P)) if P else 0.0

def lam(E, s, c, u):  return u / 2 if E >= c else (c - s) / 2 + s * (E + s) / u
def lamm(E, s, c, u): return u / 2 if E >= s else (s - c) / 2 + c * (E + c) / u
def kap(E, s, c, u):
    if E <= s: return (1 + c * s - c * E) / u
    if E <= c: return u - c * (E + s) / u - s * (E - s) / (c - s)
    return 0.0
def kapm(E, s, c, u):
    if E <= s: return (1 + c * s - s * E) / u
    if E <= c: return c * (c - E) / (c - s)
    return 0.0

def linf(V, P, sg):
    n = len(V); W = np.array(V, float)
    A = [np.r_[sg[ax] * W[:, ax], -1.0] for ax in (0, 1)]; b = [sg[ax] * P[ax] for ax in (0, 1)]
    r = linprog(np.r_[np.zeros(n), 1.0], A_ub=A, b_ub=b, A_eq=[np.r_[np.ones(n), 0.0]], b_eq=[1],
                bounds=[(0, None)] * n + [(None, None)], method='highs')
    return r.fun
CORN = [((0, 0), (1, 1)), ((1, 0), (-1, 1)), ((0, 1), (1, -1)), ((1, 1), (-1, -1))]

def check1():
    worst = 0
    for t in np.linspace(0.01, np.pi / 2 - 0.01, 60):
        d = 0.3; s, c = np.sin(t), np.cos(t)
        w = width(clip(sq(0.4, 0.4, d, t), -1, 1, 0), 0)
        worst = max(worst, abs(w / d - (1 + s * c) / (s + c)))
    print('1. half-plane formula, max error', worst)

def check2():
    worst = 0; rng = np.random.default_rng(1)
    for it in range(3000):
        t = rng.uniform(0.01, np.pi / 4 - 0.01); s, c = np.sin(t), np.cos(t); u = s + c; d = 0.25
        E1, E2 = rng.uniform(0, 1.2, 2)
        e1, e2 = E1 * d / np.sqrt(2), E2 * d / np.sqrt(2)
        z = np.array([.5, .5]) + e1 * np.array([1, -1]) / np.sqrt(2) + e2 * np.array([-1, -1]) / np.sqrt(2)
        C = sq(z[0], z[1], d, t)
        # o must be outside C and C must miss the top sector for the decomposition; skip otherwise
        if all((C[(i+1)%4][0]-C[i][0])*(.5-C[i][1])-(C[(i+1)%4][1]-C[i][1])*(.5-C[i][0]) >= 0 for i in range(4)): continue
        if clip(clip(C, 1, -1, 0), -1, -1, -1): continue
        B = clip(clip(C, -1, 1, 0), 1, 1, 1); L = clip(C, 1, -1, 0); R = clip(C, -1, -1, -1)
        rows_g = width(B, 0) / d; cols_g = (width(L, 1) + width(R, 1)) / d
        rows_f = lam(E1, s, c, u) + lamm(E2, s, c, u); cols_f = kap(E1, s, c, u) + kapm(E2, s, c, u)
        if B: worst = max(worst, abs(rows_g - rows_f), abs(cols_g - cols_f))
    print('2. single-line formulas vs geometry, max error', worst)

def check3():
    S, C = sp.symbols('S C', positive=True)
    u = S + C; dl = C + S - 1
    f = u + (1 - C * dl / S) / u - (dl - S ** 2) / (C - S)
    print('3. cols - 1 at the R4 vertex =', sp.factor(sp.together(f - 1)))

def check4():
    worst = 9
    for t in np.linspace(0.001, np.pi / 4, 150):
        s, c = np.sin(t), np.cos(t); u = s + c
        for E1 in np.linspace(0, 1.2, 241):
            for E2 in np.linspace(0, 1.2, 241):
                v = max(lam(E1, s, c, u) + lamm(E2, s, c, u), kap(E1, s, c, u) + kapm(E2, s, c, u))
                worst = min(worst, v)
    print('4. min of max(rows, cols)/d over the grid', worst)

def best_total(C, d):
    dl = [linf(C, P, sg) for P, sg in CORN]
    A = []; b = []
    for i, j in itertools.combinations(range(4), 2):
        r = [0] * 4; r[i] = r[j] = 1; A.append(r); b.append(1)
    r = linprog([-1] * 4, A_ub=A, b_ub=b, bounds=[(0, max(0, x)) for x in dl], method='highs')
    return d - r.fun

def check5(starts=40):
    rng = np.random.default_rng(2); worst = 0
    def F(p):
        cx, cy, d, t = p; u = abs(np.cos(t)) + abs(np.sin(t))
        if d <= 0 or cx - d * u / 2 < 0 or cx + d * u / 2 > 1 or cy - d * u / 2 < 0 or cy + d * u / 2 > 1: return -9
        return best_total(sq(cx, cy, d, t), d)
    for rs in range(starts):
        t = rng.uniform(0, np.pi / 2); d = rng.uniform(.01, .6); u = np.cos(t) + np.sin(t)
        if d * u >= 1: continue
        p = np.array([*rng.uniform(d * u / 2, 1 - d * u / 2, 2), d, t]); f = F(p); st = .03
        for it in range(150):
            q = p + rng.normal(0, st, 4); g = F(q)
            if g > f: p, f = q, g
            if it % 40 == 39: st *= .5
        worst = max(worst, f)
    print('5. largest d + corner sides found', worst)

if __name__ == '__main__':
    check1(); check2(); check3(); check4()
    check5(int(sys.argv[1]) if len(sys.argv) > 1 else 40)
