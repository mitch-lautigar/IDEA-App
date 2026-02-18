function [ monster_name,monster_info,monster_init_mod,book,page,cr ] = monster_grabber( monster_name  )
filename = 'monster_manual.xlsx';
[a,b] = xlsread(filename,'Monsters');
%-------------------------------------------------------------------------%
cr_rating = a(1:end,1);
armor_class = a(1:end,2);
hitpoint = a(1:end,3);
page_located = a(1:end,4);
init_mod = a(1:end,6);
name = b(1:end,1);
book = b(2:end,8);
%-------------------------------------------------------------------------%
x = strcmpi( name, monster_name);
x = find(x == 1);
[c,~] = size(x);
if c < 1
    fprintf('Invalid input')
    monster_name = 'incorrect input';
    monster_info = [0;0;0];
    monster_init_mod = 0;
    book = 'Incorrect monster name';
    page = 0;
    cr = 0;
end 
if c >=1    
cr = cr_rating(x-1,1);
AC = armor_class(x-1,1);
HP = hitpoint(x-1,1);
page = page_located(x-1,1);
initiative = init_mod(x-1,1);
book = book{x-1,1};

monster_info = [1;AC;HP];
monster_init_mod = initiative;
end
end