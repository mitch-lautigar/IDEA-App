function varargout = player_small(varargin)
% PLAYER_SMALL MATLAB code for player_small.fig
%      PLAYER_SMALL, by itself, creates a new PLAYER_SMALL or raises the existing
%      singleton*.
%
%      H = PLAYER_SMALL returns the handle to a new PLAYER_SMALL or the handle to
%      the existing singleton*.
%
%      PLAYER_SMALL('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PLAYER_SMALL.M with the given input arguments.
%
%      PLAYER_SMALL('Property','Value',...) creates a new PLAYER_SMALL or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before player_small_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to player_small_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help player_small

% Last Modified by GUIDE v2.5 23-May-2018 12:26:28

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @player_small_OpeningFcn, ...
                   'gui_OutputFcn',  @player_small_OutputFcn, ...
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


% --- Executes just before player_small is made visible.
function player_small_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to player_small (see VARARGIN)

% Choose default command line output for player_small
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);
Load_excel_Callback(hObject, eventdata, handles)
% UIWAIT makes player_small wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = player_small_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;

function row_number_insert_Callback(hObject, eventdata, handles)
% hObject    handle to row_number_insert (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of row_number_insert as text
%        str2double(get(hObject,'String')) returns contents of row_number_insert as a double


% --- Executes during object creation, after setting all properties.
function row_number_insert_CreateFcn(hObject, eventdata, handles)
% hObject    handle to row_number_insert (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function row_number_delete_Callback(hObject, eventdata, handles)
% hObject    handle to row_number_delete (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of row_number_delete as text
%        str2double(get(hObject,'String')) returns contents of row_number_delete as a double


% --- Executes during object creation, after setting all properties.
function row_number_delete_CreateFcn(hObject, eventdata, handles)
% hObject    handle to row_number_delete (see GCBO)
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

% --- Executes on button press in set_player_init.
function set_player_init_Callback(hObject, eventdata, handles)
% hObject    handle to set_player_init (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
player_data = get(handles.player_table,'Data');
player_there = isempty(cell2mat(player_data(:,2:3)));
player_info = [player_data(:,1:5),player_data(:,end)];

if (player_there == 1)
    reason = 'No players in table. Saving this will have no players for initiative.';
    set_error(reason)
end
if (player_there == 0)
    init = player_info(:,2);
    check = isempty(cell2mat(init));
    if check == 0
    setappdata(0,'player_info',player_info)
    [a,~] = size(player_data);
    x = {[]};
    initiative = [];
        for i = 1:a
            initiative = [initiative;x];
        end
    player_data(:,2) = initiative;
    set(handles.player_table,'Data',player_data)
    end
    if check == 1
        reason = 'No initiative is in the table. Please enter player initiative.';
        set_error(reason)
    end    

end 

% --- Executes on button press in Load_excel.
function Load_excel_Callback(hObject, eventdata, handles)
% hObject    handle to Load_excel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
[armor_class,hitpoints,passive_perception,initiative_mod,spell_save_dc,character_level,faction,player_name] = seperate_init_table();
[a,~] = size(armor_class);
initiative(1:a,1) = {[]};   
data = [player_name,initiative,armor_class,hitpoints,initiative_mod,faction,passive_perception,spell_save_dc,character_level];
set(handles.player_table,'Data',data);

% --- Executes on button press in table_reset.
function table_reset_Callback(hObject, eventdata, handles)
% hObject    handle to table_reset (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 x = {'',[],[],[],[],'',[],[],[]};
data = [x;x;x;x];
set(handles.player_table,'Data',data)

% --- Executes on button press in insert_row.
function insert_row_Callback(hObject, eventdata, handles)
% hObject    handle to insert_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
where_insert = str2num(get(handles.row_number_insert,'String'));
table = get(handles.player_table,'Data');
x = {'',[],[0],[0],[0],'',[0],[0],[0]};
[b,~] = size(table);   
if where_insert == 1
    table = [x;table];
end 
if isempty(where_insert) == 1
    table = [table;x];
end    
if where_insert == b+1
    table = [table;x];
end
if (where_insert < b) & (where_insert > 1)
    table = [table(1:where_insert-1,:);x;table(where_insert:end,:)];
end 
if (where_insert > b) | (where_insert < 1)
    error_reason = 'Input in the box too "insert row" is incorrect. Please use a logical number.';
    set_error(error_reason)
end  
set(handles.player_table,'Data',table)
set(handles.row_number_insert,'String','')

% --- Executes on button press in delete_row.
function delete_row_Callback(hObject, eventdata, handles)
% hObject    handle to delete_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
where_delete = str2num(get(handles.row_number_delete,'String'));
table = get(handles.player_table,'Data');
[b,~] = size(table);
if isempty(where_delete)
    where_delete = b;
end    
if (where_delete >= 1) & (where_delete <= b)
    table(where_delete,:) = [];
end    
if (where_delete < 1) | (where_delete > b)
    error_reason = 'That Row does not exist; yet.';
    set_error(error_reason)
end
set(handles.player_table,'Data',table)
set(handles.row_number_delete,'String','')





% --- Executes on button press in save_excel.
function save_excel_Callback(hObject, eventdata, handles)
% hObject    handle to save_excel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
player_table = get(handles.player_table,'Data');
player_table(:,2) = [];
filename = getappdata(0,'filename');
sheet_write = string( getappdata(0,'sheet') );
[zeta,~] = xlsread(filename, sheet_write);
[a,~] = size(zeta); %size of spreadsheet
[b,~] = size(player_table); %size of table
if b > a
    
    writecell(player_table,filename,'sheet',sheet_write,'range','A2');
    %xlswrite(filename,player_table,sheet,'A2')
end 
if b <= a
    c = a - b;
     x = {'',[],[],[],'',[],[],[]};
     for i = 1:c
         player_table = [player_table;x];
         
     end  
     
     writecell(player_table,filename,'sheet',sheet_write,'range','A2');
     %xlswrite(filename,player_table,sheet,'A2')
end  


function [armor_class,hitpoints,passive_perception,initiative_mod,spell_save_dc,character_level,faction,player_name] = seperate_init_table()
filename = getappdata(0,'filename');
sheet = string( getappdata(0,'sheet') );
[a,b] = xlsread(filename, sheet);

%----------------------------Gets rid of string from excel----------------%
pn_locate = strcmpi('Player Name',b);%player_name_locate
[~,y] = find(pn_locate == 1);
player_name = b(2:end,y);
if y > 1
    a(:,y) = [];
    b(:,y) = [];
end
if y == 1
    b(:,y) = [];
end    

faction_locate = strcmpi('Faction',b);
[~,y] = find(faction_locate == 1);
faction = b(2:end,y);
if y > 1
    a(:,y) = [];
    b(:,y) = [];
end
if y == 1
    b(:,y) = [];
end
%-------------------------------------------------------------------------%
[~,c] = size(b);
for i = 1:c
    b(2:end,i) = num2cell(a(:,i));
end    

 ac_locate = strcmpi('Armor Class',b);
 [~,y] = find(ac_locate == 1);
 armor_class = b(2:end,y);

hp_locate = strcmpi('Hitpoints',b);
[~,y] = find(hp_locate == 1);
hitpoints = b(2:end,y);

im_locate = strcmpi('Initiative Mod',b);
[~,y] = find(im_locate == 1);
initiative_mod = b(2:end,y);

pp_locate = strcmpi('Passive Perception',b);
[~,y] = find(pp_locate == 1);
passive_perception = b(2:end,y);

 ssd_locate = strcmpi('Spell Save DC',b);
 [~,y] = find(ssd_locate == 1);
 spell_save_dc = b(2:end,y);

level_locate = strcmpi('Character Level',b);
[~,y] = find(level_locate == 1);
character_level = b(2:end,y);

function set_error(reason)
    setappdata(0,'error',reason)
    error_block
    pause(3)