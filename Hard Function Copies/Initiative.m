function [ sorted_name_array, data ] = Initiative( name_array,initiative_array,initiative_mod,info_array,dmg_taken )


organized_init = flip(sort(initiative_array));
%organized_init = [16,16,15,15,14]
%organized_mod = [3,3,2,1,2]

[~,iterations] = size(organized_init);

for i = 1:iterations  
    vtf = find( initiative_array(1,i) == initiative_array);
    mod_grab = initiative_mod(1,vtf);
        [~,e] = size(mod_grab);
        for j = 1:e-1
           m = mod_grab(1,j);
           n = mod_grab(1,j+1);
           if m > n
               initiative_array(1,vtf(1,j)) = initiative_array(1,vtf(1,j))+.1;
           end   
           if m < n
               initiative_array(1,vtf(1,j+1)) = initiative_array(1,vtf(1,j+1))+.1;
           end 
           if m == n
               q = 1; s = 1;
               while q == s
                   q = rolld(20);
                   s = rolld(20);
               end 
               if q > s
               initiative_array(1,vtf(1,j)) = initiative_array(1,vtf(1,j))+.1;
               end   
               if q < s
                   initiative_array(1,vtf(1,j+1)) = initiative_array(1,vtf(1,j+1))+.1;
               end
           end 
        end      
end    
organized_init = flip(sort(initiative_array));
for i = 1:iterations
   vtf = find(initiative_array == organized_init(1,i)); 
   sorted_name_array(1,i) = name_array(1,vtf);  %#ok<FNDSB,AGROW>
   sorted_info_array(1:3,i) = info_array(1:3,vtf); %#ok<AGROW>
   sorted_dmg_taken(1,i) = dmg_taken(1,vtf);
end 
sorted_dmg_taken = sorted_dmg_taken';
Armor_class = (sorted_info_array(2,1:end))';
Hitpoints = (sorted_info_array(3,1:end))';
sorted_name_array = sorted_name_array';
organized_init = organized_init';
data = [organized_init,Armor_class,sorted_dmg_taken,Hitpoints];

end

