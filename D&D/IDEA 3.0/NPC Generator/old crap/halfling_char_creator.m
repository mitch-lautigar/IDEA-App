function [] = halfling_char_creator()
male_halfling_names = {'Alton', 'Ander', 'Cade', 'Corrin', 'Eldon', 'Errich','Finnan', 'Garret', 'Lindal', 'Lyle', 'Merric', 'Milo', 'Osborn','Perrin', 'Reed', 'Roscoe', 'Wellby'};
female_halfling_names = {'Andry', 'Bree', 'Callie', 'Cora', 'Euphemia','Jillian', 'Kithri', 'Lavinia', 'Lidda', 'Merla', 'Nedda', 'Paela','Portia', 'Seraphina', 'Shaena', 'Trym', 'Vani', 'Verna'};
halfling_family_names = {'Brushgather', 'Goodbarrel', 'Greenbottle','High-hill', 'Hilltopple', 'Leagallow', 'Tealeaf', 'Thorngage','Tosscobble', 'Underbough'};
halfling_subrace = {'Lightfoot', 'Stout', 'Ghostwise', 'Not Aligned'};
physique = {'slim','Muscled', 'Bulky','Fat'} ;
race = 'halfling';
%--------------------------------Age Generator----------------------------------
age = 150;
maturity = 20;
age = age_generator(age,maturity);
%-------------------------------------------------------------------------------
height_min = 2;
height_max = 4;
[feet,inches] = height_generator(height_min,height_max);
%-------------------------------------------------------------------------------
physique = string_randomizer(physique);

subrace = string_randomizer(halfling_subrace);
gendern = rolld(2);

switch(gendern)
	case 1
		gender = 'Female';
		name = string_randomizer(female_halfling_names);
	case 2
		gender = 'Male';
		name = string_randomizer(male_halfling_names);
end
surname = string_randomizer(halfling_family_names);

gsr = [gender, subrace, race];
disp(gsr)

fprintf('Who is '); disp(physique)
fprintf('%1.0f Feet, %1.0f Inches Tall\n',feet,inches)
fprintf('Named:')
full_name = [name,surname];
disp(full_name)
fprintf('Also, I am %1.0f years old, and I am a ',age)
class = class_generator();
disp(class)


end