function varargout = monstersmall(varargin)
% MONSTERSMALL MATLAB code for monstersmall.fig
%      MONSTERSMALL, by itself, creates a new MONSTERSMALL or raises the existing
%      singleton*.
%
%      H = MONSTERSMALL returns the handle to a new MONSTERSMALL or the handle to
%      the existing singleton*.
%
%      MONSTERSMALL('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in MONSTERSMALL.M with the given input arguments.
%
%      MONSTERSMALL('Property','Value',...) creates a new MONSTERSMALL or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before monstersmall_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to monstersmall_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help monstersmall

% Last Modified by GUIDE v2.5 25-Dec-2017 11:47:43

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @monstersmall_OpeningFcn, ...
                   'gui_OutputFcn',  @monstersmall_OutputFcn, ...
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

function row_insert_Callback(hObject, eventdata, handles)
% hObject    handle to row_insert (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of row_insert as text
%        str2double(get(hObject,'String')) returns contents of row_insert as a double


% --- Executes during object creation, after setting all properties.
function row_insert_CreateFcn(hObject, eventdata, handles)
% hObject    handle to row_insert (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function row_delete_Callback(hObject, eventdata, handles)
% hObject    handle to row_delete (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of row_delete as text
%        str2double(get(hObject,'String')) returns contents of row_delete as a double


% --- Executes during object creation, after setting all properties.
function row_delete_CreateFcn(hObject, eventdata, handles)
% hObject    handle to row_delete (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes just before monstersmall is made visible.
function monstersmall_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to monstersmall (see VARARGIN)

% Choose default command line output for monstersmall
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes monstersmall wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = monstersmall_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% --- Executes on button press in monster_lookup.
function monster_lookup_Callback(hObject, eventdata, handles)
% hObject    handle to monster_lookup (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
str_to_check = get(handles.monster_tlu,'String');
filename = 'monster_manual.xlsx';
[a,b] = xlsread(filename, 'monsters');
monster_name = b(2:end,1);
x = contains(monster_name,str_to_check,'IgnoreCase',true);
y = find(x == 1)';
str_array = {};
for i = 1:length(y)
    str_array{1,end+1} = monster_name{y(1,i),1};
end 
data = [];
for i = 1:length(str_array)
    [ monster_name,~,~,book,page,~ ] = monster_grabber( str_array{1,i}  );
    data_add = [cellstr(monster_name),cellstr(book),num2cell(page)];
    data = [data;data_add];
end    
    
set(handles.monsterlookup_table,'Data',data)

% --- Executes on button press in insert_row.
function insert_row_Callback(hObject, eventdata, handles)
% hObject    handle to insert_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
table = get(handles.monster_table,'Data');
where_insert = str2num(get(handles.row_insert,'String'));
x = {'','',''};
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
set(handles.monster_table,'Data',table)
set(handles.row_insert,'String','')

% --- Executes on button press in save_appdata.
function save_appdata_Callback(hObject, eventdata, handles)
% hObject    handle to save_appdata (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
check_monster_table(hObject, eventdata, handles)
monster_info = get(handles.monster_table,'Data');

check = isempty(cell2mat(monster_info(:,2)));

x = get(handles.monster_table,'Data');
[a,~] = size(x);
filename = 'monster_manual.xlsx';
    [~,b] = xlsread(filename, 'monsters');
    monster_name = b(2:end,1);
    for i = 1:a
        zeta = sum(strcmpi(x(a,1),monster_name));
        if zeta == 0
            error = 'Input for creatures is not valid with monster database. Make sure your names are singular and that you check spelling on the provided search table.';
            set_error(error)
            return
        end    
    end

if check == 0
    
    setappdata(0,'monster_info',monster_info)
    reset_table_Callback(hObject, eventdata, handles)
end
if check == 1
    error = 'There are no creatures in the table!';
    set_error(error)
end    



% --- Executes on button press in delete_specified_row.
function delete_specified_row_Callback(hObject, eventdata, handles)
% hObject    handle to delete_specified_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
where_delete = str2num(get(handles.row_delete,'String'));
table = get(handles.monster_table,'Data');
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
set(handles.monster_table,'Data',table)
set(handles.row_delete,'String','')



% --- Executes on button press in reset_table.
function reset_table_Callback(hObject, eventdata, handles)
% hObject    handle to reset_table (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 x = {'',[],[]};
data = [x;x;x;x];
set(handles.monster_table,'Data',data)

   
    
    
function check_monster_table(hObject, eventdata, handles)
x = get(handles.monster_table,'Data');
[a,~] = size(x);
counter = 1;
if counter > a
    set(handles.error_list,'string','No monsters in monster table')
end 
if counter <= a
    for i = a:-1:1
        if isempty(cell2mat(x(i,2))) == 1
            x(i,:) = [];
        end    
    end
end 
set(handles.monster_table,'data',x)
 




% --- Executes when entered data in editable cell(s) in monster_table.
function monster_table_CellEditCallback(hObject, eventdata, handles)
% hObject    handle to monster_table (see GCBO)
% eventdata  structure with the following fields (see MATLAB.UI.CONTROL.TABLE)
%	Indices: row and column indices of the cell(s) edited
%	PreviousData: previous data for the cell(s) edited
%	EditData: string(s) entered by the user
%	NewData: EditData or its converted form set on the Data property. Empty if Data was not changed
%	Error: error string when failed to convert EditData to appropriate value for Data
% handles    structure with handles and user data (see GUIDATA)
