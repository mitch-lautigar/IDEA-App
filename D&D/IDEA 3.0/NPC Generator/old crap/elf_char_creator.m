function [] = elf_char_creator()
elf_subrace = {'Moon', 'Sun', 'Drow', 'Half', 'Wood', 'High'};
female_elf_names = {'Adrie', 'Althaea', 'Anastrianna', 'Andraste', 'Antinua', 'Bethrynna', 'Birel', 'Caelynn','Drusilia', 'Enna', 'Felosial', 'Ielenia', 'Jelenneth', 'Keyleth','Leshanna', 'Lia', 'Meriele', 'Mialee', 'Naivara', 'Quelenna','Quillathe', 'Sariel', 'Shanairra', 'Shava', 'Silaqui','Theirastra', 'Thia', 'Vadania', 'Valanthe', 'Xanaphia'};
male_elf_names = {'Adran', 'Aelar', 'Aramil', 'Arannis','Aust', 'Beiro', 'Berrian', 'Carric' , 'Enialis', 'Erdan', 'Erevan','Galinndan', 'Hadarai', 'Heian', 'Himo', 'Immeral', 'Ivellios','Laucian', 'Mindartis', 'Paelias', 'Peren', 'Quarion', 'Riardon','Rolen', 'Soveliss', 'Thamior', 'Tharivol', 'Theren', 'Varis'};
elf_surnames = {'Amakiir(Gemflower)', 'Amastacia (Starflower)', 'Galanodel(Moonwhisper)', 'Holimion (Diamonddew)', 'Ilphelkiir(Gemblossom)', 'Liadon (Silverfrond)', 'Meliamne(Oakenheel)', 'Nai-lo (Nightbreeze)', 'Siannodel(Moonbrook)', 'Xiloscient (Goldpetal)'};
physique = 'slim';
race = 'elf';
%--------------------------------Age Generator----------------------------------
age = 750;
maturity = 100;
age = age_generator(age,maturity);
%-------------------------------------------------------------------------------
height_min = 5;
height_max = 7;
[feet,inches] = height_generator(height_min,height_max);
%-------------------------------------------------------------------------------
subrace = string_randomizer(elf_subrace);
gendern = rolld(2);

switch(gendern)
	case 1
		gender = 'Female';
		name = string_randomizer(female_elf_names);
	case 2
		gender = 'Male';
		name = string_randomizer(male_elf_names);
end
surname = string_randomizer(elf_surnames);

gsr = [gender, subrace, race];
disp(gsr)

fprintf('Who is '); disp(physique)
fprintf(', and %1.0f Feet, %1.0f Inches Tall\n',feet,inches)
fprintf('Named:')
full_name = [name,surname];
disp(full_name)
fprintf('Also, I am %1.0f years old, and I am a ',age)
class = class_generator();
disp(class)


end