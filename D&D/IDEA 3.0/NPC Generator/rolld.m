function [ output ] = rolld( a )

y = randperm(a);
output = y(1,1);

end

