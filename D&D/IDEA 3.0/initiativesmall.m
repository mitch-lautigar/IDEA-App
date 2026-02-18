function varargout = initiativesmall(varargin)
% INITIATIVESMALL MATLAB code for initiativesmall.fig
%      INITIATIVESMALL, by itself, creates a new INITIATIVESMALL or raises the existing
%      singleton*.
%
%      H = INITIATIVESMALL returns the handle to a new INITIATIVESMALL or the handle to
%      the existing singleton*.
%
%      INITIATIVESMALL('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in INITIATIVESMALL.M with the given input arguments.
%
%      INITIATIVESMALL('Property','Value',...) creates a new INITIATIVESMALL or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before initiativesmall_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to initiativesmall_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help initiativesmall

% Last Modified by GUIDE v2.5 05-Dec-2017 13:39:56

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @initiativesmall_OpeningFcn, ...
                   'gui_OutputFcn',  @initiativesmall_OutputFcn, ...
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


% --- Executes just before initiativesmall is made visible.
function initiativesmall_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to initiativesmall (see VARARGIN)

% Choose default command line output for initiativesmall
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes initiativesmall wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = initiativesmall_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in manage_Players.
function manage_Players_Callback(hObject, eventdata, handles)
% hObject    handle to manage_Players (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
player_small

% --- Executes on button press in manage_Monster.
function manage_Monster_Callback(hObject, eventdata, handles)
% hObject    handle to manage_Monster (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
monstersmall

% --- Executes on button press in initiative.
function initiative_Callback(hObject, eventdata, handles)
% hObject    handle to initiative (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
inittable