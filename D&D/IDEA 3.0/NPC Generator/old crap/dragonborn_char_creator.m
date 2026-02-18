function [] = dragonborn_char_creator( )
dragonborn_male_names = {'Arjhan', 'Balasar', 'Bharash', 'Donaar', 'Ghesh', 'Heskan', 'Kriv', 'Medrash', 'Mehen', 'Nadarr', 'Pandjed', 'Patrin', 'Rhogar', 'Shamash', 'Shedinn', 'Tarhun', 'Torinn'};
dragonborn_female_names = {'Akra', 'Biri', 'Daar', 'Farideh', 'Harann', 'Flavilar', 'Jheri', 'Kava', 'Korinn', 'Mishann', 'Nala', 'Perra', 'Raiann', 'Sora', 'Surina', 'Thava', 'Uadjit'};
dragonborn_surnames = {'Clethtinthiallor', 'Daardendrian', 'Delmirev', 'Drachedandion', 'Fenkenkabradon', 'Kepeshkmolik', 'Kerrhylon', 'Kimbatuul', 'Linxakasendalor', 'Myastan', 'Nemmonis', 'Norixius', 'Ophinshtalajiir', 'Prexijandilin', 'Shestendeliath', 'Turnuroth', 'Verthisathurgiesh', 'Yarjerit'};
dragonborn_ancestry = {'Black(Acid--line)', 'Blue(Lightning--line)','Brass(Fire--Line)', 'Bronze(Lightning--Line)', 'Copper(Acid -- line)', 'Gold(Fire -- Cone)', 'Green(Poison--cone)', 'Red(Fire--cone)','Silver(Cold-Cone)','white(Cold-Cone)'};
physique = {'slim','Muscled', 'Bulky', 'Fat'} ;
race = 'dragonborn';
%--------------------------------Age Generator----------------------------------
age = 80;
maturity = 15;
age = age_generator(age,maturity);
%-------------------------------------------------------------------------------
height_min = 6;
height_max = 8;
[feet,inches] = height_generator(height_min,height_max);
%-------------------------------------------------------------------------------
physique = string_randomizer(physique);

subrace = string_randomizer(dragonborn_ancestry);
gendern = rolld(2);

switch(gendern)
	case 1
		gender = 'Female';
		name = string_randomizer(dragonborn_female_names);
	case 2
		gender = 'Male';
		name = string_randomizer(dragonborn_male_names);
end
surname = string_randomizer(dragonborn_surnames);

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

