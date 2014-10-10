unit uROLoginNeededForm;

{$IFNDEF MSWINDOWS}
{$I ../RemObjects.inc}
{$ELSE}
{$I ..\RemObjects.inc}
{$ENDIF}

interface

uses
  {$IFDEF FPC}LResources,{$ELSE}ValEdit,{$ENDIF}
  {$IFDEF MSWINDOWS}Windows, {$ENDIF}Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids,  uRORemoteService,
  uROClient, uRODynamicRequest, uRODL;

type

  { TROLoginNeededForm }

  {$IFDEF FPC}
  TValueListEditor = TStringGrid;
  {$ENDIF}

  TROLoginNeededForm = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cb_ServiceName: TComboBox;
    cb_MethodName: TComboBox;
    grd_Params: TValueListEditor;
    cb_MoreCallsNeeded: TCheckBox;
    btn_Ok: TBitBtn;
    btn_Cancel: TBitBtn;
    fDynamicRequest: TRODynamicRequest;
    fRemoteService: TRORemoteService;
    procedure cb_ServiceNameChange(Sender: TObject);
    procedure cb_MethodNameChange(Sender: TObject);
    procedure btn_OkClick(Sender: TObject);
  private
    fRodl: TRODLLibrary;
    procedure ValidateInput;
  public
    constructor Create(aRemoteService: TRORemoteService); reintroduce;
    class function Execute(aRemoteService: TRORemoteService): boolean;
  end;

var
  ROLoginNeededForm: TROLoginNeededForm;

implementation

uses
  uROClasses;
{$IFNDEF FPC}
{$R *.dfm}
{$ENDIF}

{ TROLoginNeededForm }

class function TROLoginNeededForm.Execute(aRemoteService: TRORemoteService): boolean;
var
  lContinue: boolean;
begin
  repeat
    with self.Create(aRemoteService) do try
      result := (ShowModal() = MrOk);
      lContinue := result and cb_MoreCallsNeeded.Checked;
    finally
      Free();
    end;
  until not lContinue;
end;

constructor TROLoginNeededForm.Create(aRemoteService: TRORemoteService);
var
  i: integer;
  s: TRODLService;
begin
  inherited Create(Application);
  fDynamicRequest.RemoteService.Channel := aRemoteService.Channel;
  fDynamicRequest.RemoteService.Message := aRemoteService.Message;
  fRodl := fDynamicRequest.RemoteService.GetRODLLibrary; //ToDo: show PleaseWaitForm?

  cb_ServiceName.Items.Clear();
  for i := 0 to fRodl.ServiceCount-1 do begin
    s := fRodl.Services[i];
    if not s.Abstract then begin
      cb_ServiceName.Items.Add(s.Name);
      if Pos('Login',s.Name) = 1 then
        cb_ServiceName.ItemIndex := cb_ServiceName.Items.Count-1
      else if Pos('DALogin',s.Name) = 1 then
        cb_ServiceName.ItemIndex := cb_ServiceName.Items.Count-1;
    end;
  end;
  cb_ServiceNameChange(nil);
  ValidateInput();
end;

procedure TROLoginNeededForm.cb_ServiceNameChange(Sender: TObject);
var
  lService: TRODLService;
  m: TRODLOperation;
  i: integer;
begin
  cb_MethodName.Items.Clear();
  cb_MethodName.Text := '';
  cb_MethodNameChange(Sender);

  lService := fRodl.FindService(cb_ServiceName.Text);
  while assigned(lService) do begin
    for i := 0 to lService.Default.Count-1 do begin
      m := lService.Default.Items[i];
      cb_MethodName.Items.Add(m.Name);
      if Pos('Login',m.Name) = 1 then
        cb_MethodName.ItemIndex := cb_MethodName.Items.Count-1;
    end;
    lService := fRodl.FindService(lService.Ancestor);
  end;
  cb_MethodNameChange(Sender);
  ValidateInput();
end;

procedure TROLoginNeededForm.cb_MethodNameChange(Sender: TObject);
var
  lService: TRODLService;
  lMethod: TRODLOperation;
  i: integer;
  p: TRORequestParam;
begin
  {$IFDEF FPC}
  grd_Params.RowCount:=1;
  {$ELSE}
  grd_Params.Strings.Clear();
  {$ENDIF}
  fDynamicRequest.MethodName := '';
  fDynamicRequest.RemoteService.ServiceName := '';
  fDynamicRequest.Params.Clear();
  ValidateInput();

  lService := fRodl.FindService(cb_ServiceName.Text);
  lMethod := nil;
  while assigned(lService) and not assigned(lMethod) do begin
    for i := 0 to lService.Default.Count-1 do begin
      if LowerCase(lService.Default[i].Name) = LowerCase(cb_MethodName.Text) then begin
        lMethod := lService.Default[i];
        break;
      end;
    end;
    lService := fRodl.FindService(lService.Ancestor);
  end;
  if not assigned(lMethod) then exit;

  fDynamicRequest.MethodName := lMethod.Name;
  fDynamicRequest.RemoteService.ServiceName := cb_ServiceName.Text;
  fDynamicRequest.RefreshParams(lMethod, true);

  for i := 0 to fDynamicRequest.Params.Count-1 do begin
    p := fDynamicRequest.Params[i];
    if p.Flag in [fIn, fInOut] then begin
      {$IFDEF FPC}
        grd_Params.RowCount:=grd_Params.RowCount+1;
        grd_Params.Cells[0,grd_Params.RowCount-1]:=p.Name+'='{+string(p.Value)};
      {$ELSE}
       grd_Params.Strings.Add(p.Name+'='{+string(p.Value)});
      {$ENDIF}
    end;
  end;

  ValidateInput();
end;

procedure TROLoginNeededForm.btn_OkClick(Sender: TObject);

  procedure SetParamValue(lName , lValue: string);
  var
    lParam: TRORequestParam;
  begin
    lParam := fDynamicRequest.ParamByName(lName);
    if assigned(lParam) then begin
      case lParam.DataType of
        rtString:  lParam.Value := lValue;
        rtUTF8String:  lParam.Value := lValue;
        rtWideString:  lParam.Value := lValue;
        rtInteger: lParam.Value := StrToInt(lValue);
        rtInt64:   lParam.Value := StrToInt64(lValue);
        rtBoolean: lParam.Value := LowerCase(lValue) = 'true';
      end;
    end;
  end;

var
  i: integer;
{$IFNDEF FPC}
  lValue: string;
{$ENDIF}
begin
  if fDynamicRequest.MethodName = '' then exit;
{$IFDEF FPC}
  for i := 1 to grd_Params.RowCount-1 do
    SetParamValue(grd_Params.Cells[0,i],grd_Params.Cells[1,i]);
{$ELSE}
  for i := 0 to grd_Params.Strings.Count-1 do begin
{$IFDEF DELPHI7UP}
    lValue := grd_Params.Strings.ValueFromIndex[i];
{$ELSE}
    lValue := grd_Params.Strings[i];
    Delete(lValue, 1, pos('=', lValue));
{$ENDIF}
    SetParamValue(grd_Params.Strings.Names[i],lValue);
  end;
{$ENDIF}

  //using f := new PleaseWaitForm() do
    fDynamicRequest.Execute();
end;

procedure TROLoginNeededForm.ValidateInput;
begin
  btn_Ok.Enabled := (fDynamicRequest.RemoteService.ServiceName <> '') and (fDynamicRequest.MethodName <> '');
end;

{$IFDEF FPC}
initialization
  {$I uROLoginNeededForm.lrs}
{$ENDIF FPC}
end.
