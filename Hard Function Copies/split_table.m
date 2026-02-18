function [ player_name,player_init,player_info,player_init_mod,player_dmg,monster_name,monster_init,monster_info,monster_init_mod,monster_dmg ] = split_table( name_array,data )
%-------------------------------------------------------------------------%
%                               Predeclarations
%-------------------------------------------------------------------------%
[~,s] = size(name_array);
initiative = data(:,1)';
AC = data(:,2)';
dmg_taken = data(:,3)';
HP = data(:,4)';
filename = 'monster_manual.xlsx';
[a,b] = xlsread(filename, 'Monsters');
player_namse = (b(2:end,1))';
monster_find = [];
player_find = [];

%-------------------------------------------------------------------------%
%Finds where in the Name_array input the player names and the monster names
%are.
%-------------------------------------------------------------------------%
for i = 1:s
    check = strcmpi(name_array{1,i},player_namse);
    if sum(check) == 0
        player_find(1,end+1) = i;
    end    
    if sum(check) == 1
        monster_find(1,end+1) = i;
    end    
end 
%-------------------------------------------------------------------------%
%Splits the input into what belongs with the monsters and then the players.
%-------------------------------------------------------------------------%
[~,mf] = size(monster_find);
for i = 1:mf
    monster_name{1,i} = name_array{1,monster_find(1,i)};
    monster_init(1,i) = initiative(1,monster_find(1,i));
    monster_ac(1,i) = AC(1,monster_find(1,i));
    monster_hp(1,i) = HP(1,monster_find(1,i));
    monster_dmg(1,i) = dmg_taken(1,monster_find(1,i));
end    
monster_info(1,1:mf) = 1;
monster_info = [monster_info;monster_ac;monster_hp];
%-------------------------------------------------------------------------%
[~,pf] = size(player_find);
for i = 1:pf
    player_name{1,i} = name_array{1,player_find(1,i)};
    player_init(1,i) = initiative(1,player_find(1,i));
    player_ac(1,i) = AC(1,player_find(1,i));
    player_hp(1,i) = HP(1,player_find(1,i));
    player_dmg(1,i) = dmg_taken(1,player_find(1,i));
end    
player_info(1,1:pf) = 0;
player_info = [player_info;player_ac;player_hp];
%-------------------------------------------------------------------------%
%Grabs the initiative Modifiers from wherever they are located at.
%-------------------------------------------------------------------------%
player_init_mod = (a(:,4)');
[~,smn] = size(monster_name);
for i = 1:smn
    [ ~,~,monster_init_mod(1,i),~,~,~ ] = monster_grabber( monster_name{1,smn}) ;
end 
end

