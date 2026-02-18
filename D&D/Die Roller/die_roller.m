function varargout = die_roller(varargin)
% DIE_ROLLER MATLAB code for die_roller.fig
%      DIE_ROLLER, by itself, creates a new DIE_ROLLER or raises the existing
%      singleton*.
%
%      H = DIE_ROLLER returns the handle to a new DIE_ROLLER or the handle to
%      the existing singleton*.
%
%      DIE_ROLLER('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in DIE_ROLLER.M with the given input arguments.
%
%      DIE_ROLLER('Property','Value',...) creates a new DIE_ROLLER or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before die_roller_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to die_roller_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help die_roller

% Last Modified by GUIDE v2.5 06-Feb-2018 23:17:46

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @die_roller_OpeningFcn, ...
                   'gui_OutputFcn',  @die_roller_OutputFcn, ...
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


% --- Executes just before die_roller is made visible.
function die_roller_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to die_roller (see VARARGIN)

% Choose default command line output for die_roller
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes die_roller wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = die_roller_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function d4_num_Callback(hObject, eventdata, handles)
% hObject    handle to d4_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of d4_num as text
%        str2double(get(hObject,'String')) returns contents of d4_num as a double


% --- Executes during object creation, after setting all properties.
function d4_num_CreateFcn(hObject, eventdata, handles)
% hObject    handle to d4_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end





function misc_die_Callback(hObject, eventdata, handles)
% hObject    handle to misc_die (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of misc_die as text
%        str2double(get(hObject,'String')) returns contents of misc_die as a double


% --- Executes during object creation, after setting all properties.
function misc_die_CreateFcn(hObject, eventdata, handles)
% hObject    handle to misc_die (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function d6_num_Callback(hObject, eventdata, handles)
% hObject    handle to d6_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of d6_num as text
%        str2double(get(hObject,'String')) returns contents of d6_num as a double


% --- Executes during object creation, after setting all properties.
function d6_num_CreateFcn(hObject, eventdata, handles)
% hObject    handle to d6_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function d8_num_Callback(hObject, eventdata, handles)
% hObject    handle to d8_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of d8_num as text
%        str2double(get(hObject,'String')) returns contents of d8_num as a double


% --- Executes during object creation, after setting all properties.
function d8_num_CreateFcn(hObject, eventdata, handles)
% hObject    handle to d8_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function d10_num_Callback(hObject, eventdata, handles)
% hObject    handle to d10_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of d10_num as text
%        str2double(get(hObject,'String')) returns contents of d10_num as a double


% --- Executes during object creation, after setting all properties.
function d10_num_CreateFcn(hObject, eventdata, handles)
% hObject    handle to d10_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function d12_num_Callback(hObject, eventdata, handles)
% hObject    handle to d12_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of d12_num as text
%        str2double(get(hObject,'String')) returns contents of d12_num as a double


% --- Executes during object creation, after setting all properties.
function d12_num_CreateFcn(hObject, eventdata, handles)
% hObject    handle to d12_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function d20_num_Callback(hObject, eventdata, handles)
% hObject    handle to d20_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of d20_num as text
%        str2double(get(hObject,'String')) returns contents of d20_num as a double


% --- Executes during object creation, after setting all properties.
function d20_num_CreateFcn(hObject, eventdata, handles)
% hObject    handle to d20_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dmisc_num_Callback(hObject, eventdata, handles)
% hObject    handle to dmisc_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dmisc_num as text
%        str2double(get(hObject,'String')) returns contents of dmisc_num as a double


% --- Executes during object creation, after setting all properties.
function dmisc_num_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dmisc_num (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% --- Executes on button press in d4_roll.
function d4_roll_Callback(hObject, eventdata, handles)
% hObject    handle to d4_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
number = str2num(get(handles.d4_num,'string'));
if isempty(number) == 1
    number = 1;
end 
[rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(number,4,0);  
string_output(rolls,total,comb_total,avg,avg_damage,expected_total)


% --- Executes on button press in d6_roll.
function d6_roll_Callback(hObject, eventdata, handles)
% hObject    handle to d6_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
number = str2num(get(handles.d6_num,'string'));
if isempty(number) == 1
    number = 1;
end 
[rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(number,6,0);  
string_output(rolls,total,comb_total,avg,avg_damage,expected_total)


% --- Executes on button press in d8_roll.
function d8_roll_Callback(hObject, eventdata, handles)
% hObject    handle to d8_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
number = str2num(get(handles.d8_num,'string'));
if isempty(number) == 1
    number = 1;
end 
[rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(number,8,0);  
string_output(rolls,total,comb_total,avg,avg_damage,expected_total)


% --- Executes on button press in d10_roll.
function d10_roll_Callback(hObject, eventdata, handles)
% hObject    handle to d10_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
number = str2num(get(handles.d10_num,'string'));
if isempty(number) == 1
    number = 1;
end 
[rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(number,10,0);  
string_output(rolls,total,comb_total,avg,avg_damage,expected_total)



% --- Executes on button press in d12_roll.
function d12_roll_Callback(hObject, eventdata, handles)
% hObject    handle to d12_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
number = str2num(get(handles.d12_num,'string'));
if isempty(number) == 1
    number = 1;
end 
[rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(number,12,0);  
string_output(rolls,total,comb_total,avg,avg_damage,expected_total)


% --- Executes on button press in d20_roll.
function d20_roll_Callback(hObject, eventdata, handles)
% hObject    handle to d20_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
number = str2num(get(handles.d20_num,'string'));
if isempty(number) == 1
    number = 1;
end    
[rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(number,20,0);  
string_output(rolls,total,comb_total,avg,avg_damage,expected_total)


% --- Executes on button press in dmisc_roll.
function dmisc_roll_Callback(hObject, eventdata, handles)
% hObject    handle to dmisc_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
number = str2num(get(handles.dmisc_num,'string'));
if isempty(number) == 1
    number = 1;
end 
num_sides = str2num(get(handles.misc_die,'string'));
if isempty(num_sides) == 1
    num_sides = 1;
end 
[rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(number,num_sides,0);  
string_output(rolls,total,comb_total,avg,avg_damage,expected_total)


% --- Executes on button press in clear_table.
function clear_table_Callback(hObject, eventdata, handles)
% hObject    handle to clear_table (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.d4_num,'string','')
set(handles.d6_num,'string','')
set(handles.d8_num,'string','')
set(handles.d10_num,'string','')
set(handles.d12_num,'string','')
set(handles.d20_num,'string','')
set(handles.dmisc_num,'string','')
set(handles.misc_die,'string','')
set(handles.atk_modifier,'string','')
set(handles.advantage,'value',0);
set(handles.disadvantage,'value',0);

% --- Executes on button press in roll_all_die.
function roll_all_die_Callback(hObject, eventdata, handles)
% hObject    handle to roll_all_die (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
d4 = str2num(get(handles.d4_num,'string'));
if isempty(d4) == 1
    d4 = 0;
end    

d6 = str2num(get(handles.d6_num,'string'));
if isempty(d6) == 1
    d6 = 0;
end

d8 = str2num(get(handles.d8_num,'string'));
if isempty(d8) == 1
    d8 = 0;
end    

d10 = str2num(get(handles.d10_num,'string'));
if isempty(d10) == 1
    d10 = 0;
end

d12 = str2num(get(handles.d12_num,'string'));
if isempty(d12) == 1
    d12 = 0;
end

d20 = str2num(get(handles.d20_num,'string'));
if isempty(d20) == 1
    d20 = 0;
end    

dmisc = str2num(get(handles.dmisc_num,'string'));
if isempty(dmisc) == 1
    dmisc = 0;
end
dice_array = [d4,d6,d8,d10,d12,d20,dmisc];
dice_number = [4,6,8,10,12,20,str2num(get(handles.misc_die,'string'))];
roll_array = [];
total_array = 0;
comb_total_array = 0;
avg_array = 0;
avg_damage_array = 0;
expected_total_array = 0;
for i = 1:length(dice_array)
    if dice_array(1,i) ~= 0
        [rolls,total,comb_total,avg,avg_damage,expected_total] = die_rolled(dice_array(1,i),dice_number(1,i),0);
        roll_array = [roll_array,rolls]; %#ok<AGROW>
        total_array = total_array + total;
        comb_total_array = comb_total_array + comb_total;
        avg_array = avg_array + avg;
        avg_damage_array = avg_damage_array + avg_damage;
        expected_total_array = expected_total_array + expected_total;
    end 
end    
string_output(roll_array,total_array,comb_total_array,avg_array,avg_damage_array,expected_total_array)


% --- Executes on button press in advantage.
function advantage_Callback(hObject, eventdata, handles)
% hObject    handle to advantage (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of advantage


% --- Executes on button press in disadvantage.
function disadvantage_Callback(hObject, eventdata, handles)
% hObject    handle to disadvantage (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of disadvantage



function atk_modifier_Callback(hObject, eventdata, handles)
% hObject    handle to atk_modifier (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of atk_modifier as text
%        str2double(get(hObject,'String')) returns contents of atk_modifier as a double


% --- Executes during object creation, after setting all properties.
function atk_modifier_CreateFcn(hObject, eventdata, handles)
% hObject    handle to atk_modifier (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in combat_roll.
function combat_roll_Callback(hObject, eventdata, handles)
% hObject    handle to combat_roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
adv = get(handles.advantage,'value');
dis = get(handles.disadvantage,'value');
modifier = str2num(get(handles.atk_modifier,'string'));
if isempty(modifier) == 1
    modifier = 0;
end    
if ((adv == 1) && (dis == 1)) || ((adv == 0) && (dis == 0))
    num_keep = rolld(20);
end
if ((adv == 1) && (dis == 0)) || ((adv == 0) && (dis == 1))
    [rolls,~,~,~,~,~] = die_rolled(2,20,modifier) ;
    if adv == 1
        num_keep = max(rolls);
    end  
    if dis == 1
        num_keep = min(rolls);
    end 
end  
nat_20_check = num_keep - modifier;
if nat_20_check == 20
    str_total = "I roll to hit with a: ";
    str_totals = [str_total "CRITICAL HIT"];
end    
if (nat_20_check ~= 20) && (nat_20_check ~= 1)
    string_total = "I roll to hit with a: ";
    str_totals = [string_total num2str(num_keep)];
end
if nat_20_check == 1
    str_total = "I roll to hit with a: ";
    str_totals = [str_total "CRITICAL FAILURE"];
end 
setappdata(0,'error',str_totals)
error_block




