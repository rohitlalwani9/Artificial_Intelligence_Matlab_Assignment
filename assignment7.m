clc;
clear;
f = @(x)-(x-3)^2+10;
%initial state 

current = 0;
step = 1;

while true
    %current value
    current_value= f(current);
    %generate neighbor
    neighbor = [current-1, current+1];
    value = [f(neighbor(1)),f(neighbor(2))];

    %display current state
    fprintf("step %d\n", step);
    fprintf("current state: x= %d, f(x)=%.2f\n", current, current_value);
    fprintf("neighbor state: x= %d, f(x)=%.2f\n", neighbor(1),value(1));
    fprintf("neighbor state: x= %d, f(x)=%.2f\n", neighbor(2),value(2));

    %find best neighbor
    [best_value, idx]= max(value);

    if best_value > current_value
        current = neighbor(idx);
        disp("Moving to the best neighbor (steepest Ascent)")
    else 
        disp("No better neighbor found")
        disp("local optimum reached")
        break;
    end
    step = step+1;
end
fprintf("\nFinal state : x= %d, f(x) = %.2f\n", current, f(current));