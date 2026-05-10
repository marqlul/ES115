% Chapter 6, Problem 6.1
% Standard Function File with Documentation

function output = g(x, y)
% G Performs element-by-element multiplication of two vectors.
%   output = G(x, y) takes two vectors, x and y, and returns 
%   their element-wise product using the dot operator.

    % The dot operator (.*) is required for element-by-element math[cite: 19].
    output = x .* y;
end