function [ output ] = rolld( a )

y = randperm(a);
x = randperm(a);

output = y(1,x(1,1));

end

