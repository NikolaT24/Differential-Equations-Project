function [x, yExact, yNumeric] = solveCauchyProblem()
%SOLVECAUCHYPROBLEM Compare an exact solution with ode45 on (-1, 1).
%   Call without outputs for a plot, or request three column vectors for
%   the sample points, exact solution and numerical solution, respectively.

    h = @(t) (t - 1) ./ (t + 1);
    rhs = @(t, y) 2 .* y ./ (t.^2 - 1) + h(t) .* cos(t).^4;

    % Both integrations start at the initial condition, away from the poles.
    gridHalf = linspace(0, 0.95, 201);
    options = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);
    [xLeft, yLeft] = ode45(rhs, -gridHalf, 0, options);
    [xRight, yRight] = ode45(rhs, gridHalf, 0, options);

    % Reverse the left branch and include the shared origin only once.
    x = [flipud(xLeft(2:end)); xRight];
    yNumeric = [flipud(yLeft(2:end)); yRight];

    % Substituting y = h(x) u(x) leaves u' = cos(x)^4 and u(0) = 0.
    u = 3*x/8 + sin(2*x)/4 + sin(4*x)/32;
    yExact = h(x) .* u;

    if nargout == 0
        figure('Name', 'Cauchy problem');
        subplot(2, 1, 1);
        samples = 1:10:numel(x);
        plot(x, yExact, '-', 'LineWidth', 1.5);
        hold on;
        plot(x(samples), yNumeric(samples), 'o', 'MarkerSize', 4);
        hold off;
        grid on;
        ylabel('y(x)');
        title('Solution through y(0) = 0');
        legend('Exact', 'ode45', 'Location', 'best');

        subplot(2, 1, 2);
        plot(x, abs(yNumeric - yExact), 'LineWidth', 1.25);
        grid on;
        xlabel('x');
        ylabel('Absolute error');
    end
end
