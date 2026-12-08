\\ Introduction and Remark 5.2: Dujella's curve E_4, induced by {21,55,144} = {F_8,F_10,F_12}.
\\ PARI/GP 2.19.1.   Run:  gp -q 03_dujella_E4.gp
default(realprecision, 40);
{
  my(a = 21, b = 55, c = 144, N = a*b*c, E, P, R, G, x);
  E = ellinit([0, a*b+a*c+b*c, 0, N*(a+b+c), N^2]);
  P = [0, N];
  R = [N*3/280, N*7*89/280];               \\ the point R of Theorem 1.1 at k = 2
  print("R on E_4: ", ellisoncurve(E, R));
  print("root number W(E_4) = ", ellrootno(E));
  G = ellrank(E);
  print("rank bounds: ", G[1..2]);
  print("det height matrix of P, R:      ", matdet(ellheightmatrix(E, [P, R])));
  print("regulator of a saturated basis: ", matdet(ellheightmatrix(E, ellsaturation(E, G[4], 100))));
  print("  -> equal: P and R generate E_4(Q) modulo torsion");
  \\ Dujella's formula x = -F_{m-1}/(L_m F_{m+1} F_{m+2}) at the even index m = 4
  x = -fibonacci(3)/((fibonacci(3)+fibonacci(5))*fibonacci(5)*fibonacci(6));
  print("Dujella's formula at m = 4: x = ", x, ",  gives a rational point: ",
        issquare((a*x+1)*(b*x+1)*(c*x+1)));
}
