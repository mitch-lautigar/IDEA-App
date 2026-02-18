function [ feet_height,inches_height ] = height_generator( min, max )
difference = max - min;
diff_inches = difference * 12; % convert to inches
height_inches = rolld(diff_inches);

convert = floor(height_inches/12);
feet_height = min+convert;
inches_height = rem(height_inches,12);


function [age] = age_generator(age,maturity)

age_adventuring_max = ceil(age * 0.75);
age_range = age_adventuring_max - maturity;
age = rolld(age_range);
age = age + maturity;



end

