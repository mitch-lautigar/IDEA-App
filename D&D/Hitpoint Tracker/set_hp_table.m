function varargout = set_hp_table(varargin)
% SET_HP_TABLE MATLAB code for set_hp_table.fig
%      SET_HP_TABLE, by itself, creates a new SET_HP_TABLE or raises the existing
%      singleton*.
%
%      H = SET_HP_TABLE returns the handle to a new SET_HP_TABLE or the handle to
%      the existing singleton*.
%
%      SET_HP_TABLE('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in SET_HP_TABLE.M with the given input arguments.
%
%      SET_HP_TABLE('Property','Value',...) creates a new SET_HP_TABLE or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before set_hp_table_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to set_hp_table_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help set_hp_table

% Last Modified by GUIDE v2.5 24-May-2018 10:47:10

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @set_hp_table_OpeningFcn, ...
                   'gui_OutputFcn',  @set_hp_table_OutputFcn, ...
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


% --- Executes just before set_hp_table is made visible.
function set_hp_table_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to set_hp_table (see VARARGIN)

% Choose default command line output for set_hp_table
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes set_hp_table wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = set_hp_table_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in clear_table.
function clear_table_Callback(hObject, eventdata, handles)
% hObject    handle to clear_table (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 x = {'',[]};
data = [x;x;x;x];
set(handles.monster_table,'Data',data)

% --- Executes on button press in insert_row.
function insert_row_Callback(hObject, eventdata, handles)
% hObject    handle to insert_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
where_insert = str2num(get(handles.row_insert,'String'));
table = get(handles.monster_table,'Data');
x = {'',[]};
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

% --- Executes on button press in delete_row.
function delete_row_Callback(hObject, eventdata, handles)
% hObject    handle to delete_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
where_delete = str2num(get(handles.row_delete,'String'));
table = get(handles.monster_table,'Data');
[b,~] = size(table);
if isempty(where_delete) == 1
    table(end,:) = [];
end 
if isempty(where_delete) == 0
    if (where_delete >= 1) & (where_delete <= b)
        table(where_delete,:) = [];
    end    
    if (where_delete < 1) | (where_delete > b)
        error_reason = 'That Row does not exist; yet.';
        set_error(error_reason)
    end
    
    set(handles.delete_row_number,'String','')
end
set(handles.monster_table,'Data',table)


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


% --- Executes during object creation, after setting all properties.
function delete_row_number_CreateFcn(hObject, eventdata, handles)
% hObject    handle to delete_row_number (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in table_set.
function table_set_Callback(hObject, eventdata, handles)
% hObject    handle to table_set (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
table_info = get(handles.monster_table,'data');
[a,~] = size(table_info);
for i = a:-1:1
    if isempty(cell2mat(table_info(i,2))) == 1
        table_info(i,:) = [];
    end    
end    
setappdata(0,'table_info',table_info)
clear_table_Callback(hObject, eventdata, handles)
combat_tracker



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
