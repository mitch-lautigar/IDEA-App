function [ data ] = random_char_generator( race,gender )
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%The following text is just arrays of data for each individual race as    %
%well as general arrays to be used or needed later in the script. This    %
%script takes a randomly rolled race that can be user inputted or randomly%
%rolled and creates a random character from that information.             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%______________________________Halfling____________________________________
male_halfling_names = {'Alton', 'Ander', 'Cade', 'Corrin', 'Eldon', 'Errich','Finnan', 'Garret', 'Lindal', 'Lyle', 'Merric', 'Milo', 'Osborn','Perrin', 'Reed', 'Roscoe', 'Wellby'};
female_halfling_names = {'Andry', 'Bree', 'Callie', 'Cora', 'Euphemia','Jillian', 'Kithri', 'Lavinia', 'Lidda', 'Merla', 'Nedda', 'Paela','Portia', 'Seraphina', 'Shaena', 'Trym', 'Vani', 'Verna'};
halfling_family_names = {'Brushgather', 'Goodbarrel', 'Greenbottle','High-hill', 'Hilltopple', 'Leagallow', 'Tealeaf', 'Thorngage','Tosscobble', 'Underbough'};
halfling_subrace = {'Lightfoot', 'Stout', 'Ghostwise', 'Not Aligned'};
physique_halfling = {'slim','Muscled', 'Bulky','Fat'} ;
age_halfling = [150,20];
height_halfling = [2,4];
%--------------------------------------------------------------------------

%______________________________Dragonborn__________________________________
dragonborn_male_names = {'Arjhan', 'Balasar', 'Bharash', 'Donaar', 'Ghesh', 'Heskan', 'Kriv', 'Medrash', 'Mehen', 'Nadarr', 'Pandjed', 'Patrin', 'Rhogar', 'Shamash', 'Shedinn', 'Tarhun', 'Torinn'};
dragonborn_female_names = {'Akra', 'Biri', 'Daar', 'Farideh', 'Harann', 'Flavilar', 'Jheri', 'Kava', 'Korinn', 'Mishann', 'Nala', 'Perra', 'Raiann', 'Sora', 'Surina', 'Thava', 'Uadjit'};
dragonborn_surnames = {'Clethtinthiallor', 'Daardendrian', 'Delmirev', 'Drachedandion', 'Fenkenkabradon', 'Kepeshkmolik', 'Kerrhylon', 'Kimbatuul', 'Linxakasendalor', 'Myastan', 'Nemmonis', 'Norixius', 'Ophinshtalajiir', 'Prexijandilin', 'Shestendeliath', 'Turnuroth', 'Verthisathurgiesh', 'Yarjerit'};
dragonborn_ancestry = {'Black(Acid--line)', 'Blue(Lightning--line)','Brass(Fire--Line)', 'Bronze(Lightning--Line)', 'Copper(Acid -- line)', 'Gold(Fire -- Cone)', 'Green(Poison--cone)', 'Red(Fire--cone)','Silver(Cold-Cone)','white(Cold-Cone)'};
physique_dragonborn = {'slim','Muscled', 'Bulky', 'Fat'} ;
age_dragonborn = [80,15];
height_dragonborn = [6,8];
%--------------------------------------------------------------------------

%______________________________Gnome_______________________________________
male_gnome_names = {'Alston', 'Alvyn', 'Boddynock', 'Brocc', 'Burgell', 'Dimble', 'Eldon', 'Erky', 'Fonkin', 'Frug', 'Gerbo', 'Gimble', 'Glim', 'Jebeddo', 'Kellen', 'Namfoodle', 'Orryn', 'Roondar', 'Seebo', 'Sindri', 'Warryn', 'Wrenn', 'Zook'};
female_gnome_names = {'Bimpnottin', 'Breena', 'Caramip', 'Carlin', 'Donella', 'Duvamil', 'Ella', 'Ellyjobell', 'Ellywick', 'Lilli','Loopmottin', 'Lorilla', 'Mardnab', 'Nissa', 'Nyx', 'Oda', 'Orla', 'Roywyn', 'Shamil', 'Tana', 'Waywocket', 'Zanna'};
gnome_surnames = {'Beren', 'Daergel', 'Folkor', 'Garrick', 'Nackle', 'Murnig', 'Ningel', 'Raulnor', 'Scheppen', 'Timbers', 'Turen'};
gnome_nicknames = {'Aleslosh', 'Ashhearth', 'Badger', 'Cloak', 'Doublelock', 'Filchbatter', 'Fnipper', 'Ku', 'Nim', 'Oneshoe', 'Pock', 'Sparklegem', 'Stumbleduck'};
gnome_subrace = {'Deep', 'Forest', 'Rock', 'Not Aligned'};
physique_gnome = {'slim','Muscled', 'Bulky', 'Fat'} ;
age_gnome = [500,40];
height_gnome = [3,4];
%--------------------------------------------------------------------------

%_______________________________Orc________________________________________
male_orc_names = {'Dench', 'Feng', 'Gell', 'Henk', 'Holg', 'Imsh', 'Keth', 'Krusk', 'Mhurren', 'Ront', 'Shump', 'Thokk'};
female_orc_names = {'Baggi', 'Emen', 'Engong', 'Kansif', 'Myev', 'Neega', 'Ovak', 'Ownka', 'Shautha', 'Sutha', 'Vola', 'Volen', 'Yevelda'};
physique_orc = {'slim','Muscled', 'Bulky', 'Fat'} ;
orc_subrace = {'Half-Orc', 'Full-Orc'};
age_orc = [70,14];
height_orc = [5,7];
%--------------------------------------------------------------------------

%_______________________________Elf________________________________________
elf_subrace = {'Moon', 'Sun', 'Drow', 'Half', 'Wood', 'High'};
female_elf_names = {'Adrie', 'Althaea', 'Anastrianna', 'Andraste', 'Antinua', 'Bethrynna', 'Birel', 'Caelynn','Drusilia', 'Enna', 'Felosial', 'Ielenia', 'Jelenneth', 'Keyleth','Leshanna', 'Lia', 'Meriele', 'Mialee', 'Naivara', 'Quelenna','Quillathe', 'Sariel', 'Shanairra', 'Shava', 'Silaqui','Theirastra', 'Thia', 'Vadania', 'Valanthe', 'Xanaphia'};
male_elf_names = {'Adran', 'Aelar', 'Aramil', 'Arannis','Aust', 'Beiro', 'Berrian', 'Carric' , 'Enialis', 'Erdan', 'Erevan','Galinndan', 'Hadarai', 'Heian', 'Himo', 'Immeral', 'Ivellios','Laucian', 'Mindartis', 'Paelias', 'Peren', 'Quarion', 'Riardon','Rolen', 'Soveliss', 'Thamior', 'Tharivol', 'Theren', 'Varis'};
elf_surnames = {'Amakiir(Gemflower)', 'Amastacia (Starflower)', 'Galanodel(Moonwhisper)', 'Holimion (Diamonddew)', 'Ilphelkiir(Gemblossom)', 'Liadon (Silverfrond)', 'Meliamne(Oakenheel)', 'Nai-lo (Nightbreeze)', 'Siannodel(Moonbrook)', 'Xiloscient (Goldpetal)'};
physique_elf = 'slim';
age_elf = [750,100];
height_elf = [5,7];
%--------------------------------------------------------------------------

%_______________________________Dwarf______________________________________
dwarf_subrace = {'Hill', 'Mountain', 'Gray' 'Not Aligned'};
male_dwarf_names = {'Adrik', 'Alberich', 'Baern', 'Barendd', 'Brottor','Bruenor', 'Dain', 'Darrak', 'Delg', 'Eberk', 'Einkil', 'Fargrim','Flint', 'Gardain', 'Harbek', 'Kildrak', 'Morgran', 'Orsik','Oskar', 'Rangrim', 'Rurik', 'Taklinn', 'Thoradin', 'Thorin','Tordek', 'Traubon', 'Travok', 'Ulfgar', 'Veit', 'Vondal'};
female_dwarf_names = {'Amber', 'Artin', 'Audhild', 'Bardryn','Dagnal', 'Diesa', 'Eldeth', 'Falkrunn', 'Finellen', 'Gunnloda','Gurdis', 'Helja', 'Hlin', 'Kathra', 'Kristryd', 'Ilde', 'Liftrasa','Mardred', 'Riswynn', 'Sannl', 'Torbera', 'Torgga', 'Vistra'};
dwarf_clan_names = {'Balderk', 'Battlehammer', 'Brawnanvil','Dankil', 'Fireforge', 'Frostbeard', 'Gorunn', 'Holderhek','Ironfist', 'Loderr', 'Lutgehr', 'Rumnaheim', 'Strakeln','Torunn', 'Ungart'};
physique_dwarf = {'slim','Muscled', 'Bulky', 'Fat'} ;
age_dwarf = [450,50];
height_dwarf = [4,5];
%--------------------------------------------------------------------------

%____________________________________Human_________________________________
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

physique_human = {'slim','Muscled', 'Bulky', 'Fat'} ;
age_human = [80,16];
height_human = [5,6];
%--------------------------------------------------------------------------

%________________________________Tiefling__________________________________
male_tiefling_names = {'Akmenos', 'Amnon', 'Barakas', 'Damakos', 'Ekemon', 'Iados', 'Kairon', 'Leucis', 'Melech', 'Mordai', 'Morthos', 'Pelaios', 'Skamos', 'Therai'};
female_tiefling_names = {'Akta', 'Anakis', 'Bryseis', 'Criella', 'Damaia', 'Ea', 'Kallista', 'Lerissa', 'Makaria', 'Nemeia', 'Orianna', 'Phelaia', 'Rieta'};
physique_tiefling = {'slim','Muscled', 'Bulky', 'Fat'} ;
tiefling_virtue_names = {'Art', 'Carrion', 'Chant', 'Creed', 'Despair', 'Excellence', 'Fear', 'Glory', 'Hope', 'Ideal', 'Music', 'Nowhere', 'Open', 'Poetry', 'Quest', 'Random', 'Reverence', 'Sorrow', 'Temerity', 'Torment', 'Weary'};
age_tiefling = [100,16];
height_tiefling = [5,6];
%--------------------------------------------------------------------------

%________________________________General Arrays____________________________
class_array = {'Barbarian', 'Bard', 'Cleric', 'Druid', 'Fighter', 'Monk', 'Paladin', 'Ranger', 'Rogue', 'Sorcerer', 'Warlock', 'Wizard'};
gender_array = {'Female', 'Male'};
%--------------------------------------------------------------------------


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Following below is the actual meat of this function that figures out what%
%the characters are.                                                      %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
gender = string_randomizer(gender_array);
switch(race)
    case{'Tiefling', 'tiefling'}
        switch(gender)
            case 'Female'
                first_name = string_randomizer(female_tiefling_names);                
            case 'Male'
                first_name = string_randomizer(male_tiefling_names);
        end
        last_name = string_randomizer(tiefling_virtue_names);
        physique = string_randomizer(physique_tiefling);
        age = age_generator(age_tiefling(1,1),age_tiefling(1,2));
        [feet,inches] = height_generator(height_tiefling(1,1),height_tiefling(1,2));
        subrace = 'No';
    
    case{'Human', 'human'}
        origin_choice = string_randomizer(human_origins);
        switch(gender)
            case 'Female'
                switch(origin_choice)
                    case {'Calishite','calishite'}
                        first_name = string_randomizer(human_calishite_female_names);
                        last_name = string_randomizer(human_calishite_surnames);
                    case {'Damaran', 'damaran'}
                        first_name = string_randomizer(human_damaran_female_names);
                        last_name = string_randomizer(human_damaran_surnames);
                    case {'Illuskan', 'illuskan'}
                        first_name = string_randomizer(human_illuskan_female_names);
                        last_name = string_randomizer(human_illuskan_surnames);
                    case {'Mulan', 'mulan'}
                        first_name = string_randomizer(human_mulan_female_names);
                        last_name = string_randomizer(human_mulan_surnames);
                    case {'Rashemi', 'rashemi'}
                        first_name = string_randomizer(human_rashemi_female_names);
                        last_name = string_randomizer(human_rashemi_surnames);
                    case {'Shou', 'shou'}
                        first_name = string_randomizer(human_shou_female_names);
                        last_name = string_randomizer(human_shou_surnames);
                    case {'Turami', 'turami'}
                        first_name = string_randomizer(human_turami_female_names);
                        last_name = string_randomizer(human_turami_surnames);
                end
            case 'Male'    
                switch(origin_choice)
                    case {'Calishite','calishite'}
                        first_name = string_randomizer(human_calishite_male_names);
                        last_name = string_randomizer(human_calishite_surnames);
                    case {'Damaran', 'damaran'}
                        first_name = string_randomizer(human_damaran_male_names);
                        last_name = string_randomizer(human_damaran_surnames);
                    case {'Illuskan', 'illuskan'}
                        first_name = string_randomizer(human_illuskan_male_names);
                        last_name = string_randomizer(human_illuskan_surnames);
                    case {'Mulan', 'mulan'}
                        first_name = string_randomizer(human_mulan_male_names);
                        last_name = string_randomizer(human_mulan_surnames);
                    case {'Rashemi', 'rashemi'}
                        first_name = string_randomizer(human_rashemi_male_names);
                        last_name = string_randomizer(human_rashemi_surnames);
                    case {'Shou', 'shou'}
                        first_name = string_randomizer(human_shou_male_names);
                        last_name = string_randomizer(human_shou_surnames);
                    case {'Turami', 'turami'}
                        first_name = string_randomizer(human_turami_male_names);
                        last_name = string_randomizer(human_turami_surnames);
                end
        end
        age = age_generator(age_human(1,1),age_human(1,2));
        [feet,inches] = height_generator(height_human(1,1),height_human(1,2));
        physique = string_randomizer(physique_human);
        subrace = origin_choice;
    case {'Dwarf', 'dwarf'}
        switch(gender)
            case 'Male'
                first_name = string_randomizer(male_dwarf_names);
            case 'Female'
                first_name = string_randomizer(female_dwarf_names);
        end 
        last_name = string_randomizer(dwarf_clan_names);
        physique = string_randomizer(physique_dwarf);
        subrace = string_randomizer(dwarf_subrace);
        age = age_generator(age_dwarf(1,1),age_dwarf(1,2));
        [feet,inches] = height_generator(height_dwarf(1,1),height_dwarf(1,2));
    case {'Elf','elf'}
        switch(gender)
            case 'Male'
                first_name = string_randomizer(male_elf_names);
            case 'Female'
                first_name = string_randomizer(female_elf_names);
        end
        last_name = string_randomizer(elf_surnames);
        physique = physique_elf;
        subrace = string_randomizer(elf_subrace);
        age = age_generator(age_elf(1,1),age_elf(1,2));
        [feet,inches] = height_generator(height_elf(1,1),height_elf(1,2));
    case {'Orc', 'orc'}
        switch(gender)
            case 'Male'
                first_name = string_randomizer(male_orc_names);
            case 'Female'
                first_name = string_randomizer(female_orc_names);
        end
        physique = string_randomizer(physique_orc);
        subrace = string_randomizer(orc_subrace);
        age = age_generator(age_orc(1,1),age_orc(1,2));
        [feet,inches] = height_generator(height_orc(1,1),height_orc(1,2));
        last_name = 'no';
        
    case {'Gnome','gnome'}
        switch(gender)
            case 'Male'
                first_name = string_randomizer(male_gnome_names);
            case 'Female'
                first_name = string_randomizer(female_gnome_names);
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
        nickname{1,end+1} = surname;
        physique = string_randomizer(physique_gnome);
        subrace = string_randomizer(gnome_subrace);
        age = age_generator(age_gnome(1,1),age_gnome(1,2));
        [feet,inches] = height_generator(height_gnome(1,1),height_gnome(1,2));
        last_name = nickname;
    case {'Dragonborn', 'dragonborn'}
        switch(gender)
            case 'Male'
                first_name = string_randomizer(dragonborn_male_names);
            case 'Female'
                first_name = string_randomizer(dragonborn_female_names);
        end
        physique = string_randomizer(physique_dragonborn);
        subrace = string_randomizer(dragonborn_ancestry);
        age = age_generator(age_dragonborn(1,1),age_dragonborn(1,2));
        [feet,inches] = height_generator(height_dragonborn(1,1),height_dragonborn(1,2));
        last_name = string_randomizer(dragonborn_surnames);
    case {'Halfling', 'halfling'}
        switch(gender)
            case 'Male'
                first_name = string_randomizer(male_halfling_names);
            case 'Female'
                first_name = string_randomizer(female_halfling_names);
        end
        subrace = string_randomizer(halfling_subrace);
        physique = string_randomizer(physique_halfling);
        age = age_generator(age_halfling(1,1),age_halfling(1,2));
        [feet,inches] =  height_generator(height_halfling(1,1),height_halfling(1,2));
        last_name = string_randomizer(halfling_family_names);
end
class = string_randomizer(class_array);
var = {' ft ', ' inches '};
numbers = {num2str(feet),num2str(inches),''};
height = strjoin(numbers,var);
data = [cellstr(subrace),cellstr(race),cellstr(gender),cellstr(class),cellstr(first_name),cellstr(last_name),cellstr(physique),num2cell(age),cellstr(height)];

end

