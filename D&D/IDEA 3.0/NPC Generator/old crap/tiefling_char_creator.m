function [  ] = tiefling_char_creator(  )
male_tiefling_names = {'Akmenos', 'Amnon', 'Barakas', 'Damakos', 'Ekemon', 'Iados', 'Kairon', 'Leucis', 'Melech', 'Mordai', 'Morthos', 'Pelaios', 'Skamos', 'Therai'};
female_tiefling_names = {'Akta', 'Anakis', 'Bryseis', 'Criella', 'Damaia', 'Ea', 'Kallista', 'Lerissa', 'Makaria', 'Nemeia', 'Orianna', 'Phelaia', 'Rieta'};
physique = {'slim','Muscled', 'Bulky', 'Fat'} ;
race = 'Tiefling';
%--------------------------------Age Generator----------------------------------
age = 100;
maturity = 16;
age = age_generator(age,maturity);
%-------------------------------------------------------------------------------
height_min = 5;
height_max = 6;
[feet,inches] = height_generator(height_min,height_max);
%-------------------------------------------------------------------------------
physique = string_randomizer(physique);
gendern = rolld(2);

switch(gendern)
	case 1
		gender = 'Female ';
		name = string_randomizer(female_tiefling_names);
	case 2
		gender = 'Male ';
		name = string_randomizer(male_tiefling_names);
end
class = class_generator();
fprintf('I am a %s %s who is %s. \n',gender,race, physique);

fprintf('%1.0f Feet, %1.0f Inches Tall. I also am %1.0f years old and I am a %s.\n',feet,inches,age,class)
fprintf('I go by %s.\n', name)


end

