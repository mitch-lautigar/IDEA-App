function [rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(num_die,num_sides,modifier)
for i = 1:num_die
    rolls(1,i) = rolld(num_sides)+modifier;
end 
total = sum(rolls);
comb_total = total + modifier;
avg = mean(rolls);
avg_damage = avg * num_die+modifier;

expected_roll = (1+num_sides) / 2;
expected_total = floor(expected_roll * num_die);

end

