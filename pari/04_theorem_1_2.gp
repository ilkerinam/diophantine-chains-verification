\\ Lemma 4.1 and Theorem 1.2: the linear relation along the chain a_n(k) = k F_n^2 + F_n F_{n-3}.
\\ PARI/GP 2.19.1.   Run:  gp -q 04_theorem_1_2.gp
an(n) = k*fibonacci(n)^2 + fibonacci(n)*fibonacci(n-3);
{
  for (n = 1, 20,
    my(al = fibonacci(n+1)*fibonacci(n+2), be = fibonacci(n)*fibonacci(n+2), ga = -fibonacci(n)*fibonacci(n+1),
       rel = al*an(n) + be*an(n+1) + ga*an(n+2),
       minor = fibonacci(n)^2*fibonacci(n+1)*fibonacci(n-2) - fibonacci(n+1)^2*fibonacci(n)*fibonacci(n-3),
       s = al + be + ga);
    if (rel != 0, error("relation (6) fails at n = ", n));
    if (minor != -2*(-1)^n*fibonacci(n)*fibonacci(n+1), error("minor identity fails at n = ", n));
    if (s != 2*fibonacci(n+1)^2 - (-1)^n, error("alpha+beta+gamma identity fails at n = ", n));
    if (issquare(s), print("n = ", n, ": 2F_{n+1}^2 - (-1)^n = ", s, " is a square")));
  print("Relation (6), the 2x2 minor and alpha+beta+gamma = 2F_{n+1}^2-(-1)^n checked for 1 <= n <= 20;");
  print("a square occurs only for n = 4 (as proved via Alekseyev's theorem).");
}
