function [string_value] = string_randomizer(string)
[~,number_to_roll] = size(string);
choose = rolld(number_to_roll);
string_value = string{choose};

end