# A Cauchy problem with two singular points

Compare a closed-form solution with MATLAB's `ode45` for

$$
y'(x)=\frac{2y(x)}{x^2-1}+\frac{x-1}{x+1}\cos^4 x,
\qquad y(0)=0.
$$

The coefficients are singular at $x=\pm1$. The maximal interval containing the initial point is $(-1,1)$. The program integrates from zero in both directions and stops at $\pm0.95$. It plots the solution and the absolute error at 401 sample points.

## Run

In MATLAB, set the current folder to this repository. Only base MATLAB is required.

```matlab
solveCauchyProblem
verifyCauchyProblem
```

For the data without a plot, use `[x, yExact, yNumeric] = solveCauchyProblem();`. The check verifies the grid and initial value, compares four exact values with independent quadrature, and requires the maximum absolute difference from `ode45` to stay below $10^{-7}$.

## Derivation

Set $h(x)=(x-1)/(x+1)$. Since $h'(x)=2h(x)/(x^2-1)$, substituting $y=hu$ gives $u'(x)=\cos^4 x$ and $u(0)=0$. Integrating yields

$$
y(x)=\frac{x-1}{x+1}\left(\frac{3x}{8}+\frac{\sin(2x)}{4}+\frac{\sin(4x)}{32}\right).
$$

As a quick check, $y(-0.95)\approx22.37447405$ and $y(0.95)\approx-0.01471037$.
