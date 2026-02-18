function [ difficulty ] = encounter_check( monster_xp,number_present )
%-------------------------------Necessary Info----------------------------%
encounter_xp = [25,50,75,100;50,100,150,200;75,150,225,400;125,250,375,500;250,500,750,1100;300,600,900,1400;350,750,1100,1700;450,900,1400,2100;550,1100,1600,2400;600,1200,1900,2800;800,1600,2400,3600;1000,2000,3000,4000;1100,2200,3400,5100;1250,2500,3800,5700;1400,2800,4300,6400;1600,3200,4800,7200;2000,3900,5900,8800;2100,4200,6300,9500;2400,4900,7300,10900;2800,5700,8500,12700];
encounter_multiplier = [1,1.5,2,2,2,2,2.5,2.5,2.5,2.5,3,3,3,3,4,4,4,4];
%Challenge_array = [2,.125,.25,1,3;3,.25,1,2,4;4,.5,1,3,5;5,1,2,4,6;6,1,2,5,7;7,1,3,5,8;8,2,3,6,9;9,2,4,7,10;10,2,4,7,11;11,3,5,8,12;12,3,5,10,14];
xp_array = [0,0,0,0];
difficult_array = {'Easy', 'Medium', 'Hard', 'Deadly'};
%-----------------------------Grab from Excel-----------------------------%
filename = 'player_info.xlsx';
[a,~] = xlsread(filename,'Sheet1');
player_level = a(1:end,6)';
[~,c] = size(player_level);
for i = 1:c
    xp_array = xp_array + encounter_xp(player_level(1,i),1:4);
end  
mult = encounter_multiplier(1,number_present);
monster_xp = monster_xp * mult;
%-------------------------------------------------------------------------%
if monster_xp < xp_array(1,1)
    difficulty = difficult_array{1,1};
end
if monster_xp > xp_array(1,4)
    difficulty = difficult_array{1,4};
end
if (monster_xp > xp_array(1,1)) && (monster_xp < xp_array(1,4))
    for i = 1:3
        if (xp_array(1,i+1) >= monster_xp) && (xp_array(1,i) <= monster_xp)
            q = xp_array(1,i+1) - monster_xp;
            w = monster_xp - xp_array(1,i);
            if q >= w
                difficulty = difficult_array{1,i};
            end 
            if q < w
                difficulty = difficult_array{1,i+1};
            end
        end     
    end
end
end

