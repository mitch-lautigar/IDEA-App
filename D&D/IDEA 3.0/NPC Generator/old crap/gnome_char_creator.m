function [  ] = gnome_char_creator(  )
male_gnome_names = {'Alston', 'Alvyn', 'Boddynock', 'Brocc', 'Burgell', 'Dimble', 'Eldon', 'Erky', 'Fonkin', 'Frug', 'Gerbo', 'Gimble', 'Glim', 'Jebeddo', 'Kellen', 'Namfoodle', 'Orryn', 'Roondar', 'Seebo', 'Sindri', 'Warryn', 'Wrenn', 'Zook'};
female_gnome_names = {'Bimpnottin', 'Breena', 'Caramip', 'Carlin', 'Donella', 'Duvamil', 'Ella', 'Ellyjobell', 'Ellywick', 'Lilli','Loopmottin', 'Lorilla', 'Mardnab', 'Nissa', 'Nyx', 'Oda', 'Orla', 'Roywyn', 'Shamil', 'Tana', 'Waywocket', 'Zanna'};
gnome_surnames = {'Beren', 'Daergel', 'Folkor', 'Garrick', 'Nackle', 'Murnig', 'Ningel', 'Raulnor', 'Scheppen', 'Timbers', 'Turen'};
gnome_nicknames = {'Aleslosh', 'Ashhearth', 'Badger', 'Cloak', 'Doublelock', 'Filchbatter', 'Fnipper', 'Ku', 'Nim', 'Oneshoe', 'Pock', 'Sparklegem', 'Stumbleduck'};
gnome_subrace = {'Deep', 'Forest', 'Rock', 'Not Aligned'};
physique = {'slim','Muscled', 'Bulky', 'Fat'} ;
race = 'Gnome';
%--------------------------------Age Generator----------------------------------
age = 500;
maturity = 40;
age = age_generator(age,maturity);
%-------------------------------------------------------------------------------
height_min = 3;
height_max = 4;
[feet,inches] = height_generator(height_min,height_max);
%-------------------------------------------------------------------------------
physique = string_randomizer(physique);

subrace = string_randomizer(gnome_subrace);
gendern = rolld(2);

switch(gendern)
	case 1
		gender = 'Female';
		name = string_randomizer(female_gnome_names);
	case 2
		gender = 'Male';
		name = string_randomizer(male_gnome_names);
end
surname = string_randomizer(gnome_surnames);
number_nicknames = rolld(6);
number_nicknames = number_nicknames+2;
[~,a] = size(gnome_nicknames);
y = randperm(a);
fish(1,1:number_nicknames) = y(1,1:number_nicknames);

for i = 1:number_nicknames
   nickname(1,i) = gnome_nicknames(1,fish(1,i)); 
end

gsr = [gender, subrace, race];
disp(gsr)

fprintf('Who is '); disp(physique)
fprintf('%1.0f Feet, %1.0f Inches Tall\n',feet,inches)
fprintf('Named: \n')
full_name = [name,surname];
disp(full_name)
fprintf('\n My nicknames are as follows: \n')
disp(nickname)

fprintf('Also, I am %1.0f years old, and I am a ',age)
class = class_generator();
disp(class)



end

