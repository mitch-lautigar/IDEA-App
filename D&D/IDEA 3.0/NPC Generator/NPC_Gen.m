function varargout = NPC_Gen(varargin)
% NPC_GEN MATLAB code for NPC_Gen.fig
%      NPC_GEN, by itself, creates a new NPC_GEN or raises the existing
%      singleton*.
%
%      H = NPC_GEN returns the handle to a new NPC_GEN or the handle to
%      the existing singleton*.
%
%      NPC_GEN('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in NPC_GEN.M with the given input arguments.
%
%      NPC_GEN('Property','Value',...) creates a new NPC_GEN or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before NPC_Gen_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to NPC_Gen_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help NPC_Gen

% Last Modified by GUIDE v2.5 05-Jan-2021 12:40:04

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @NPC_Gen_OpeningFcn, ...
                   'gui_OutputFcn',  @NPC_Gen_OutputFcn, ...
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


% --- Executes just before NPC_Gen is made visible.
function NPC_Gen_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to NPC_Gen (see VARARGIN)

% Choose default command line output for NPC_Gen
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes NPC_Gen wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = NPC_Gen_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in stat_array.
function stat_array_Callback(hObject, eventdata, handles)
% hObject    handle to stat_array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns stat_array contents as cell array
%        contents{get(hObject,'Value')} returns selected item from stat_array


% --- Executes during object creation, after setting all properties.
function stat_array_CreateFcn(hObject, eventdata, handles)
% hObject    handle to stat_array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in phb_val.
function phb_val_Callback(hObject, eventdata, handles)
% hObject    handle to phb_val (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of phb_val


% --- Executes on button press in xge.
function xge_Callback(hObject, eventdata, handles)
% hObject    handle to xge (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of xge


% --- Executes on button press in checkbox3.
function checkbox3_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox3


% --- Executes on button press in ggr.
function ggr_Callback(hObject, eventdata, handles)
% hObject    handle to ggr (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of ggr


% --- Executes on button press in checkbox5.
function checkbox5_Callback(hObject, eventdata, handles)
% hObject    handle to checkbox5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of checkbox5


% --- Executes on button press in scag.
function scag_Callback(hObject, eventdata, handles)
% hObject    handle to scag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of scag


% --- Executes on button press in volo.
function volo_Callback(hObject, eventdata, handles)
% hObject    handle to volo (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of volo


% --- Executes on button press in wge.
function wge_Callback(hObject, eventdata, handles)
% hObject    handle to wge (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of wge


% --- Executes on selection change in Race_array.
function Race_array_Callback(hObject, eventdata, handles)
% hObject    handle to Race_array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns Race_array contents as cell array
%        contents{get(hObject,'Value')} returns selected item from Race_array


% --- Executes during object creation, after setting all properties.
function Race_array_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Race_array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in class_array.
function class_array_Callback(hObject, eventdata, handles)
% hObject    handle to class_array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns class_array contents as cell array
%        contents{get(hObject,'Value')} returns selected item from class_array


% --- Executes during object creation, after setting all properties.
function class_array_CreateFcn(hObject, eventdata, handles)
% hObject    handle to class_array (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in test_bleh.
function test_bleh_Callback(hObject, eventdata, handles)
% hObject    handle to test_bleh (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns test_bleh contents as cell array
%        contents{get(hObject,'Value')} returns selected item from test_bleh
% --- Executes during object creation, after setting all properties.


function test_bleh_CreateFcn(hObject, eventdata, handles)
% hObject    handle to test_bleh (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
