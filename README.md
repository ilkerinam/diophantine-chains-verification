# Diophantine chains and elliptic curves of rank two and three — verification

Scripts and outputs verifying the computations in

> S. Lee and I. Inam, *Diophantine chains and elliptic curves of rank two and three*.

All rank computations were done with **PARI/GP 2.19.1** (`ellrank`) and independently
confirmed with **Magma** (`RankBounds`).

## Layout

```
pari/
  01_ranks_table1_family_n4.py   Table 1 and the rank distribution of E_{4,k}, k <= 100
  02_theorem_1_1.gp              Theorem 1.1 and Section 5 (points R_i, k0 = 13, Remark 5.1)
  03_dujella_E4.gp               Dujella's curve E_4: P and R generate E_4(Q) mod torsion
  04_theorem_1_2.gp              Lemma 4.1 and Theorem 1.2 (numerical check, n <= 20)
  05_theorem_1_3.gp              Theorem 1.3: the rank-three subfamily
  outputs/                       output of each script (PARI/GP 2.19.1)
magma/
  theorem_1_1_and_section_6.m    Section 5, k0 = 13, Table 1, family n=4 (k <= 100)
  theorem_1_3.m                  Theorem 1.3 in Magma
  outputs/theorem_1_1_and_section_6.out   Magma output obtained by the authors
  outputs/theorem_1_3.out        Magma output obtained by the authors
```

## Where each statement of the paper is checked

| Paper | What is checked | PARI/GP | Magma |
|---|---|---|---|
| Table 1 | `rank E_{n,k}(Q)`, `1<=n<=6`, `2<=k<=31` (180 curves, all bounds tight) | `01` | `theorem_1_1_and_section_6.m` |
| §6, family `n=4` | ranks and root numbers for `k<=100`; distribution 24/51/21/4; parity | `01` | `theorem_1_1_and_section_6.m` |
| Thm 1.1(i), §5 | `R_1,R_2,R_3` on the curve over `Q(k)`; `R_1+R_2=T_c`, `R_1-R_3=T_b`, `R_2+R_3=T_a` | `02` | `theorem_1_1_and_section_6.m` |
| Thm 1.1(i)–(ii) | `k0=13`: Gusić–Tadić criterion, `det ≈ 8.761`, rank 2, torsion `Z/2×Z/2` | `02` | `theorem_1_1_and_section_6.m` |
| §5 | criterion fails at the rank-2 values `k0 = 1, 2, 6, 12` | `02` | `theorem_1_1_and_section_6.m` |
| Remark 5.1 | criterion and rank 2 at `k0 = 23, 26, 34, 41, 43, 58` | `02` | `theorem_1_1_and_section_6.m` |
| Thm 1.1(iii) | Legendre parameter `λ` non-constant | `02` | – |
| Intro, §1 | `E_4`: `det(P,R) ≈ 6.355` equals the saturated regulator; `W(E_4)=+1` | `03` | – |
| Remark 5.2 | Dujella's formula gives no point for `m=4` (`x=-1/140`) | `03` | – |
| Lemma 4.1, Thm 1.2 | relation (6), the `2×2` minor, `α+β+γ = 2F_{n+1}^2-(-1)^n` | `04` | – |
| Thm 1.3 | quadruple, point `Q` over `Q(t)`, integral model and factorizations | `05` | `theorem_1_3.m` |
| Thm 1.3, lower bound | `det(P,R,Q) ≈ 30.22` at `t0=7` (and other `t0`) | `05` | `theorem_1_3.m` |
| Thm 1.3, upper bound | criterion, rank 3, torsion at `t0=1/7`; value table at `t0=1/7` | `05` | `theorem_1_3.m` |
| Remark 5.3 | criterion and rank 3 at `t0=5/2`; `Q-P ∈ 2E` | `05` | `theorem_1_3.m` |
| §6 | rank 5 at `t0 = 11, 2/7, 7/4` | `05` | `theorem_1_3.m` |

## Running

PARI/GP scripts:

```
gp -q pari/02_theorem_1_1.gp
```

The Python script needs `cypari2` (`pip install cypari2`):

```
python3 pari/01_ranks_table1_family_n4.py
```

Magma:

```
magma magma/theorem_1_1_and_section_6.m > magma/outputs/theorem_1_1_and_section_6.out
magma magma/theorem_1_3.m
```

## Note on the use of AI

As stated in the acknowledgments of the paper, the AI system Claude Opus 5.5 (Anthropic)
was used in the exploratory computations, in finding the main constructions and in drafting.
All results were checked independently by the authors with PARI/GP and Magma; the scripts in
this repository are part of that verification.
