// Theorem 1.1, Section 5 and Section 6 (Table 1, family n = 4) in Magma.
// Run:  magma theorem_1_1_and_section_6.m > outputs/theorem_1_1_and_section_6.out

// ---------- Chain a_n(k) = k F_n^2 + F_n F_{n-3} ----------
Fib := function(n)
  if n ge 0 then return Fibonacci(n); end if;
  m := -n;                                   // F_{-m} = (-1)^(m+1) F_m
  return (-1)^(m+1) * Fibonacci(m);
end function;
an := func< n, k | k*Fib(n)^2 + Fib(n)*Fib(n-3) >;

// E_{n,k}: y^2 = (ax+1)(bx+1)(cx+1), in the model Y^2 = (X+bc)(X+ac)(X+ab)
Curve := function(a, b, c)
  N := a*b*c;
  return EllipticCurve([0, a*b+a*c+b*c, 0, N*(a+b+c), N^2]);
end function;
Enk := func< n, k | Curve(an(n,k), an(n+1,k), an(n+2,k)) >;

// =====================================================================
print "== Section 5: the points R1, R2, R3 over Q(k)";
Qk<k> := FunctionField(Rationals());
a := 9*k+3; b := 25*k+5; c := 64*k+16; N := a*b*c;
E := Curve(a, b, c);
pt := func< x, y | E![N*x, N*y] >;
R1 := pt(3/(40*(3*k+1)),  7*(39*k+11)/(40*(3*k+1)));
R2 := pt(5/(24*(5*k+1)),  7*(55*k+13)/(24*(5*k+1)));
R3 := pt(-4/(15*(4*k+1)), 7*(8*k+1)/(15*(4*k+1)));
Ta := E![-b*c, 0]; Tb := E![-a*c, 0]; Tc := E![-a*b, 0];
print "R1 + R2 = Tc:", R1 + R2 eq Tc;
print "R1 - R3 = Tb:", R1 - R3 eq Tb;
print "R2 + R3 = Ta:", R2 + R3 eq Ta;

// =====================================================================
print "";
print "== Gusic-Tadic criterion for E_{4,k}";
Zk<K> := PolynomialRing(Integers());
A := 9*K+3; B := 25*K+5; C := 64*K+16;
e := [-B*C, -A*C, -A*B];
GT := function(k0)
  for i in [1..3] do
    j := i mod 3 + 1; l := (i+1) mod 3 + 1;
    f := (e[i]-e[j])*(e[i]-e[l]);
    irr := {fa[1] : fa in Factorization(f) | Degree(fa[1]) gt 0};
    ps := Set(PrimeDivisors(Content(f)));
    for S in Subsets(irr) do
      if #S eq 0 then continue; end if;
      h := Evaluate(ChangeRing(&*S, Rationals()), k0);
      for D in Subsets(ps) do
        d := #D eq 0 select 1 else &*D;
        if IsSquare(d*h) or IsSquare(-d*h) then return false; end if;
      end for;
    end for;
  end for;
  return true;
end function;

print "k0 = 13 (proof of Theorem 1.1):";
E13 := Enk(4, 13);
P13 := E13![0, 120*330*848];
N13 := 120*330*848;
R13 := E13![N13*3/(40*40), N13*7*(39*13+11)/(40*40)];
lo, hi := RankBounds(MinimalModel(E13));
printf "  criterion = %o, det(P,R) = %o, rank in [%o, %o], torsion = %o\n",
       GT(13), Determinant(HeightPairingMatrix([P13, R13])), lo, hi,
       Invariants(TorsionSubgroup(E13));

print "Rank-2 values below 13 (criterion should fail):";
for k0 in [1, 2, 6, 12] do
  printf "  k0 = %o: criterion = %o\n", k0, GT(k0);
end for;

print "Remark 5.1:";
for k0 in [23, 26, 34, 41, 43, 58] do
  lo, hi := RankBounds(MinimalModel(Enk(4, k0)));
  printf "  k0 = %o: criterion = %o, rank in [%o, %o]\n", k0, GT(k0), lo, hi;
end for;

// =====================================================================
print "";
print "== Table 1: rank E_{n,k}(Q), 1 <= n <= 6, 2 <= k <= 31";
for n in [1..6] do
  row := [];
  for k0 in [2..31] do
    lo, hi := RankBounds(MinimalModel(Enk(n, k0)));
    Append(~row, lo eq hi select IntegerToString(lo) else Sprintf("[%o,%o]", lo, hi));
  end for;
  printf "n = %o: %o\n", n, row;
end for;

// =====================================================================
print "";
print "== Family n = 4, 1 <= k <= 100: rank and root number";
// The paper states: unconditional for k <= 69, assuming GRH for 70 <= k <= 100.
// If the unconditional computation is too slow for k >= 70, uncomment the next
// line before the loop reaches k = 70 (or run that range separately with it):
// SetClassGroupBounds("GRH");
counts := AssociativeArray();
for k0 in [1..100] do
  Ek := MinimalModel(Enk(4, k0));
  lo, hi := RankBounds(Ek);
  W := RootNumber(Ek);
  printf "k = %o: rank in [%o, %o], W = %o\n", k0, lo, hi, W;
  key := Sprintf("rank %o, W = %o", lo, W);
  counts[key] := IsDefined(counts, key) select counts[key] + 1 else 1;
end for;
print "Distribution:";
for key in Keys(counts) do printf "  %o : %o\n", key, counts[key]; end for;
