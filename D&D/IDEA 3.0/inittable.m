function varargout = inittable(varargin)
% INITTABLE MATLAB code for inittable.fig
%      INITTABLE, by itself, creates a new INITTABLE or raises the existing
%      singleton*.
%
%      H = INITTABLE returns the handle to a new INITTABLE or the handle to
%      the existing singleton*.
%
%      INITTABLE('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in INITTABLE.M with the given input arguments.
%
%      INITTABLE('Property','Value',...) creates a new INITTABLE or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before inittable_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to inittable_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help inittable

% Last Modified by GUIDE v2.5 17-Dec-2017 02:15:30

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @inittable_OpeningFcn, ...
                   'gui_OutputFcn',  @inittable_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before inittable is made visible.
function inittable_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to inittable (see VARARGIN)

% Choose default command line output for inittable
handles.output = hObject;

set_initiative_table(hObject, eventdata, handles)
setappdata(0,'monster_info',{'',[],[]})


% Update handles structure
guidata(hObject, handles);

% UIWAIT makes inittable wait for user response (see UIRESUME)
% uiwait(handles.figure1);


function monster_name_tr_Callback(hObject, ~, handles)
% hObject    handle to monster_name_tr (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of monster_name_tr as text
%        str2double(get(hObject,'String')) returns contents of monster_name_tr as a double


% --- Executes during object creation, after setting all properties.
function monster_name_tr_CreateFcn(hObject, eventdata, handles)
% hObject    handle to monster_name_tr (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function monster_init_tr_Callback(hObject, eventdata, handles)
% hObject    handle to monster_init_tr (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of monster_init_tr as text
%        str2double(get(hObject,'String')) returns contents of monster_init_tr as a double


% --- Executes during object creation, after setting all properties.
function monster_init_tr_CreateFcn(hObject, eventdata, handles)
% hObject    handle to monster_init_tr (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Outputs from this function are returned to the command line.
function varargout = inittable_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%--------------------------------Button Functions--------------------------%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



% --- Executes on button press in clear_table.
function clear_table_Callback(hObject, eventdata, handles)
% hObject    handle to clear_table (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
x = get(handles.init_table,'Data');

if isempty(cell2mat(x(end,1))) == 1
    error = 'Tables are empty.';
    set_error(error)
end    
if isempty(cell2mat(x(end,1))) == 0
x(:,:) = [];
a = {'',[],[],[],[]};
x = [a;a];
set(handles.init_table,'Data',x)

y = get(handles.monster_reference_table,'Data');
y(:,:) = [];
a = {'','',[]};
y = [a;a];
set(handles.monster_reference_table,'Data',y);
end

% --- Executes on button press in remove_dead.
function remove_dead_Callback(hObject, eventdata, handles)
% hObject    handle to remove_dead (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
init_table = get(handles.init_table,'Data');
names = init_table(:,1);
dmg_taken = cell2mat(init_table(:,5));
hp = cell2mat(init_table(:,6));
player_info = getappdata(0,'player_info');
[player_names,~,~,~,~] = handle_players(player_info);

dead_creatures = find(dmg_taken >= hp)';

for i = length(dead_creatures):-1:1
    if sum(strcmpi(names(dead_creatures(1,i),1),player_names)) == 0
        init_table(dead_creatures(1,i),:) = [];
    end    
end  
set(handles.init_table,'Data',init_table)


 
 

% --- Executes on button press in remove_monster.
function remove_monster_Callback(hObject, eventdata, handles)
% hObject    handle to remove_monster (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
monster_name = get(handles.monster_name_tr,'String');

monster_init = str2num(get(handles.monster_init_tr,'String'));
init_table = get(handles.init_table,'Data');
[player_info,monster_info] = split_table(init_table);
init_of_table = cell2mat(init_table(:,2));
init_name = init_table(:,1);
x = find(monster_init == init_of_table);
number_creatures_removed = cell2mat(init_table(x,3));
[~,~,~,~,~,cr ] = monster_grabber( monster_name,1  );
[ xp ] = cr_xp( cr );
xp = xp * number_creatures_removed;
xp_now = str2num(get(handles.encounter_xp,'String'));
xp_now = xp_now - xp;
set(handles.encounter_xp,'String',num2str(xp_now));

if isempty(x) == 0
    for i = 1:length(x)
        if strcmpi(monster_name,init_name(x,1)) == 1
            init_table(x(1,i),:) = [];
        end
    end
    set(handles.init_table,'Data',init_table)
    set(handles.monster_name_tr,'String','Monster Name')
    set(handles.monster_init_tr,'String','Initiative')
   
difficulty = encounter_check(xp_now,sum(cell2mat(monster_info(:,3))));
set(handles.encounter_difficulty,'String',difficulty)
 
end






% --- Executes on button press in open_calc.
function open_calc_Callback(hObject, eventdata, handles)
% hObject    handle to open_calc (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
extra_features

% --- Executes on button press in add_creatures_to_encounter.
function add_creatures_to_encounter_Callback(hObject, eventdata, handles)
% hObject    handle to add_creatures_to_encounter (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
monsters_add = getappdata(0,'monster_info');
if isempty(cell2mat(monsters_add(:,2))) == 1
    if isempty(cell2mat(monsters_add(:,3))) == 1
        error = 'No monsters to add';
        set_error(error)
    end
end 
if isempty(cell2mat(monsters_add(:,2))) == 0
    if isempty(cell2mat(monsters_add(:,3))) == 0
        what_monster = monsters_add(:,1)';
        max_present = cell2mat(monsters_add(:,2)');
        number_per = cell2mat(monsters_add(:,3))';
        [ monster_name,monster_info,monster_init,~,monster_dmg_taken,book_number,books_use ] = organizecreature( what_monster,max_present,number_per );
        init_table = get(handles.init_table,'Data');
        [player_table,monster_table] = split_table(init_table);
        monster_names = [monster_table(:,1);monster_name'];
        monster_infos = [cell2mat(monster_table(:,3)');cell2mat(monster_table(:,4)');cell2mat(monster_table(:,6)')];
        monster_infos = [monster_infos,monster_info];
        monster_inits = [cell2mat(monster_table(:,2));monster_init'];
        monsters_dmg_taken = [cell2mat(monster_table(:,5));monster_dmg_taken'];
        
        for i = 1:length(monster_names')
            [~,~,~,monster_init_mod(i,1),~,~,~ ] = organizecreature(monster_names(i,1),1,1 );
        end
        
        playerstack = getappdata(0,'player_info');
        
        
        if length(playerstack(:,1)') ~= length(player_table(:,1)')
            set_error('Regrab the players please')
        end    
        if length(playerstack(:,1)') == length(player_table(:,1)')
            player_init_mod = playerstack(:,5);
            player_info = cell2mat([player_table(:,3)';player_table(:,4)';player_table(:,6)']);
            
            name_array = [player_table(:,1);monster_names];
            initiative_array = [cell2mat(player_table(:,2));monster_inits];
            initiative_mod = [cell2mat(player_init_mod);monster_init_mod];
            info_array = [player_info,monster_infos];
            dmg_taken = [cell2mat(player_table(:,5));monsters_dmg_taken];
            
            [ sorted_name_array, data ] = Initiative( name_array',initiative_array',initiative_mod',info_array,dmg_taken' );
            set(handles.init_table,'data',[sorted_name_array,num2cell(data)])
            setfindtable(hObject, eventdata, handles,monster_names,monster_infos(1,:))
            setappdata(0,'monster_info',{'',[],[]})
        end
         
    end
end    


% --- Executes on button press in regrab_players.
function regrab_players_Callback(hObject, eventdata, handles)
% hObject    handle to regrab_players (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
init_table = get(handles.init_table,'Data');
[player_info,monster_info] = split_table(init_table);
 player_info_new = getappdata(0,'player_info');
 if length(player_info_new') >= length(player_info') %added a player
     player_info = player_info_new;
 end    
 if length(player_info_new') < length(player_info') %deleted a player
     for i = length(player_info'):-1:1
         is_there = sum(strcmpi(player_info(i,1),player_info_new));
         if is_there == 0
             player_info(i,:) = [];
         end    
     end    
 end
 monster_init_mod = [];
 [a,~] = size(player_info);
 for i = 1:a
     [ ~,~,monster_init_mod(i,1),~,~,~ ] = monster_grabber( monster_info(i,1),1  );
 end    
player_init_mod = player_info_new(:,5);
 
 
 name_array = [player_info(:,1);monster_info(:,1)];
 initiative_array = cell2mat([player_info(:,2);monster_info(:,2)]);
 initiative_mod = [cell2mat(player_init_mod);monster_init_mod];
player_infos(1,1:a) = 1;
player_dmg(1,1:a) = 0;
 player_infos = [player_infos;cell2mat((player_info(:,3:4))')];
 monster_infos = cell2mat([monster_info(:,3)';monster_info(:,4)';monster_info(:,6)']);
 info_array = [player_infos,monster_infos];
 dmg_taken = [player_dmg';cell2mat(monster_info(:,5))];
 
 [ sorted_name_array, data ] = Initiative( name_array',initiative_array',initiative_mod',info_array,dmg_taken' );
 table = [sorted_name_array,num2cell(data)];
    set(handles.init_table,'Data',table);
    set(handles.init_table,'ColumnEditable',[false false false false true false])


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%---------------------------Seperate Functions----------------------------%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

function [player_info,monster_info] = split_table(init_table)
init_names = init_table(:,1);
[~,b] = xlsread('monster_manual.xlsx');
names_to_compare = b(2:end,1);
player_info = '';
monster_info = '';
for i = 1:length(init_table')
    if sum(strcmpi(init_names(i,1),names_to_compare)) == 0 %is player
        player_info = [player_info;init_table(i,:)];
    end    
    if sum(strcmpi(init_names(i,1),names_to_compare)) ~= 0 %is monster
        monster_info = [monster_info;init_table(i,:)];
    end
end    

function set_initiative_table(hObject, eventdata, handles)
player_info = getappdata(0,'player_info');
monster_info = getappdata(0,'monster_info');

if (isempty(player_info) == 0) && (isempty(monster_info) == 0)
    what_monster = monster_info(:,1)';
    max_present = cell2mat(monster_info(:,2)');
    number_per = cell2mat(monster_info(:,3))';

    [player_name,player_init,player_init_mod,info,player_dmg_taken] = handle_players(player_info);
    [ monster_name,monster_info,monster_init,monster_init_mod,monster_dmg_taken,book_number,books_use ] = organizecreature( what_monster,max_present,number_per );
    name_array = [player_name',monster_name];
    initiative_array = [cell2mat(player_init)',monster_init];
    initiative_mod = [cell2mat(player_init_mod)',monster_init_mod];
    info_array = [cell2mat(info),monster_info];
    dmg_array = [cell2mat(player_dmg_taken)',monster_dmg_taken];
    [ sorted_name_array, data ] = Initiative( name_array,initiative_array,initiative_mod,info_array,dmg_array );
    table = [sorted_name_array,num2cell(data)];
    set(handles.init_table,'Data',table);
    set(handles.init_table,'ColumnEditable',[false false false false true false])
    monster_locate = [unique(monster_name)',cell(books_use'),num2cell(book_number(:,1))];
    set(handles.monster_reference_table,'Data',monster_locate)

    current_xp = xp_calculator(max_present',book_number(:,2));
    set(handles.encounter_xp,'String',num2str(current_xp))
    difficulty_threshold = encounter_check(current_xp,sum(max_present));
    set(handles.encounter_difficulty,'String',difficulty_threshold)
end


function [ difficulty ] = encounter_check( monster_xp,number_present )
%-------------------------------Necessary Info----------------------------%
encounter_xp = [25,50,75,100;50,100,150,200;75,150,225,400;125,250,375,500;250,500,750,1100;300,600,900,1400;350,750,1100,1700;450,900,1400,2100;550,1100,1600,2400;600,1200,1900,2800;800,1600,2400,3600;1000,2000,3000,4000;1100,2200,3400,5100;1250,2500,3800,5700;1400,2800,4300,6400;1600,3200,4800,7200;2000,3900,5900,8800;2100,4200,6300,9500;2400,4900,7300,10900;2800,5700,8500,12700];
encounter_multiplier = [1,1.5,2,2,2,2,2.5,2.5,2.5,2.5,3,3,3,3,4,4,4,4];
%Challenge_array = [2,.125,.25,1,3;3,.25,1,2,4;4,.5,1,3,5;5,1,2,4,6;6,1,2,5,7;7,1,3,5,8;8,2,3,6,9;9,2,4,7,10;10,2,4,7,11;11,3,5,8,12;12,3,5,10,14];
xp_array = [0,0,0,0];
difficult_array = {'Easy', 'Medium', 'Hard', 'Deadly'};
%-----------------------------Grab from Excel-----------------------------%
player_info = getappdata(0,'player_info');
player_level = cell2mat(player_info(1:end,6)');
[~,c] = size(player_level);
for i = 1:c
    xp_array = xp_array + encounter_xp(player_level(1,i),1:4);
end  
if number_present > length(encounter_multiplier)
    number_present = length(encounter_multiplier);
end    
mult = encounter_multiplier(1,number_present);
monster_xp = monster_xp * mult;
%-------------------------------------------------------------------------%
if monster_xp <= xp_array(1,1)
    difficulty = difficult_array{1,1};
end
if monster_xp >= xp_array(1,4)
    difficulty = difficult_array{1,4};
end
if (monster_xp > xp_array(1,1)) && (monster_xp < xp_array(1,4))
    for i = 1:3
        if (xp_array(1,i+1) >= monster_xp) && (xp_array(1,i) <= monster_xp)
            q = xp_array(1,i+1) - monster_xp;
            w = monster_xp - xp_array(1,i);
            if q >= w
                difficulty = difficult_array{1,i};
            end 
            if q < w
                difficulty = difficult_array{1,i+1};
            end
        end     
    end
end

function [ output ] = rolld( a )

y = randperm(a);
output = y(1,1);

function [current_xp] = xp_calculator( number,cr )
current_xp = 0;
for i = 1:length(number)
     xp = cr_xp(cr(i,1));
     current_xp = current_xp + (xp*number(i,1));
end 

function [ xp ] = cr_xp( cr )
switch(cr)
    case 0
        xp = 10;
    case .125
        xp = 25;
    case .25    
        xp = 50;
    case .5
        xp = 100;
    case 1 
        xp = 200;
    case 2    
        xp = 450;
    case 3
        xp = 700;
    case 4
        xp = 1100;
    case 5    
        xp = 1800;
    case 6
        xp = 2300;
    case 7
        xp = 2900;
    case 8    
        xp = 3900;
    case 9
        xp = 5000;
    case 10
        xp = 5900;
    case 11
        xp = 7200;
    case 12    
        xp = 8400;
    case 13
        xp = 10000;
    case 14
        xp = 11500;
    case 15    
        xp = 13000;
    case 16
        xp = 15000;
    case 17
        xp = 18000;
    case 18    
        xp = 20000;
    case 19
        xp = 22000;
    case 20
        xp = 25000;
    case 21    
        xp = 33000;
    case 22
        xp = 41000;
    case 23
        xp = 50000;
    case 24    
        xp = 62000;
    case 25
        xp = 75000;
    case 26
        xp = 90000;
    case 27    
        xp = 105000;
    case 28
        xp = 120000;
    case 29
        xp = 135000;
    case 30
        xp = 155000;
        
        
end    

function [ sorted_name_array, data ] = Initiative( name_array,initiative_array,initiative_mod,info_array,dmg_taken )


organized_init = flip(sort(initiative_array));
%organized_init = [16,16,15,15,14]
%organized_mod = [3,3,2,1,2]

[~,iterations] = size(organized_init);
counter = 1;
break_limit = 1;
while length(unique(initiative_array)) ~= length(name_array) 
    vtf = find( initiative_array(1,counter) == initiative_array);
    mod_grab = initiative_mod(1,vtf);
        [~,e] = size(mod_grab);
        for j = 1:e-1
           m = mod_grab(1,j);
           n = mod_grab(1,j+1);
           if m > n
               initiative_array(1,vtf(1,j)) = initiative_array(1,vtf(1,j))+.01;
           end   
           if m < n
               initiative_array(1,vtf(1,j+1)) = initiative_array(1,vtf(1,j+1))+.01;
           end 
           if m == n
               q = 1; s = 1;
               while q == s
                   q = rolld(20);
                   s = rolld(20);
               end 
               if q > s
               initiative_array(1,vtf(1,j)) = initiative_array(1,vtf(1,j))+.01;
               end   
               if q < s
                   initiative_array(1,vtf(1,j+1)) = initiative_array(1,vtf(1,j+1))+.01;
               end
           end 
        end  
        counter = counter + 1;
        if counter > iterations
            counter = 1;
            break_limit = break_limit + 1;
            if break_limit == 1000
                break;
            end    
        end    
end    
organized_init = flip(sort(initiative_array));
for i = 1:iterations
   vtf = find(initiative_array == organized_init(1,i)); 
   sorted_name_array(1,i) = name_array(1,vtf);  %#ok<FNDSB,AGROW>
   sorted_info_array(1:3,i) = info_array(1:3,vtf); %#ok<AGROW>
   sorted_dmg_taken(1,i) = dmg_taken(1,vtf);
end 
sorted_dmg_taken = sorted_dmg_taken';
Armor_class = (sorted_info_array(2,1:end))';
Hitpoints = (sorted_info_array(3,1:end))';
sorted_number = (sorted_info_array(1,1:end))';
sorted_name_array = sorted_name_array';
organized_init = organized_init';
data = [organized_init,sorted_number,Armor_class,sorted_dmg_taken,Hitpoints];









function [name,init,ac,hp,number,dmg_taken] = handle_monster(monster_info)
creature_name = monster_info(:,1);
max_creature = monster_info(:,2);
number_per = monster_info(:,3);
what_monster = {[]};
for i = 1:length(creature_name')
    if max_creature(i,1) >= number_per(i,1)
        what_monster(1,i) = creature_name(i,1);
    end    
    
end    


function [name,init,init_mod,info,dmg_taken] = handle_players(player_info)
name = player_info(:,1);
init = player_info(:,2);
ac = player_info(:,3);
hp = player_info(:,4);
init_mod = player_info(:,5);
number = {[1]};
beta = {[1]};
dmg = {[0]};
dmg_taken = {[0]};
for i = 1:length(name')-1
    number = [number;beta];
    dmg_taken = [dmg_taken;dmg];
end
info = [number';ac';hp'];

function set_error(reason)
    setappdata(0,'error',reason)
    error_block
    pause(3)
    
function [ monster_name,monster_info,monster_init,monster_init_mod,monster_dmg_taken,book_number,books_use ] = organizecreature( what_monster,max_present,number_per )
monster_name = {};
monster_info = [];
monster_init_mod = [];
monster_init = [];
monster_dmg_taken = [];
   
for i = 1:length(what_monster)
    [ monster_name_ta,monster_info_ta,monster_init_mod_ta,book,page,cr ] = monster_grabber( what_monster(1,i),number_per(1,i)  );
    books_use{1,i} = book;
    book_number(i,1:2) = [page,cr];
    max = max_present(1,i);
    per = number_per(1,i);
    if strcmpi(monster_name_ta,'incorrect_input') == 1
        set_error('Monster does not exist');
    end 
    if strcmpi(monster_name_ta,'incorrect_input') == 0
        for j = 1:length(1:per:max)
            a = isempty(monster_info);
            if a == 0 %if something in table, append columns
                monster_name(1,end+1) = monster_name_ta;
                monster_info(1:3,end+1) = monster_info_ta;
                monster_init_mod(1,end+1) = monster_init_mod_ta;
            end
            if a == 1 %if nothing in table, set first column
                monster_name(1,1) = what_monster(1,j);
                monster_info(1:3,1) = monster_info_ta;
                monster_init_mod(1,1) = monster_init_mod_ta;
            end
            if j == length(1:per:max)
                value = rem(max,per);
                if value == 0
                    monster_info(1,end) = per;
                end
                if value ~= 0
                    monster_info(1,end) = value;
                end    
            end    
        end
    end
end
[~,o] = size(monster_init_mod);
for i = 1:o
    monster_init(1,i) = rolld(20) + monster_init_mod(1,i);
    monster_dmg_taken(1,i) = 0;
end

function setfindtable(hObject, eventdata, handles,monster_names,number_present)
smn = unique(monster_names);
for i = 1:length(smn)
    x = strcmpi(smn(i,1),monster_names);
    y = find(x == 1);
    number_here = 0;
    for j = 1:length(y)
        number_here = number_here + number_present(1,y(j,1));
    end 
    smnh(1,i) = number_here;
end    


encounter_xp = 0;
for i = 1:length(smn)
    [ ~,~,~,book,page,cr ] = monster_grabber( smn(i,1),1  );
    [current_xp] = xp_calculator( smnh(1,i),cr );
    encounter_xp = current_xp + encounter_xp;
    books_use{i,1} = book;
    pages_use(i,1) = page;
end  
set(handles.monster_reference_table,'Data',[cell(smn),cell(books_use),num2cell(pages_use)])
difficulty = encounter_check(encounter_xp,sum(smnh));
set(handles.encounter_difficulty,'String',difficulty)
set(handles.encounter_xp,'String',num2str(encounter_xp))

function [ monster_name,monster_info,monster_init_mod,book,page,cr ] = monster_grabber( monster_name,number_per  )
filename = 'monster_manual.xlsx';
[a,b] = xlsread(filename,'Monsters');
%-------------------------------------------------------------------------%
cr_rating = a(1:end,1);
armor_class = a(1:end,2);
hitpoint = a(1:end,3);
page_located = a(1:end,4);
init_mod = a(1:end,6);
name = b(1:end,1);
book = b(2:end,8);
%-------------------------------------------------------------------------%
x = strcmpi( name, monster_name);
x = find(x == 1);
[c,~] = size(x);
    if c < 1
        fprintf('Invalid input')
        monster_name = 'incorrect input';
        monster_info = [0;0;0];
        monster_init_mod = 0;
        book = 'Incorrect monster name';
        page = 0;
        cr = 0;
    end 
    if c >=1    
    cr = cr_rating(x-1,1);
    AC = armor_class(x-1,1);
    HP = hitpoint(x-1,1);
    page = page_located(x-1,1);
    initiative = init_mod(x-1,1);
    book = book{x-1,1};

    monster_info = [number_per;AC;HP];
    monster_init_mod = initiative;
    end

    
