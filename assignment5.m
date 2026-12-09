clc;
clear;

start = 'CBA';
goal  = 'ABC';

open = {start};
parent = containers.Map;
action = containers.Map;

parent(start) = '';

step = 1;

while ~isempty(open)

    h = cellfun(@(x) sum(x ~= goal), open);

    [~,idx] = min(h);


    s = open{idx};
    open(idx) = [];

    fprintf("step %d: current state = %s, Heuristic = %d\n", ...
        step, s, sum(s ~= goal));

    step = step + 1;

    if strcmp(s,goal)
        disp("goal state Reached")
        break
    end

    for i = 1:length(s)-1
        ns = s;

        ns([i i+1]) = ns([i+1 i]);
        if ~isKey(parent,ns)
            parent(ns) = s;
            action(ns) = sprintf("swap %c and %c", ...
                s(i), s(i+1));

            open{end+1} = ns;
        end
    end
end