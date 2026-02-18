function [] = dwarf_char_creator()
dwarf_subrace = {'Hill', 'Mountain', 'Gray' 'Not Aligned'};
male_dwarf_names = {'Adrik', 'Alberich', 'Baern', 'Barendd', 'Brottor','Bruenor', 'Dain', 'Darrak', 'Delg', 'Eberk', 'Einkil', 'Fargrim','Flint', 'Gardain', 'Harbek', 'Kildrak', 'Morgran', 'Orsik','Oskar', 'Rangrim', 'Rurik', 'Taklinn', 'Thoradin', 'Thorin','Tordek', 'Traubon', 'Travok', 'Ulfgar', 'Veit', 'Vondal'};
female_dwarf_names = {'Amber', 'Artin', 'Audhild', 'Bardryn','Dagnal', 'Diesa', 'Eldeth', 'Falkrunn', 'Finellen', 'Gunnloda','Gurdis', 'Helja', 'Hlin', 'Kathra', 'Kristryd', 'Ilde', 'Liftrasa','Mardred', 'Riswynn', 'Sannl', 'Torbera', 'Torgga', 'Vistra'};
dwarf_clan_names = {'Balderk', 'Battlehammer', 'Brawnanvil','Dankil', 'Fireforge', 'Frostbeard', 'Gorunn', 'Holderhek','Ironfist', 'Loderr', 'Lutgehr', 'Rumnaheim', 'Strakeln','Torunn', 'Ungart'};
physique = {'slim','Muscled', 'Bulky', 'Fat'} ;
race = 'dwarf';
%--------------------------------Age Generator----------------------------------
age = 450;
maturity = 50;
age = age_generator(age,maturity);
%-------------------------------------------------------------------------------
height_min = 4;
height_max = 5;
[feet,inches] = height_generator(height_min,height_max);
%-------------------------------------------------------------------------------
physique = string_randomizer(physique);

subrace = string_randomizer(dwarf_subrace);
gendern = rolld(2);

switch(gendern)
	case 1
		gender = 'Female';
		name = string_randomizer(female_dwarf_names);
	case 2
		gender = 'Male';
		name = string_randomizer(male_dwarf_names);
end
surname = string_randomizer(dwarf_clan_names);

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