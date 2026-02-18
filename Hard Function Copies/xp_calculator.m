function [current_xp] = xp_calculator( number,cr )
current_xp = 0;
for i = 1:length(number)
     xp = cr_xp(cr(i,1));
     current_xp = current_xp + (xp*number(i,1));
end    


end

