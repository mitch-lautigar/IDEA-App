function [  ] = orc_char_creator(  )
male_orc_names = {'Dench', 'Feng', 'Gell', 'Henk', 'Holg', 'Imsh', 'Keth', 'Krusk', 'Mhurren', 'Ront', 'Shump', 'Thokk'};
female_orc_names = {'Baggi', 'Emen', 'Engong', 'Kansif', 'Myev', 'Neega', 'Ovak', 'Ownka', 'Shautha', 'Sutha', 'Vola', 'Volen', 'Yevelda'};
physique = {'slim','Muscled', 'Bulky', 'Fat'} ;
orc_subrace = {'Half-Orc', 'Full-Orc'};
%--------------------------------Age Generator----------------------------------
age = 70;
maturity = 14;
age = age_generator(age,maturity);
%-------------------------------------------------------------------------------
height_min = 5;
height_max = 7;
[feet,inches] = height_generator(height_min,height_max);
%-------------------------------------------------------------------------------
physique = string_randomizer(physique);

subrace = string_randomizer(orc_subrace);
gendern = rolld(2);

switch(gendern)
	case 1
		gender = 'Female';
		name = string_randomizer(female_orc_names);
	case 2
		gender = 'Male';
		name = string_randomizer(male_orc_names);
end

gsr = [gender, subrace];
disp(gsr)

fprintf('Who is '); disp(physique)
fprintf('%1.0f Feet, %1.0f Inches Tall\n',feet,inches)
fprintf('Named:')

disp(name)
fprintf('Also, I am %1.0f years old, and I am a ',age)
class = class_generator();
disp(class)


end

