function verifyCauchyProblem()
%VERIFYCAUCHYPROBLEM Check the grid, initial condition and both solutions.
    [x, yExact, yNumeric] = solveCauchyProblem();
    assert(isequal(size(x), [401, 1]) && isequal(size(x), size(yExact), size(yNumeric)));
    assert(x(1) == -0.95 && x(end) == 0.95 && all(diff(x) > 0));
    assert(all(abs(diff(x) - 0.95/200) < 8*eps), 'The sampling grid must be uniform.');
    assert(x(201) == 0 && yExact(201) == 0 && yNumeric(201) == 0);
    assert(all(isfinite(yExact)) && all(isfinite(yNumeric)));

    % Substitute t = s*x to integrate both branches over the same [0, 1].
    % Each scalar s gives one integrand value per grid point, including x = 0.
    primitive = integral(@(s) x .* cos(s*x).^4, 0, 1, ...
        'ArrayValued', true, 'AbsTol', 1e-14, 'RelTol', 1e-13);
    reference = (x - 1) ./ (x + 1) .* primitive;
    [maxDeviation, k] = max(abs(yExact - reference));
    assert(maxDeviation < 1e-11, ...
        'Exact solution differs from quadrature by %.3g at x = %.6g.', maxDeviation, x(k));

    maxError = max(abs(yNumeric - yExact));
    assert(maxError < 1e-7, 'ode45 disagrees with the exact solution.');
    fprintf('Passed on %d points. Maximum absolute error = %.3g\n', numel(x), maxError);
end
