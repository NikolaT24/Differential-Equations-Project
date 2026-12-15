# A Cauchy problem with two singular points

This MATLAB example compares `ode45` with the exact solution of the initial value problem

$$
y'(x)=\frac{2y(x)}{x^2-1}+\frac{x-1}{x+1}\cos^4 x,
\qquad y(0)=0.
$$

The coefficients are singular at $x=\pm1$, so the largest interval containing the initial point is $(-1,1)$. The solution behaves very differently near the two ends. Its magnitude grows without bound as $x$ approaches $-1$ from the right and tends to zero as $x$ approaches $1$ from the left.

## Run the comparison

Open the repository folder in MATLAB. No additional toolboxes are required.

```matlab
solveCauchyProblem
verifyCauchyProblem
```

The [solver](solveCauchyProblem.m) plots the exact curve, samples from `ode45` and the absolute error. It integrates from zero in both directions, stops at $\pm0.95$ and includes the origin only once. The combined grid contains 401 points.

To work with the three column vectors without opening a figure, request the outputs directly.

```matlab
[x, yExact, yNumeric] = solveCauchyProblem();
maxError = max(abs(yNumeric - yExact))
```

| Sample $x$ | Exact solution, rounded to eight decimals |
| ---: | ---: |
| $-0.95$ | 22.37447405 |
| $0$ | 0.00000000 |
| $0.95$ | −0.01471037 |

## Derivation

Let $h(x)=(x-1)/(x+1)$. Since $h'(x)=2h(x)/(x^2-1)$, substituting $y=hu$ cancels the term proportional to $y$. This leaves $u'(x)=\cos^4 x$ with $u(0)=0$. Integrating gives

$$
y(x)=\frac{x-1}{x+1}\left(\frac{3x}{8}+\frac{\sin(2x)}{4}+\frac{\sin(4x)}{32}\right).
$$

## Verification

The [test function](verifyCauchyProblem.m) checks the grid, initial condition and finiteness of both solutions. At four sample points it independently evaluates $h(x)\int_0^x\cos^4 t\,dt$ by numerical quadrature and requires agreement within $10^{-11}$. The maximum absolute error of `ode45` across the grid must stay below $10^{-7}$.

[GitHub Actions](.github/workflows/verify.yml) runs the same check in MATLAB on every push and pull request.
