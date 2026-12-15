function verifyCauchyProblem()
%VERIFYCAUCHYPROBLEM Check the grid, initial condition and both solutions.
    [x, yExact, yNumeric] = solveCauchyProblem();
    assert(isequal(size(x), [401, 1]) && isequal(size(x), size(yExact), size(yNumeric)));
    assert(x(1) == -0.95 && x(end) == 0.95 && all(diff(x) > 0));
    assert(x(201) == 0 && yExact(201) == 0 && yNumeric(201) == 0);
    assert(all(isfinite(yExact)) && all(isfinite(yNumeric)));

    % Check the antiderivative independently by numerical quadrature.
    for k = [1, 101, 301, 401]
        t = x(k);
        reference = (t - 1)/(t + 1) * integral(@(s) cos(s).^4, 0, t);
        assert(abs(yExact(k) - reference) < 1e-11);
    end

    maxError = max(abs(yNumeric - yExact));
    assert(maxError < 1e-7, 'ode45 disagrees with the exact solution.');
    fprintf('Passed on %d points. Maximum absolute error = %.3g\n', numel(x), maxError);
end
