function varargout = set_excel_init(varargin)
% SET_EXCEL_INIT MATLAB code for set_excel_init.fig
%      SET_EXCEL_INIT, by itself, creates a new SET_EXCEL_INIT or raises the existing
%      singleton*.
%
%      H = SET_EXCEL_INIT returns the handle to a new SET_EXCEL_INIT or the handle to
%      the existing singleton*.
%
%      SET_EXCEL_INIT('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in SET_EXCEL_INIT.M with the given input arguments.
%
%      SET_EXCEL_INIT('Property','Value',...) creates a new SET_EXCEL_INIT or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before set_excel_init_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to set_excel_init_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help set_excel_init

% Last Modified by GUIDE v2.5 23-May-2018 21:08:23

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @set_excel_init_OpeningFcn, ...
                   'gui_OutputFcn',  @set_excel_init_OutputFcn, ...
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


% --- Executes just before set_excel_init is made visible.
function set_excel_init_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to set_excel_init (see VARARGIN)

% Choose default command line output for set_excel_init
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);
filename = 'initiative_spreadsheet.xlsx';

[~,b] = xlsfinfo(filename);
sheet_names = b';
for i = 1:length(b)
    [c,~] = xlsread(filename,sheet_names{i,1});
    [num_players(i,1),~] = size(c);
end    
data = [sheet_names,num2cell(num_players)];
set(handles.excel_table,'Data',data)
% UIWAIT makes set_excel_init wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = set_excel_init_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in excel_sheets.
function excel_sheets_Callback(hObject, eventdata, handles)
% hObject    handle to excel_sheets (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns excel_sheets contents as cell array
%        contents{get(hObject,'Value')} returns selected item from excel_sheets


% --- Executes during object creation, after setting all properties.
function excel_sheets_CreateFcn(hObject, eventdata, handles)
% hObject    handle to excel_sheets (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: listbox controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function excel_name_Callback(hObject, eventdata, handles)
% hObject    handle to excel_name (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of excel_name as text
%        str2double(get(hObject,'String')) returns contents of excel_name as a double


% --- Executes during object creation, after setting all properties.
function excel_name_CreateFcn(hObject, eventdata, handles)
% hObject    handle to excel_name (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in enter_init.
function enter_init_Callback(hObject, eventdata, handles)
% hObject    handle to enter_init (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
campaign_to_use =  get(handles.campaign_choice,'string');
if isempty(campaign_to_use) == 1
    campaign_to_use = '-1';
end    
campaign_table = get(handles.excel_table,'data');
[a,~] = size(campaign_table);
if (str2num(campaign_to_use) > a) || (str2num(campaign_to_use) <= 0) 
    set_error('Campaign number choice is not acceptable. Try again')
    set(handles.campaign_choice,'string','')
end    
if (str2num(campaign_to_use) <= a) && (str2num(campaign_to_use) > 0)
    setappdata(0,'filename','initiative_spreadsheet.xlsx')
    setappdata(0,'sheet',campaign_table(str2num(campaign_to_use),1) )
    
    close('set_excel_init');
    initiativesmall
end  


function campaign_choice_Callback(hObject, eventdata, handles)
% hObject    handle to campaign_choice (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of campaign_choice as text
%        str2double(get(hObject,'String')) returns contents of campaign_choice as a double


% --- Executes during object creation, after setting all properties.
function campaign_choice_CreateFcn(hObject, eventdata, handles)
% hObject    handle to campaign_choice (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
