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
| Remark 5.1 | criterion and rank 2 at `k0 = 23, 26, 34, 41, 43, 58`
