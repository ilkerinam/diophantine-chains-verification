\\ Theorem 1.3: the rank-three subfamily k = (t-1)(t-3)/(32t), where
\\ {4k, 9k+3, 25k+5, 64k+16} = {a_3, a_4, a_5, a_6} is a rational Diophantine quadruple.
\\ PARI/GP 2.19.1.   Run:  gp -q 05_theorem_1_3.gp
default(realprecision, 40);

K = (t-1)*(t-3)/(32*t);
a = 9*K+3; b = 25*K+5; c = 64*K+16; w = (t^2-3)/(2*t);

print("== Quadruple and the point Q over Q(t)");
print("4k*a+1 = (6k+1)^2:  ", 4*K*a+1 == (6*K+1)^2);
print("4k*b+1 = (10k+1)^2: ", 4*K*b+1 == (10*K+1)^2);
print("4k*c+1 = w^2:       ", 4*K*c+1 == w^2);
{
print("Q = (4k, (6k+1)(10k+1)w) on E_{4,k}: ",
      ((6*K+1)*(10*K+1)*w)^2 == (4*K*a+1)*(4*K*b+1)*(4*K*c+1));
}

print("\n== Integral model: a = A/(32t), b = B/(32t), c = C/(32t)");
A = 3*(3*t^2+20*t+9); B = 5*(5*t^2+12*t+15); C = 64*(t+1)*(t+3);
print("A, B, C correct: ", [A/(32*t) == a, B/(32*t) == b, C/(32*t) == c]);
e = [-B*C, -A*C, -A*B];
print("e1-e2 = ", factor(e[1]-e[2]));
print("e2-e3 = ", factor(e[2]-e[3]));
print("e3-e1 = ", factor(e[3]-e[1]));

gtcheck(f, t0) = {
  my(fa = factor(f), irr = List(), cp = factor(content(f))[,1], g, h, d);
  for (m = 1, #fa~, if (poldegree(fa[m,1]) > 0, listput(irr, fa[m,1]/content(fa[m,1]))));
  forsubset(#irr, S,
    if (#S > 0,
      g = prod(u = 1, #S, irr[S[u]]);
      h = subst(g, t, t0);
      forsubset(#cp, CC,
        d = prod(u = 1, #CC, cp[CC[u]]);
        if (issquare(d*h) || issquare(-d*h), return(0)))));
  1;
}
gt(t0) = prod(i = 1, 3, gtcheck((e[i]-e[(i%3)+1])*(e[i]-e[((i+1)%3)+1]), t0));

spec(t0) = {
  my(k0 = subst(K,t,t0), a0 = 9*k0+3, b0 = 25*k0+5, c0 = 64*k0+16, N0 = a0*b0*c0, w0 = subst(w,t,t0), E, P, R, Q);
  E = ellinit([0, a0*b0+a0*c0+b0*c0, 0, N0*(a0+b0+c0), N0^2]);
  P = [0, N0];
  R = [N0*3/(40*(3*k0+1)), N0*7*(39*k0+11)/(40*(3*k0+1))];
  Q = [N0*4*k0, N0*(6*k0+1)*(10*k0+1)*w0];
  [E, [P, R, Q], k0];
}

print("\n== Lower bound: det of height matrix of P, R, Q at specializations");
{
foreach([7, 11, 13, 1/5, 2/7, 5, 9], t0,
  my(s = spec(t0)); print("t0 = ", t0, "  k0 = ", s[3], "  det = ", matdet(ellheightmatrix(s[1], s[2]))));
}

print("\n== Upper bound: Gusic-Tadic criterion, rank and torsion");
{
foreach([1/7, 5/2], t0,
  my(s = spec(t0));
  print("t0 = ", t0, "  k0 = ", s[3], "  criterion = ", gt(t0),
        "  rank bounds = ", ellrank(ellminimalmodel(s[1]))[1..2], "  torsion = ", elltors(s[1])[2]));
}
print("t0 = 7: criterion = ", gt(7), "   (fails, e.g. 10(t+1)(t+3)(5t+11)(11t+15) = 1840^2)");

print("\n== Value table at t0 = 1/7 (7^deg f * f(1/7))");
{
foreach([t+1, t+3, 5*t+11, 11*t+15, 3*t+13, 13*t+9, t^2+3, 3*t^2+20*t+9, 5*t^2+12*t+15], f,
  my(v = subst(f, t, 1/7)*7^poldegree(f)); print(f, " : ", v, " = ", factor(v)));
}
{
print("contents of (e_i-e_j)(e_i-e_l): ",
      vector(3, i, factor(content((e[i]-e[(i%3)+1])*(e[i]-e[((i+1)%3)+1])))));
}

print("\n== Section 6: rank-5 specializations");
{
foreach([11, 2/7, 7/4], t0,
  my(s = spec(t0)); print("t0 = ", t0, "  k0 = ", s[3], "  rank bounds = ", ellrank(ellminimalmodel(s[1]))[1..2]));
}
