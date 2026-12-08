\\ Theorem 1.1 and Section 5: the family E_{4,k}, {a,b,c} = {9k+3, 25k+5, 64k+16}.
\\ PARI/GP 2.19.1.   Run:  gp -q 02_theorem_1_1.gp
default(realprecision, 40);

a = 9*k+3; b = 25*k+5; c = 64*k+16; N = a*b*c;
F(x) = (a*x+1)*(b*x+1)*(c*x+1);

print("== Diophantine triple and relation 40a+24b-15c = 0");
print("ab+1 = (15k+4)^2: ", a*b+1 == (15*k+4)^2);
print("ac+1 = (24k+7)^2: ", a*c+1 == (24*k+7)^2);
print("bc+1 = (40k+9)^2: ", b*c+1 == (40*k+9)^2);
print("40a+24b-15c = 0:  ", 40*a+24*b-15*c == 0);

print("\n== The points R1, R2, R3 over Q(k)");
x1 = 3/(40*(3*k+1));  y1 = 7*(39*k+11)/(40*(3*k+1));
x2 = 5/(24*(5*k+1));  y2 = 7*(55*k+13)/(24*(5*k+1));
x3 = -4/(15*(4*k+1)); y3 = 7*(8*k+1)/(15*(4*k+1));
print("R1, R2, R3 on the curve: ", [y1^2 == F(x1), y2^2 == F(x2), y3^2 == F(x3)]);

\\ relations (eq:Rrel) via collinearity on Y^2 = (X+bc)(X+ac)(X+ab), X = N x, Y = N y
pt(x,y) = [N*x, N*y];
R1 = pt(x1,y1); R2 = pt(x2,y2); R3 = pt(x3,y3);
Ta = [-b*c, 0]; Tb = [-a*c, 0]; Tc = [-a*b, 0];
neg(P) = [P[1], -P[2]];
coll(P1,P2,P3) = (P2[2]-P1[2])*(P3[1]-P1[1]) == (P3[2]-P1[2])*(P2[1]-P1[1]);
print("R1+R2 = Tc: ", coll(R1, R2, Tc));
print("R1-R3 = Tb: ", coll(R1, neg(R3), Tb));
print("R2+R3 = Ta: ", coll(R2, R3, Ta));

print("\n== Model and factorizations of e_i - e_j");
e = [-b*c, -a*c, -a*b];
print("e1-e2 = ", factor(e[1]-e[2]));
print("e2-e3 = ", factor(e[2]-e[3]));
print("e3-e1 = ", factor(e[3]-e[1]));
lam = (e[3]-e[1])/(e[2]-e[1]);
print("Legendre parameter lambda = ", lam, "   (non-constant)");

\\ Gusic-Tadic criterion at an integer or rational k0: returns 1 if it holds
gtcheck(f, k0) = {
  my(fa = factor(f), irr = List(), cp = factor(content(f))[,1], g, h, d);
  for (m = 1, #fa~, if (poldegree(fa[m,1]) > 0, listput(irr, fa[m,1]/content(fa[m,1]))));
  forsubset(#irr, S,
    if (#S > 0,
      g = prod(u = 1, #S, irr[S[u]]);
      h = subst(g, k, k0);
      forsubset(#cp, C,
        d = prod(u = 1, #C, cp[C[u]]);
        if (issquare(d*h) || issquare(-d*h), return(0)))));
  1;
}
gt(k0) = prod(i = 1, 3, gtcheck((e[i]-e[(i%3)+1])*(e[i]-e[((i+1)%3)+1]), k0));

mk(k0) = my(A=subst(a,k,k0), B=subst(b,k,k0), C=subst(c,k,k0), M=A*B*C); ellinit([0, A*B+A*C+B*C, 0, M*(A+B+C), M^2]);

print("\n== Specialization k0 = 13 (proof of Theorem 1.1)");
{
  my(E = mk(13), M = subst(N,k,13), P = [0, M], R = [M*subst(x1,k,13), M*subst(y1,k,13)]);
  print("Gusic-Tadic criterion holds: ", gt(13));
  print("det height matrix of P, R: ", matdet(ellheightmatrix(E, [P, R])));
  print("torsion: ", elltors(E)[2], "   rank bounds: ", ellrank(ellminimalmodel(E))[1..2]);
}

print("\n== Why k0 = 13: rank-2 values k0 < 13 fail the criterion");
foreach([1, 2, 6, 12], k0, print("k0 = ", k0, ": criterion holds = ", gt(k0), ",  4k0+1 = ", 4*k0+1));

print("\n== Remark 5.1");
{
foreach([23, 26, 34, 41, 43, 58], k0,
  print("k0 = ", k0, ": criterion = ", gt(k0), ", rank bounds = ", ellrank(ellminimalmodel(mk(k0)))[1..2]));
}
