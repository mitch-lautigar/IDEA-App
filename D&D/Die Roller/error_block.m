function varargout = error_block(varargin)
% ERROR_BLOCK MATLAB code for error_block.fig
%      ERROR_BLOCK, by itself, creates a new ERROR_BLOCK or raises the existing
%      singleton*.
%
%      H = ERROR_BLOCK returns the handle to a new ERROR_BLOCK or the handle to
%      the existing singleton*.
%
%      ERROR_BLOCK('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in ERROR_BLOCK.M with the given input arguments.
%
%      ERROR_BLOCK('Property','Value',...) creates a new ERROR_BLOCK or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before error_block_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to error_block_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help error_block

% Last Modified by GUIDE v2.5 08-Dec-2017 01:14:38

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @error_block_OpeningFcn, ...
                   'gui_OutputFcn',  @error_block_OutputFcn, ...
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


% --- Executes just before error_block is made visible.
function error_block_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to error_block (see VARARGIN)

% Choose default command line output for error_block
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);
error_display = getappdata(0,'error');
set(handles.error_block,'String',error_display);
% UIWAIT makes error_block wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = error_block_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure

varargout{1} = handles.output;
