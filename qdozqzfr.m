function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves the linear system Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
% Output:
%   x - solution vector (n x 1)

% Check if A is square
[m, n] = size(A);
if m ~= n
    error('Matrix A must be square');
end

% Check if dimensions match
if length(b) ~= n
    error('Dimensions of A and b do not match');
end

% Check if matrix is singular
if rcond(A) < eps
    warning('Matrix is singular or nearly singular');
    x = A \ b;  % Use backslash operator which handles singular cases
else
    x = A \ b;  % Solve using MATLAB's backslash operator
end

end