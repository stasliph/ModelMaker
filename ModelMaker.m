function varargout = ModelMaker(varargin)
% MODELMAKER MATLAB code for ModelMaker.fig
%      MODELMAKER, by itself, creates a new MODELMAKER or raises the existing
%      singleton*.
%
%      H = MODELMAKER returns the handle to a new MODELMAKER or the handle to
%      the existing singleton*.
%
%      MODELMAKER('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in MODELMAKER.M with the given input arguments.
%
%      MODELMAKER('Property','Value',...) creates a new MODELMAKER or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before ModelMaker_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to ModelMaker_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help ModelMaker

% Last Modified by GUIDE v2.5 21-Mar-2026 16:10:16

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @ModelMaker_OpeningFcn, ...
                   'gui_OutputFcn',  @ModelMaker_OutputFcn, ...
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


% --- Executes just before ModelMaker is made visible.
function ModelMaker_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to ModelMaker (see VARARGIN)

% Choose default command line output for ModelMaker
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes ModelMaker wait for user response (see UIRESUME)
% uiwait(handles.figure1);
handles.pb_PlotRawData.Enable = 'Off';


% --- Outputs from this function are returned to the command line.
function varargout = ModelMaker_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function ed_loaded_data_Callback(hObject, eventdata, handles)
% hObject    handle to ed_loaded_data (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of ed_loaded_data as text
%        str2double(get(hObject,'String')) returns contents of ed_loaded_data as a double


% --- Executes during object creation, after setting all properties.
function ed_loaded_data_CreateFcn(hObject, eventdata, handles)
% hObject    handle to ed_loaded_data (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pb_LoadData.
function pb_LoadData_Callback(hObject, eventdata, handles)
% hObject    handle to pb_LoadData (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
Data = get_csv_file_strct;

fname = evalin('base','fname');
pname = evalin('base','pname');

FullData.Data= Data;

handles.ed_loaded_data.String = [pname,fname];
handles.MainModel_str.UserData = FullData;

fldnms = fieldnames(Data);

handles.pu_independent_var.String = fldnms;
handles.pu_y_model.String = fldnms;
handles.pu_x1.String = fldnms;
handles.pu_x2.String = fldnms;
handles.pu_x3.String = fldnms;
handles.pu_x4.String = fldnms;
handles.pu_x5.String = fldnms;



% --- Executes on selection change in lb_modeling_terms.
function lb_modeling_terms_Callback(hObject, eventdata, handles)
% hObject    handle to lb_modeling_terms (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns lb_modeling_terms contents as cell array
%        contents{get(hObject,'Value')} returns selected item from lb_modeling_terms


% --- Executes during object creation, after setting all properties.
function lb_modeling_terms_CreateFcn(hObject, eventdata, handles)
% hObject    handle to lb_modeling_terms (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: listbox controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in lb_modeling_coeff.
function lb_modeling_coeff_Callback(hObject, eventdata, handles)
% hObject    handle to lb_modeling_coeff (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns lb_modeling_coeff contents as cell array
%        contents{get(hObject,'Value')} returns selected item from lb_modeling_coeff


% --- Executes during object creation, after setting all properties.
function lb_modeling_coeff_CreateFcn(hObject, eventdata, handles)
% hObject    handle to lb_modeling_coeff (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: listbox controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pb_PlotRawData.
function pb_PlotRawData_Callback(hObject, eventdata, handles)
% hObject    handle to pb_PlotRawData (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

FullData = handles.MainModel_str.UserData;

seg_var  = FullData.independent_Var{1};
seg_val  = str2num(FullData.independent_Val{1});

req_var  = FullData.Param_To_Model{1};

idx      = FullData.Data.(seg_var) == seg_val;

y        = FullData.Data.(req_var)(idx);

h = handles.ax_axes1;
cla(h);
plot(h,y,'color','b');gho;
title(h,sprintf('Data for %s at different %s values',req_var,seg_var));



%seg_var  = FullData.Independ
% --- Executes on button press in pb_ModelToText.
function pb_ModelToText_Callback(hObject, eventdata, handles)
% hObject    handle to pb_ModelToText (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

FullData = handles.MainModel_str.UserData;

strt_path = mfilename('fullpath');
strt_path(end-9:end) = [];

fid = fopen([strt_path,'ModelEquations.txt'],'a+');

model_string = [FullData.Param_To_Model{1},' = '];

ModelTerms = FullData.ModelTerms;

for i1=1:length(FullData.X)
    nm = ['X',num2str(i1)];
    ModelTerms = strrep(ModelTerms,nm,FullData.X{i1});
end

for i1= 1:length(ModelTerms)
    if i1 < length(ModelTerms)
        model_string = [model_string, [num2str(FullData.coeffs(i1)),' * ',ModelTerms{i1},' + ']];
    else
        model_string = [model_string, [num2str(FullData.coeffs(i1)),' * ',ModelTerms{i1}]];
    end
end


fprintf(fid,'%s\n',model_string);
fclose(fid);

    





% --- Executes on button press in pb_CalcModel.
function pb_CalcModel_Callback(hObject, eventdata, handles)
% hObject    handle to pb_CalcModel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

FullData = handles.MainModel_str.UserData;

ind_var  = FullData.independent_Var{1};

% prepare the data for mode fitting:
idx = FullData.Data.(ind_var) == str2num(FullData.independent_Val{1});
fldnms = fieldnames(FullData.Data);
for i1 = 1:length(fldnms)
    Data_for_analysis.(fldnms{i1}) = FullData.Data.(fldnms{i1})(idx);
end

% prepare the values:
X = {};
if ~strcmp(handles.pu_x1.String(handles.pu_x1.Value),ind_var)
    X = [X,handles.pu_x1.String(handles.pu_x1.Value)];
end

if ~strcmp(handles.pu_x2.String(handles.pu_x2.Value),ind_var)
    X = [X,handles.pu_x2.String(handles.pu_x2.Value)];
end

if ~strcmp(handles.pu_x3.String(handles.pu_x3.Value),ind_var)
    X = [X,handles.pu_x3.String(handles.pu_x3.Value)];
end

if ~strcmp(handles.pu_x4.String(handles.pu_x4.Value),ind_var)
    X = [X,handles.pu_x4.String(handles.pu_x4.Value)];
end

if ~strcmp(handles.pu_x5.String(handles.pu_x5.Value),ind_var)
    X = [X,handles.pu_x5.String(handles.pu_x5.Value)];
end

FullData.X = X;

res = Calculate_Model_Coeffs(Data_for_analysis,X,handles.lb_modeling_terms.String,handles.pu_y_model.String(handles.pu_y_model.Value));

handles.lb_modeling_coeff.String = cellstr(num2str(res));
handles.lb_modeling_coeff.Value  = 1;
FullData.coeffs = res;

handles.MainModel_str.UserData = FullData;


% --- Executes on button press in pb_ExportModel.
function pb_ExportModel_Callback(hObject, eventdata, handles)
% hObject    handle to pb_ExportModel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

FullData = handles.MainModel_str.UserData;

fname = mfilename('fullpath');
fname(end-9:end)=[];

b = sprintf('%s',datetime('now'));
b = strrep(b,'-','_');
b = strrep(b,':','_');
b = strrep(b,' ','_');
fname = [fname,'model_export_',b,'.mat'];
save(fname,'FullData');

% --- Executes on button press in pb_ImportModel.
function pb_ImportModel_Callback(hObject, eventdata, handles)
% hObject    handle to pb_ImportModel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

strt_path = mfilename('fullpath');
strt_path(end-9:end)=[];

[fname,pname] = uigetfile([strt_path,'*.mat'],'Select Model');

load([pname,fname]);

a = who;
if ~contains(a,'FullData')
    errordlg('No valid model found');
    return;
end

handles.MainModel_str.UserData = FullData;

handles.lb_modeling_coeff.String = num2str(FullData.coeffs);
handles.lb_modeling_coeff.Value  = 1;

handles.lb_modeling_terms.String = FullData.ModelTerms;
handles.lb_modeling_terms.Value  = 1;

fldnms = fieldnames(FullData.Data);

%assign the data:

handles.pu_independent_var.String = fldnms;
handles.pu_independent_var.Value  = find(contains(fldnms,FullData.independent_Var{1}));

ind_vals = unique(FullData.Data.(FullData.independent_Var{1}));

handles.pu_independent_val.String = num2str(ind_vals);
handles.pu_independent_var.Value  = find(ind_vals == str2num(FullData.independent_Val{1}));

handles.pu_y_model.String = fldnms;
handles.pu_y_model.Value  = find(contains(fldnms,FullData.Param_To_Model{1}));

handles.pb_PlotRawData.Enable = 'On';


for i1 = 1:5
    cont_name = ['pu_x',num2str(i1)];
    handles.(cont_name).String = fldnms;
    handles.(cont_name).Value  = 1;
end

for i1 = 1:length(FullData.X)
    cont_name = ['pu_x',num2str(i1)];
    handles.(cont_name).Value = find(contains(fldnms,FullData.X{i1}));
    
end




% --- Executes on selection change in pu_y_model.
function pu_y_model_Callback(hObject, eventdata, handles)
% hObject    handle to pu_y_model (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_y_model contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_y_model

FullData = handles.MainModel_str.UserData;

FullData.Param_To_Model = hObject.String(hObject.Value);

handles.MainModel_str.UserData = FullData;

handles.pb_PlotRawData.Enable = 'On';



% --- Executes during object creation, after setting all properties.
function pu_y_model_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_y_model (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pu_x1.
function pu_x1_Callback(hObject, eventdata, handles)
% hObject    handle to pu_x1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_x1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_x1


% --- Executes during object creation, after setting all properties.
function pu_x1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_x1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pu_x2.
function pu_x2_Callback(hObject, eventdata, handles)
% hObject    handle to pu_x2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_x2 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_x2


% --- Executes during object creation, after setting all properties.
function pu_x2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_x2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pu_x3.
function pu_x3_Callback(hObject, eventdata, handles)
% hObject    handle to pu_x3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_x3 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_x3


% --- Executes during object creation, after setting all properties.
function pu_x3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_x3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pu_x4.
function pu_x4_Callback(hObject, eventdata, handles)
% hObject    handle to pu_x4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_x4 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_x4


% --- Executes during object creation, after setting all properties.
function pu_x4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_x4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pu_x5.
function pu_x5_Callback(hObject, eventdata, handles)
% hObject    handle to pu_x5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_x5 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_x5


% --- Executes during object creation, after setting all properties.
function pu_x5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_x5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pu_independent_var.
function pu_independent_var_Callback(hObject, eventdata, handles)
% hObject    handle to pu_independent_var (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_independent_var contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_independent_var
FullData = handles.MainModel_str.UserData;

FullData.independent_Var = hObject.String(hObject.Value);

x = unique(FullData.Data.(FullData.independent_Var{1}));

handles.pu_independent_val.String = {num2str(x)};


handles.MainModel_str.UserData = FullData;


% --- Executes during object creation, after setting all properties.
function pu_independent_var_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_independent_var (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in pu_independent_val.
function pu_independent_val_Callback(hObject, eventdata, handles)
% hObject    handle to pu_independent_val (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns pu_independent_val contents as cell array
%        contents{get(hObject,'Value')} returns selected item from pu_independent_val

FullData = handles.MainModel_str.UserData;

FullData.independent_Val = hObject.String(hObject.Value);

handles.MainModel_str.UserData = FullData;



% --- Executes during object creation, after setting all properties.
function pu_independent_val_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pu_independent_val (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pb_LoadSettings.
function pb_LoadSettings_Callback(hObject, eventdata, handles)
% hObject    handle to pb_LoadSettings (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pb_AddTerm.
function pb_AddTerm_Callback(hObject, eventdata, handles)
% hObject    handle to pb_AddTerm (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
FullData = handles.MainModel_str.UserData;

str = inputdlg('Define a modeling term');

if ~isempty(str)
    ind = handles.lb_modeling_terms.Value;
    st  = handles.lb_modeling_terms.String;
    
    if isempty(st)
        st{ind} = str{1};
    else
        if ind ~= length(st)
            ind = length(st);
        end
        ind=ind+1;
        st{ind} = str{1};
    end
    handles.lb_modeling_terms.String = st;
    handles.lb_modeling_terms.Value  = ind;
   
end

FullData.ModelTerms = st;
handles.MainModel_str.UserData = FullData;

% --- Executes on button press in pb_RemoveTerm.
function pb_RemoveTerm_Callback(hObject, eventdata, handles)
% hObject    handle to pb_RemoveTerm (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


FullData = handles.MainModel_str.UserData;

ind = handles.lb_modeling_terms.Value;
st  = handles.lb_modeling_terms.String;

if isempty(st)
    return;
else
    st = [st(1:ind-1);st(ind+1:end)];
    ind=ind-1;
    
end
handles.lb_modeling_terms.String = st;
handles.lb_modeling_terms.Value  = ind;

FullData.ModelTerms = st;
handles.MainModel_str.UserData = FullData;

% --- Executes on button press in pb_PlotModel.
function pb_PlotModel_Callback(hObject, eventdata, handles)
% hObject    handle to pb_PlotModel (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

h = handles.ax_axes1;

FullData = handles.MainModel_str.UserData;

seg_var  = FullData.independent_Var{1};
seg_val  = str2num(FullData.independent_Val{1});

idx      = FullData.Data.(seg_var) == seg_val;

res = zeros(length(find(idx)),1);

%coeffs = str2num(handles.lb_modeling_coeff.String);
coeffs  = FullData.coeffs;
for i1=1:length(res)
    
    for i2 = 1 : length(FullData.X)
        X(i2) = FullData.Data.(FullData.X{i2})(i1);
        eval(['X',num2str(i2),' = X(i2);']);
    end
    
    for i3 = 1:length(FullData.ModelTerms)
        temp = eval(FullData.ModelTerms{i3});
        res(i1) = res(i1) + coeffs(i3) * temp;
    end
    
end

plot(h,res);





% --- Executes on mouse press over axes background.
function ax_axes1_ButtonDownFcn(hObject, eventdata, handles)
% hObject    handle to ax_axes1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- If Enable == 'on', executes on mouse press in 5 pixel border.
% --- Otherwise, executes on mouse press in 5 pixel border or over lb_modeling_terms.
function lb_modeling_terms_ButtonDownFcn(hObject, eventdata, handles)
% hObject    handle to lb_modeling_terms (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

ind = hObject.Value;
st  = hObject.String;

str = inputdlg('Adjust Model Relation','Update Term',1,st(ind));

st{ind} = str{1};
hObject.String = st;
FullData = handles.MainModel_str.UserData;
FullData.ModelTerm = st;
handles.MainModel_str.UserData = FullData;

% --- If Enable == 'on', executes on mouse press in 5 pixel border.
% --- Otherwise, executes on mouse press in 5 pixel border or over lb_modeling_coeff.
function lb_modeling_coeff_ButtonDownFcn(hObject, eventdata, handles)
% hObject    handle to lb_modeling_coeff (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

ind = hObject.Value;
st  = hObject.String;

str = inputdlg('Adjust Model Relation','Update Term',1,st(ind));

st{ind} = str{1};
hObject.String = st;
FullData = handles.MainModel_str.UserData;
FullData.coeffs(ind) = str2num(str{1});
handles.MainModel_str.UserData = FullData;



