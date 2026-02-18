function [end_table] = creature_number(level,num_player)
encounter_xp = [25,50,75,100;50,100,150,200;75,150,225,400;125,250,375,500;250,500,750,1100;300,600,900,1400;350,750,1100,1700;450,900,1400,2100;550,1100,1600,2400;600,1200,1900,2800;800,1600,2400,3600;1000,2000,3000,4000;1100,2200,3400,5100;1250,2500,3800,5700;1400,2800,4300,6400;1600,3200,4800,7200;2000,3900,5900,8800;2100,4200,6300,9500;2400,4900,7300,10900;2800,5700,8500,12700];
encounter_multiplier = [1,1.5,2,2,2,2,2.5,2.5,2.5,2.5,3,3,3,3,4];
%Challenge_array = [2,.125,.25,1,3;3,.25,1,2,4;4,.5,1,3,5;5,1,2,4,6;6,1,2,5,7;7,1,3,5,8;8,2,3,6,9;9,2,4,7,10;10,2,4,7,11;11,3,5,8,12;12,3,5,10,14];
xp_array = [0,0,0,0];
difficult_array = {'Easy', 'Medium', 'Hard', 'Deadly'};
cr_array = [0;0.125;0.25;0.5;[1:30]'];
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
xp_l_u = encounter_xp(level,:).*num_player;
output_array= [];
output2_array= [];
for i = 1:length(cr_array)
    xp_use = cr_xp(cr_array(i,1));
    output_array = [output_array;[xp_l_u ./ xp_use]];
    
end
output_array = floor(output_array);
zeta = output_array; 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
[a,b] = size(output_array);
for i = 1:a
    for j = 1:b
         spot = output_array(i,j);
         error = [];
         xp_use = cr_xp(cr_array(i,1));
         for k = 1:spot
             
             if k > 15
                 mult = encounter_multiplier(1,end);
             else
                 mult = encounter_multiplier(1,k);
             end
            error(k,1) = xp_l_u(1,j) - (xp_use*k*mult);
            
         end
         if isempty(k) == 0
             se = min(abs(error));
             [c,~] = find(abs(error) == se);
             output_array(i,j) = c(1,1);
         end
    end
    
end


end_table = [[{['Monster CR']};num2cell(cr_array)],[cellstr(difficult_array);num2cell(output_array)]];
end

