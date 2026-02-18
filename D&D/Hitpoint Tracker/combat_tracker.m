function varargout = combat_tracker(varargin)
% COMBAT_TRACKER MATLAB code for combat_tracker.fig
%      COMBAT_TRACKER, by itself, creates a new COMBAT_TRACKER or raises the existing
%      singleton*.
%
%      H = COMBAT_TRACKER returns the handle to a new COMBAT_TRACKER or the handle to
%      the existing singleton*.
%
%      COMBAT_TRACKER('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in COMBAT_TRACKER.M with the given input arguments.
%
%      COMBAT_TRACKER('Property','Value',...) creates a new COMBAT_TRACKER or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before combat_tracker_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to combat_tracker_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help combat_tracker

% Last Modified by GUIDE v2.5 23-May-2018 23:53:36

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @combat_tracker_OpeningFcn, ...
                   'gui_OutputFcn',  @combat_tracker_OutputFcn, ...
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


% --- Executes just before combat_tracker is made visible.
function combat_tracker_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to combat_tracker (see VARARGIN)

% Choose default command line output for combat_tracker
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes combat_tracker wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = combat_tracker_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;
monster_table = getappdata(0,'table_info');
what_monster = monster_table(:,1);
max_present = cell2mat(monster_table(:,2));
[ monster_name,monster_info,~,~,monster_dmg_taken,~,~ ] = organizecreature( what_monster,max_present',1 );
monster_ac = num2cell(monster_info(2,:)');
monster_hp = num2cell(monster_info(3,:)');
for i = 1:length(monster_name)
    attacking(i,1) = {''};
    dmg_taken(i,1) = {[]};
end 
data = [monster_name',attacking,monster_ac,monster_hp,dmg_taken];
set(handles.combat_table,'data',data)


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

function [ monster_name,monster_info,monster_init,monster_init_mod,monster_dmg_taken,book_number,books_use ] = organizecreature( what_monster,max_present,number_per )
monster_name = {};
monster_info = [];
monster_init_mod = [];
monster_init = [];
monster_dmg_taken = [];
   
for i = 1:length(what_monster)
    [ monster_name_ta,monster_info_ta,monster_init_mod_ta,book,page,cr ] = monster_grabber( what_monster(i,1),1  );
    books_use{1,i} = book;
    book_number(i,1:2) = [page,cr];
    max = max_present(1,i);
    per = 1;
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
    
    monster_dmg_taken(1,i) = 0;
end
