// Theorem 1.3: the rank-three subfamily k = (t-1)(t-3)/(32t) of E_{4,k},
// where {4k, 9k+3, 25k+5, 64k+16} = {a_3, a_4, a_5, a_6} is a rational Diophantine quadruple.
// Output obtained by the authors: outputs/theorem_1_3.out

// ---------- Quadruple and the points P, R, Q over Q(t) ----------
Qt<t> := FunctionField(Rationals());
k := (t-1)*(t-3)/(32*t);
a := 9*k+3; b := 25*k+5; c := 64*k+16;
w := (t^2-3)/(2*t);
assert 4*k*c + 1 eq w^2;
assert 4*k*a + 1 eq (6*k+1)^2 and 4*k*b + 1 eq (10*k+1)^2;

// Model Y^2 = (X+bc)(X+ac)(X+ab), X = abc*x, Y = abc*y
N := a*b*c;
E := EllipticCurve([0, a*b+a*c+b*c, 0, N*(a+b+c), N^2]);
P := E![0, N];
R := E![N*3/(40*(3*k+1)), N*7*(39*k+11)/(40*(3*k+1))];
Q := E![N*4*k, N*(6*k+1)*(10*k+1)*w];
print "P, R, Q lie on E over Q(t)";

// ---------- Specialization at t0 ----------
Spec := function(t0)
  k0 := (t0-1)*(t0-3)/(32*t0);
  a0 := 9*k0+3; b0 := 25*k0+5; c0 := 64*k0+16; N0 := a0*b0*c0;
  w0 := (t0^2-3)/(2*t0);
  E0 := EllipticCurve([0, a0*b0+a0*c0+b0*c0, 0, N0*(a0+b0+c0), N0^2]);
  P0 := E0![0, N0];
  R0 := E0![N0*3/(40*(3*k0+1)), N0*7*(39*k0+11)/(40*(3*k0+1))];
  Q0 := E0![N0*4*k0, N0*(6*k0+1)*(10*k0+1)*w0];
  return E0, [P0, R0, Q0], k0;
end function;

// ---------- Lower bound: nonzero regulator at one specialization ----------
for t0 in [7, 11, 13, 1/5, 2/7, 5, 9] do
  E0, pts := Spec(t0);
  printf "t = %o   det = %o\n", t0, Determinant(HeightPairingMatrix(pts));
end for;

// ---------- Gusic-Tadic criterion on the integral model ----------
ZT<T> := PolynomialRing(Integers());   // (named ZT to avoid a clash with the point R)
A := 3*(3*T^2+20*T+9); B := 5*(5*T^2+12*T+15); C := 64*(T+1)*(T+3);
e := [-B*C, -A*C, -A*B];
GT := function(t0)
  for i in [1..3] do
    j := i mod 3 + 1; l := (i+1) mod 3 + 1;
    f := (e[i]-e[j])*(e[i]-e[l]);
    irr := {fa[1] : fa in Factorization(f) | Degree(fa[1]) gt 0};
    ps := Set(PrimeDivisors(Content(f)));
    for S in Subsets(irr) do
      if #S eq 0 then continue; end if;
      h := Evaluate(ChangeRing(&*S, Rationals()), t0);
      for D in Subsets(ps) do
        d := #D eq 0 select 1 else &*D;
        if IsSquare(d*h) or IsSquare(-d*h) then
          return false, <i, S, d>;
        end if;
      end for;
    end for;
  end for;
  return true, 0;
end function;
ok, why := GT(1/7); print "t0 = 1/7 criterion:", ok;
ok, why := GT(7);   print "t0 = 7 criterion:", ok, why;   // expected: false

// ---------- Upper bound: t0 = 1/7 (used in the proof) and 5/2 (Remark 5.3) ----------
for t0 in [1/7, 5/2] do
  E0, pts, k0 := Spec(t0);
  assert Discriminant(E0) ne 0;
  lo, hi := RankBounds(MinimalModel(E0));
  printf "t0 = %o  k0 = %o  GT = %o  rank in [%o, %o]  torsion = %o\n",
         t0, k0, GT(t0), lo, hi, Invariants(TorsionSubgroup(E0));
end for;

// ---------- Specializations used in the text ----------
for t0 in [7, 11, 2/7, 7/4] do
  E0, pts, k0 := Spec(t0);
  lo, hi := RankBounds(MinimalModel(E0));
  printf "t0 = %o  k0 = %o  rank in [%o, %o]\n", t0, k0, lo, hi;
end for;

// ---------- Remark 5.3: Q - P lies in 2E (checked at t0 = 7) ----------
E0, pts := Spec(7);
print DivisionPoints(pts[3] - pts[1], 2);
