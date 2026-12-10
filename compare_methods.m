function compare_methods
    rng(69, 'twister');
    x = linspace(-1, 1, 13);
    xFine = linspace(-1, 1, 401);
    signal = @(x) sin(2 * pi * x);
    y = signal(x) + 0.10 * randn(size(x));

    linearCurve = interp1(x, y, xFine, 'linear');
    splineCurve = interp1(x, y, xFine, 'spline');
    coefficients = polyfit(x, y, 5);
    fittedCurve = polyval(coefficients, xFine);
    truth = signal(xFine);
    errors = sqrt(mean(([linearCurve; splineCurve; fittedCurve] - truth).^2, 2));

    assert(max(abs(interp1(x, y, x, 'linear') - y)) < 1e-10);
    assert(max(abs(interp1(x, y, x, 'spline') - y)) < 1e-10);
    assert(max(abs(interp1(x, ones(size(x)), xFine, 'spline') - 1)) < 1e-10);
    fprintf('RMSE (linear, spline, polynomial): %.4f %.4f %.4f\n', errors);

    fig = figure('Visible', 'off');
    plot(xFine, [truth; linearCurve; splineCurve; fittedCurve].');
    hold on;
    scatter(x, y, 24, 'k', 'filled');
    xlabel('x');
    ylabel('Signal');
    legend('Known signal', 'Linear', 'Spline', 'Degree 5 fit', 'Samples', 'Location', 'best');
    exportgraphics(fig, 'interpolation_comparison.png', 'Resolution', 150);
    close(fig);
end
