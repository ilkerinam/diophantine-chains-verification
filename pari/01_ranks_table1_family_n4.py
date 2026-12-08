"""Section 6: Table 1 and the rank distribution of E_{4,k}, 1 <= k <= 100.

Recomputes rank E_{n,k}(Q) for 1<=n<=6, 2<=k<=31 (Table 1) and rank E_{4,k}(Q)
for 1<=k<=100 with PARI/GP's ellrank, together with the root numbers, and compares
everything with the values printed in the paper.

Requirements: Python 3 and cypari2 (PARI/GP 2.19.1).
Usage:        python3 01_ranks_table1_family_n4.py
Writes:       outputs/table1.tsv, outputs/family_n4.tsv, outputs/01_summary.txt
Each .tsv line: n k rank_lower rank_upper root_number
"""
import os
import cypari2

pari = cypari2.Pari()
pari.allocatemem(6 * 10**8)
pari.default("parisizemax", 2 * 10**9)
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "outputs")
os.makedirs(OUT, exist_ok=True)


def fib(n):
    return int(pari.fibonacci(n))  # PARI handles negative indices


def a(n, k):  # a_n(k) = k F_n^2 + F_n F_{n-3}
    return k * fib(n) ** 2 + fib(n) * fib(n - 3)


def curve(n, k):
    """E_{n,k}: y^2 = (ax+1)(bx+1)(cx+1) in the model Y^2=(X+bc)(X+ac)(X+ab)."""
    x, y, z = a(n, k), a(n + 1, k), a(n + 2, k)
    N = x * y * z
    E = pari.ellinit([0, x*y + x*z + y*z, 0, N * (x + y + z), N * N])
    return pari.ellminimalmodel(E)


def rank(E):
    for effort in (0, 2, 4):
        r = pari.ellrank(E, effort)
        lo, hi = int(r[0]), int(r[1])
        if lo == hi:
            break
    return lo, hi


# ---- values printed in the paper -------------------------------------------
TABLE1 = """1 1 1 2 1 2 1 1 1 2 2 1 1 3 2 2 1 1 2 2 2 2 2 1 2 1 2 1 1 2 3
2 1 1 2 2 2 1 2 1 2 2 1 1 1 2 1 2 1 1 2 1 2 3 1 1 3 1 1 2 2 1
3 2 2 1 1 1 1 2 1 2 2 2 3 3 2 3 3 2 2 1 1 3 2 2 3 4 4 3 2 1 3
4 2 3 3 3 2 3 3 3 3 3 2 2 3 2 3 3 3 4 3 3 3 2 2 3 2 3 3 3 2 3
5 3 1 3 3 3 4 2 1 3 2 2 1 2 2 2 1 2 1 2 1 2 1 1 2 2 1 3 2 2 1
6 1 1 2 2 1 1 1 4 3 2 1 1 3 3 2 3 2 1 2 1 2 2 2 1 2 2 2 2 1 1"""
PAPER_T1 = {}
for row in TABLE1.splitlines():
    v = list(map(int, row.split()))
    for i, r in enumerate(v[1:]):
        PAPER_T1[(v[0], i + 2)] = r
RANK4 = {19, 33, 35, 38, 42, 44, 47, 49, 56, 61, 63, 64, 68, 73, 78, 80, 85, 87, 93, 97, 98}
RANK5 = {50, 62, 84, 100}

summary = []
# ---- Table 1 ----------------------------------------------------------------
bad, unresolved = [], []
with open(os.path.join(OUT, "table1.tsv"), "w") as f:
    for n in range(1, 7):
        for k in range(2, 32):
            E = curve(n, k)
            lo, hi = rank(E)
            W = int(pari.ellrootno(E))
            f.write(f"{n} {k} {lo} {hi} {W}\n")
            if lo != hi:
                unresolved.append((n, k, lo, hi))
            if not lo == hi == PAPER_T1[(n, k)]:
                bad.append((n, k, PAPER_T1[(n, k)], lo, hi))
summary.append(f"Table 1 (180 curves): mismatches with paper = {bad}, unresolved = {unresolved}")

# ---- family n = 4, 1 <= k <= 100 --------------------------------------------
bad, unresolved, parity, dist = [], [], [], {}
with open(os.path.join(OUT, "family_n4.tsv"), "w") as f:
    for k in range(1, 101):
        E = curve(4, k)
        lo, hi = rank(E)
        W = int(pari.ellrootno(E))
        f.write(f"4 {k} {lo} {hi} {W}\n")
        expected = 4 if k in RANK4 else 5 if k in RANK5 else (2 if W == 1 else 3)
        if lo != hi:
            unresolved.append((k, lo, hi))
        if not lo == hi == expected:
            bad.append((k, expected, lo, hi, W))
        if (lo % 2 == 0) != (W == 1):
            parity.append(k)
        dist[(lo, W)] = dist.get((lo, W), 0) + 1
summary.append(f"Family n=4 (k<=100): mismatches with paper = {bad}, unresolved = {unresolved}, "
               f"parity violations = {parity}")
summary.append("Distribution (rank, W): count = " + str(sorted(dist.items())) +
               "   [paper: (2,+1):24, (3,-1):51, (4,+1):21, (5,-1):4]")

text = f"PARI/GP {pari.version()}\n" + "\n".join(summary) + "\n"
open(os.path.join(OUT, "01_summary.txt"), "w").write(text)
print(text)
