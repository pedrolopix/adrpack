unit uHYUserProfile;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  {$IFDEF MSWINDOWS}Forms,{$ENDIF}
  {$IFDEF LINUX}QForms,{$ENDIF}
  Classes, uHYIntf;

type
  { Misc. }
  THYUserProfile = class;
  THYLoginResult = (lrOK, lrFailed, lrAborted);

  { IHYLoginForm }
  IHYLoginForm = interface
  ['{85799E58-83D5-4B6A-873E-7C83A5561F2B}']
    function GetUserID: string;
    procedure SetUserID(Value: string);
    function GetPassword: string;
    procedure SetPassword(Value: string);

    property UserID: string read GetUserID write SetUserID;
    property Password: string read GetPassword write SetPassword;
  end;

  { THYUserProfileAttribute }
  THYUserProfileAttribute = class(TCollectionItem)
  private
    fName: string;
    fValue: variant;

  protected
    function GetDisplayName: string; override;

  published
    property Name: string read fName write fName;
    property Value: variant read fValue write fValue;
  end;

  { THYUserProfileAttributes }
  THYUserProfileAttributes = class(TCollection)
  private
    function GetAttributes(Index: integer): THYUserProfileAttribute;

  protected

  public
    constructor Create(aUserProfile: THYUserProfile); virtual;
    destructor Destroy; override;

    function FindAttribute(const anAttributeName: string): THYUserProfileAttribute;
    function AttributeByName(const anAttributeName: string): THYUserProfileAttribute;

    property Attributes[Index: integer]: THYUserProfileAttribute read GetAttributes; default;
  end;

  { THYUserProfile }

  THYLoginEvent = procedure(Sender: THYUserProfile; const aUserID, aPassword: string; var LoginResult: THYLoginResult) of object;
  THYBeforeLoginEvent = procedure(Sender: THYUserProfile; const aUserID, aPassword: string) of object;
  THYAfterLoginEvent = procedure(Sender: THYUserProfile; var LoginResult: THYLoginResult) of object;

  THYUserProfileNotifyEvent = procedure(Sender: THYUserProfile) of object;
  THYUserProfile = class(TComponent)
  private
    fAttributes: THYUserProfileAttributes;
    fUserID: string;

    fPrivileges: TStringList;
    fOnChangePrivileges,
    fOnChangeUserID: THYUserProfileNotifyEvent;
    fOnProcessLogin: THYLoginEvent;
    fMaxLoginAttempts: integer;
    fOnAfterProcessLogin: THYAfterLoginEvent;
    fOnBeforeProcessLogin: THYBeforeLoginEvent;
    fOnAfterDisplayLoginForm: THYAfterLoginEvent;
    fOnBeforeDisplayLoginForm: THYBeforeLoginEvent;
    fDisplayCurrentUserID: boolean;
    fAutoHideMainForm: boolean;
    fAutoTerminateIfLoginFails: boolean;

    function GetAttributes: THYUserProfileAttributes;
    procedure SetAttributes(const Value: THYUserProfileAttributes);
    function GetPrivileges: string;
    procedure SetPrivileges(const Value: string);
    procedure SetUserID(const Value: string);
    procedure SetMaxLoginAttempts(const Value: integer);

  protected

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    function GetAttributeValue(const anAttributeName: string; const DefaultValue: string = ''): Variant;
    function HasPrivilege(const aPrivilege: string): boolean;

    procedure SetPrivilegeList(const aPrivilegeList: array of string);

    function Login(const aUserID, aPassword: string): THYLoginResult; overload;
    function Login(aFormClass: TFormClass): THYLoginResult; overload;

  published
    property UserID: string read fUserID write SetUserID;
    property Privileges: string read GetPrivileges write SetPrivileges;
    property Attributes: THYUserProfileAttributes read GetAttributes write SetAttributes;

    property MaxLoginAttempts: integer read fMaxLoginAttempts write SetMaxLoginAttempts;

    property OnChangeUserID: THYUserProfileNotifyEvent read fOnChangeUserID write fOnChangeUserID;
    property OnChangePrivileges: THYUserProfileNotifyEvent read fOnChangePrivileges write fOnChangePrivileges;

    property OnBeforeProcessLogin: THYBeforeLoginEvent read fOnBeforeProcessLogin write fOnBeforeProcessLogin;
    property OnAfterProcessLogin: THYAfterLoginEvent read fOnAfterProcessLogin write fOnAfterProcessLogin;

    property OnBeforeDisplayLoginForm: THYBeforeLoginEvent read fOnBeforeDisplayLoginForm write fOnBeforeDisplayLoginForm;
    property OnAfterDisplayLoginForm: THYAfterLoginEvent read fOnAfterDisplayLoginForm write fOnAfterDisplayLoginForm;

    property OnProcessLogin: THYLoginEvent read fOnProcessLogin write fOnProcessLogin;

    property AutoHideMainForm: boolean read fAutoHideMainForm write fAutoHideMainForm;
    property AutoTerminateIfLoginFails: boolean read fAutoTerminateIfLoginFails write fAutoTerminateIfLoginFails;
    property DisplayCurrentUserID: boolean read fDisplayCurrentUserID write fDisplayCurrentUserID;
  end;

implementation

uses
  {$IFDEF MSWINDOWS}Controls,{$ENDIF}
  {$IFDEF LINUX}QControls,{$ENDIF}
  {$IFDEF DELPHI6UP}Variants,{$ENDIF}
  uHYRes, SysUtils;

{ THYUserProfileAttribute }

function THYUserProfileAttribute.GetDisplayName: string;
var nme: string;
begin
  nme := Trim(fName);
  if (nme='') then nme := '<Unknown>';
  result := nme+'='+VarToStr(fValue);
end;

{ THYUserProfileAttributes }

constructor THYUserProfileAttributes.Create(aUserProfile: THYUserProfile);
begin
  inherited Create(THYUserProfileAttribute);
end;

destructor THYUserProfileAttributes.Destroy;
begin
  inherited;
end;

function THYUserProfileAttributes.AttributeByName(
  const anAttributeName: string): THYUserProfileAttribute;
begin
  result := FindAttribute(anAttributeName);
  if (result=NIL)
    then raise Exception.CreateFmt(err_UnknownAttribute, [anAttributeName]);
end;

function THYUserProfileAttributes.FindAttribute(
  const anAttributeName: string): THYUserProfileAttribute;
var i: integer;
begin
  result := NIL;
  for i := 0 to (Count-1) do
    if SameText(Attributes[i].Name, anAttributeName) then begin
      result := Attributes[i];
      Exit;
    end;
end;

function THYUserProfileAttributes.GetAttributes(
  Index: integer): THYUserProfileAttribute;
begin
  result := THYUserProfileAttribute(inherited Items[Index])
end;

{ THYUserProfile }

constructor THYUserProfile.Create(aOwner: TComponent);
begin
  inherited;

  fMaxLoginAttempts := 3;
  fPrivileges := TStringList.Create;
  fPrivileges.Sorted := TRUE;
  fPrivileges.Duplicates := dupIgnore;

  fAutoTerminateIfLoginFails := TRUE;
  fAutoHideMainForm := TRUE;

  fAttributes := THYUserProfileAttributes.Create(Self);
end;

destructor THYUserProfile.Destroy;
begin
  fAttributes.Free;
  fPrivileges.Free;

  inherited;
end;

function THYUserProfile.GetAttributes: THYUserProfileAttributes;
begin
  result := fAttributes;
end;

function THYUserProfile.GetAttributeValue(const anAttributeName,
  DefaultValue: string): Variant;
var attr: THYUserProfileAttribute;
begin
  attr := fAttributes.FindAttribute(anAttributeName);
  if (attr=NIL) then result := DefaultValue else result := attr.Value;
end;

function THYUserProfile.GetPrivileges: string;
begin
  result := fPrivileges.CommaText;
end;

function THYUserProfile.HasPrivilege(const aPrivilege: string): boolean;
begin
  result := fPrivileges.IndexOf(UpperCase(aPrivilege))>=0
end;

function THYUserProfile.Login(const aUserID, aPassword: string): THYLoginResult;
var loginuserid, loginpassword: string;
begin
  loginuserid := aUserID;
  loginpassword := aPassword;

  if Assigned(fOnBeforeProcessLogin)
    then fOnBeforeProcessLogin(Self, loginuserid, loginpassword);

  result := lrFailed;
  if Assigned(fOnProcessLogin)
    then fOnProcessLogin(Self, loginuserid, loginpassword, Result);

  if (result=lrOK) then fUserID := loginuserid;

  if Assigned(fOnAfterProcessLogin)
    then fOnAfterProcessLogin(Self, result);
end;

function THYUserProfile.Login(aFormClass: TFormClass): THYLoginResult;
var form: TForm;
    loginform: IHYLoginForm;
    i: integer;
    res: TModalResult;
begin
  form := aFormClass.Create(NIL);
  try
    if not Supports(form, IHYLoginForm, loginform) then Exit;

    if fDisplayCurrentUserID then
      loginform.UserID := UserID;

    loginform.Password := '';

    i := fMaxLoginAttempts;

    // Hides the main form
    if AutoHideMainForm then begin
      with Application do begin
        if (MainForm<>NIL)
          then MainForm.Hide
          else Application.ShowMainForm := FALSE;
      end;
    end;

    // Continues
    if Assigned(fOnBeforeDisplayLoginForm)
      then fOnBeforeDisplayLoginForm(Self, loginform.UserID, loginform.Password);

    while (i>0) do begin
      res := form.ShowModal;

      case res of
        mrOK: begin
          result := Login(loginform.UserID, loginform.Password);

          if (result=lrOK) then Break;
        end;
        else begin
          result := lrAborted;
          Break;
        end;
      end;

      Dec(i);
    end;

    if Assigned(fOnAfterDisplayLoginForm)
      then fOnAfterDisplayLoginForm(Self, result);

    // Shows the mainform or terminate the app
    if AutoHideMainForm then begin
      if (result=lrOK) then begin
        if (Application.MainForm<>NIL)
          then Application.MainForm.Show
          else Application.ShowMainForm := TRUE;
      end
    end;

    if (result<>lrOK) and AutoTerminateIfLoginFails
      then Application.Terminate;

  finally
    loginform := NIL;
    form.Free;
  end;
end;

procedure THYUserProfile.SetAttributes(
  const Value: THYUserProfileAttributes);
begin
  fAttributes.Assign(Value);
end;

procedure THYUserProfile.SetMaxLoginAttempts(const Value: integer);
begin
  if (Value>0)
    then fMaxLoginAttempts := Value;
end;

procedure THYUserProfile.SetPrivileges(const Value: string);
var idx: integer;
begin
  if (Value=Privileges) then Exit;

  fPrivileges.CommaText := UpperCase(Value);

  // Removes empty strings
  with fPrivileges do begin
    idx := IndexOf('');
    if (idx>=0) then Delete(idx);
  end;

  if Assigned(fOnChangePrivileges)
    then fOnChangePrivileges(Self);
end;

procedure THYUserProfile.SetPrivilegeList(
  const aPrivilegeList: array of string);
var privs: string;
    i: integer;
begin
  privs := '';
  for i := 0 to High(aPrivilegeList) do
    privs := privs+aPrivilegeList[i]+',';

  Privileges := privs;
end;

procedure THYUserProfile.SetUserID(const Value: string);
begin
  if (Value=UserID) then Exit;

  fUserID := Value;

  if Assigned(fOnChangeUserID)
    then fOnChangeUserID(Self);
end;

end.


