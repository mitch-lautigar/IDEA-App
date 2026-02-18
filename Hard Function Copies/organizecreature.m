function [ monster_name,monster_info,monster_init,monster_init_mod,book_number,books_use ] = organizecreature( what_monster,number_present )
monster_name = {};
monster_info = [];
monster_init_mod = [];
monster_init = [];
for i = 1:length(what_monster)
    [ monster_name_ta,monster_info_ta,monster_init_mod_ta,book,page,cr ] = monster_grabber( what_monster(1,i)  );
    books_use{1,i} = book;
    book_number(i,1:2) = [page,cr];
    for j = 1:number_present(1,i)
        a = isempty(monster_info);
        if a == 0
        monster_name(1,end+1) = monster_name_ta;
        monster_info(1:3,end+1) = monster_info_ta;
        monster_init_mod(1,end+1) = monster_init_mod_ta;
        end
        if a == 1
            monster_name(1,1) = what_monster(1,i);
            monster_info(1:3,1) = monster_info_ta;
            monster_init_mod(1,1) = monster_init_mod_ta;
        end 
    end
end
[~,o] = size(monster_init_mod);
for i = 1:o
    monster_init(1,i) = rolld(20) + monster_init_mod(1,i);
end  
end

