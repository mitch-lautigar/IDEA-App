function [age] = age_generator(age,maturity)

age_adventuring_max = ceil(age * 0.75);
age_range = age_adventuring_max - maturity;
age = rolld(age_range);
age = age + maturity;


end