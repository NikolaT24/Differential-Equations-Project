# A Cauchy problem with two singular points

This MATLAB example compares `ode45` with the exact solution of a first-order differential equation. Write **h(x) = (x − 1)/(x + 1)**. The initial value problem is

> **y′(x) = 2y(x)/(x² − 1) + h(x) cos⁴ x**
>
> **y(0) = 0**

The coefficients are singular at **x = ±1**, so the largest interval containing the initial point is **(−1, 1)**. The solution grows without bound as x approaches −1 from the right and tends to zero as x approaches 1 from the left.

## Run the comparison

Open the repository folder in MATLAB. No additional toolboxes are required.

```matlab
solveCauchyProblem
verifyCauchyProblem
```

The [solver](solveCauchyProblem.m) plots the exact curve, samples from `ode45` and the absolute error. It integrates from zero in both directions, stops at ±0.95 and includes the origin only once. The combined grid contains 401 equally spaced points.

To work with the three column vectors without opening a figure, request the outputs directly.

```matlab
[x, yExact, yNumeric] = solveCauchyProblem();
maxError = max(abs(yNumeric - yExact))
```

| Sample x | Exact solution, rounded to eight decimals |
| ---: | ---: |
| −0.95 | 22.37447405 |
| 0 | 0.00000000 |
| 0.95 | −0.01471037 |

## Derivation

The derivative **h′(x) = 2h(x)/(x² − 1)** cancels the term proportional to y when we substitute **y = hu**. Since **h(0) = −1**, the initial condition gives **u(0) = 0**. We only need to integrate **u′(x) = cos⁴ x**.

Using the double-angle identity twice gives

> **u(x) = 3x/8 + sin(2x)/4 + sin(4x)/32**

The exact solution is **y(x) = h(x) u(x)**.

## Verification

The [test function](verifyCauchyProblem.m) checks the grid spacing, initial condition and finiteness of both solutions. It also checks the exact formula independently by numerical quadrature at all 401 points.

Substituting **t = sx** puts every integral on the same interval. MATLAB can then evaluate all points in a single array-valued call.

> **u(x) = ∫₀¹ x cos⁴(sx) ds**

The factor **x** preserves the sign on the negative branch. After multiplying by **h(x)**, the quadrature result must agree with the exact formula within **10⁻¹¹**. The maximum absolute error of `ode45` across the grid must stay below **10⁻⁷**.

[GitHub Actions](.github/workflows/verify.yml) runs the same check in MATLAB on every push and pull request.
