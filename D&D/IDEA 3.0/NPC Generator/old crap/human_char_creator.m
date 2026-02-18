function [human_string,human_numbers] = human_char_creator()
human_origins = {'Calishite', 'Damaran', 'Illuskan', 'Mulan', 'Rashemi', 'Shou', 'Turami'};

%Calishite
human_calishite_male_names = {'Aseir', 'Bardeid', 'Haseid','Khemed', 'Mehmen', 'Sudeiman', 'Zasheir'};
human_calishite_female_names = {'Atala', 'Ceidil', 'Hama', 'Jasmal', 'Meilil', 'Seipora', 'Yasheira','Zasheida'};
human_calishite_surnames = {'Basha', 'Dumein', 'Jassan', 'Khalid','Mostana', 'Pashar', 'Rein'};

%Damaran
human_damaran_male_names = {'Bor', 'Fodel', 'Glar', 'Grigor','Igan', 'Ivor', 'Kosef', 'Mival', 'Orel', 'Pavel', 'Sergor'};
human_damaran_female_names = {'Alethra', 'Kara', 'Katernin', 'Mara', 'Natali', 'Olma', 'Tana','Zora'}; 
human_damaran_surnames = {'Bersk', 'Chernin', 'Dotsk', 'Kulenov','Marsk', 'Nemetsk', 'Shemov', 'Starag'};

%Illuskan
human_illuskan_male_names = {'Ander', 'Blath', 'Bran', 'Frath','Geth', 'Lander', 'Luth', 'Malcer', 'Stor', 'Taman', 'Urth'};
human_illuskan_female_names = {'Amafrey', 'Betha', 'Cefrey', 'Kethra', 'Mara', 'Olga','Silifrey', 'Westra'}; 
human_illuskan_surnames = {'Brightwood', 'Helder','Hornraven', 'Lackman', 'Stormwind', 'Windrivver'};

%Mulan
human_mulan_male_names = {'Aoth', 'Bareris', 'Ehput-Ki','Kethoth', 'Mumed', 'Ramas', 'So-Kehur', 'Thazar-De','Urhur'}; 
human_mulan_female_names = {'Arizima', 'Chathi', 'Nephis', 'Nulara','Murithi', 'Sefris', 'Thola', 'Umara', 'Zolis'}; 
human_mulan_surnames = {'Ankhalab', 'Anskuld', 'Fezim', 'Hahpet', 'Nathandem','Sepret', 'Uuthrakt'};

%Rashemi
human_rashemi_male_names = {'Borivik', 'Faurgar', 'Jandar','Kanithar', 'Madislak', 'Ralmevik', 'Shaumar', 'Vladislak'};
human_rashemi_female_names = {'Fyevarra', 'Hulmarra', 'Immith', 'Imzel','Navarra', 'Shevarra', 'Tammith', 'Yuldra'}; 
human_rashemi_surnames = {'Chergoba', 'Dyernina', 'Iltazyara', 'Murnyethara','Stayanoga', 'Ulmokina'};

%Shou
human_shou_male_names = {'An', 'Chen', 'Chi', 'Fai', 'Jiang', 'Jun','Lian', 'Long', 'Meng', 'On', 'Shan', 'Shui', 'Wen'};
human_shou_female_names = {'Bai', 'Chao', 'Jia', 'Lei', 'Mei', 'Qiao', 'Shui', 'Tai'}; 
human_shou_surnames = {'Chien', 'Huang', 'Kao', 'Kung', 'Lao', 'Ling', 'Mei', 'Pin', 'Shin','Sum', 'Tan', 'Wan'};

%Turami
human_turami_male_names = {'Anton', 'Diero', 'Marcon', 'Pieron','Rimardo', 'Romero', 'Salazar', 'Umbero'}; 
human_turami_female_names = {'Balama','Dona', 'Faila', 'Jalana', 'Luisa', 'Marta', 'Quara', 'Selise','Vonda'}; 
human_turami_surnames = {'Agosto', 'Astorio', 'Calabra', 'Domine', 'Falone', 'Marivaldi', 'Pisacar', 'Ramondo'};

physique = {'slim','Muscled', 'Bulky', 'Fat'} ;

%{'Calishite', 'Damaran', 'Illuskan', 'Mulan', 'Rashemi', 'Shou', 'Turami'};
[~,b] = size(human_origins);
origin_choice = rolld(b);
gendern = rolld(2);
if (gendern == 1)
gender = 'Female ';
	switch(origin_choice)
		case 1
			subrace = ' Calishite ';
			name = string_randomizer(human_calishite_female_names);
			surname = string_randomizer(human_calishite_surnames);
		case 2
			subrace = ' Damaran ';
			name = string_randomizer(human_damaran_female_names);
			surname = string_randomizer(human_damaran_surnames);
		case 3
			subrace = ' Illuskan ';
			name = string_randomizer(human_illuskan_female_names);
			surname = string_randomizer(human_illuskan_surnames);
		case 4
			subrace = ' Mulan ';
			name = string_randomizer(human_mulan_female_names);
			surname = string_randomizer(human_mulan_surnames);
		case 5
			subrace = ' Rashemi ';
			name = string_randomizer(human_rashemi_female_names);
			surname = string_randomizer(human_rashemi_surnames);
		case 6
			subrace = ' Shou ';
			name = string_randomizer(human_shou_female_names);
			surname = string_randomizer(human_shou_surnames);
		case 7
			subrace = ' Turami ';
			name = string_randomizer(human_turami_female_names);
			surname = string_randomizer(human_turami_surnames);
	end

end

if (gendern == 2)
gender = 'Male ';
	switch(origin_choice)
		case 1
			subrace = ' Calishite ';
			name = string_randomizer(human_calishite_male_names);
			surname = string_randomizer(human_calishite_surnames);
		case 2
			subrace = ' Damaran ';
			name = string_randomizer(human_damaran_male_names);
			surname = string_randomizer(human_damaran_surnames);
		case 3
			subrace = ' Illuskan ';
			name = string_randomizer(human_illuskan_male_names);
			surname = string_randomizer(human_illuskan_surnames);
		case 4
			subrace = ' Mulan ';
			name = string_randomizer(human_mulan_male_names);
			surname = string_randomizer(human_mulan_surnames);
		case 5
			subrace = ' Rashemi ';
			name = string_randomizer(human_rashemi_male_names);
			surname = string_randomizer(human_rashemi_surnames);
		case 6
			subrace = ' Shou ';
			name = string_randomizer(human_shou_male_names);
			surname = string_randomizer(human_shou_surnames);
		case 7
			subrace = ' Turami ';
			name = string_randomizer(human_turami_male_names);
			surname = string_randomizer(human_turami_surnames);
	end

end

age = 80;
maturity = 16;
age = age_generator(age,maturity);
%--------------------------------------------------------------------------
height_min = 5;
height_max = 6;
[feet,inches] = height_generator(height_min,height_max);
%--------------------------------------------------------------------------
race = 'Human';
physique = string_randomizer(physique);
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