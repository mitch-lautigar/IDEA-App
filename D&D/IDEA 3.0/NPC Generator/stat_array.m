function [output] = stat_array()
output =[];
%Rolls stats using 3d6 instead of 4d6
for i = 1:5
    sum = 0;
    for j = 1:3
        sum = rolld(6)+sum;
    end
    output = [output,sum];
end

%corrects weak stats to be 8
for i = 1:5
    if output(1,i) < 8
        output(1,i) = 8;
    end
end

%Applies racial bonuses
prev_check = [];
part1 = output
for i = 2:-1:0
    misc = rolld(5);
    if i == 2
       prev_check = misc; 
    end
    if (i ~= 2) && (prev_check == misc)
        misc = rolld(5);
    end
    output(1,misc) = output(1,misc)+i;
end
part2 = output


end

