unit uHYInterfaceHelpers;

{$INCLUDE Hydra.inc}

interface

uses
  {$IFDEF DELPHI5}uHYD5Helpers,{$ENDIF}
  ComObj, ActiveX, Controls, Classes,
  uHYIntf, uHYCrossPlatformInterfaces, uHYCLRManagedPluginWrappers;

type
  THYFakeIDispatch = class(TInterfacedObject, IUnknown, IDispatch, ISupportErrorInfo)
  private
    function GetReferenceCount: Integer;

  protected
    { IUnknown }
    function _AddRef: Integer; virtual; stdcall;
    function _Release: Integer; virtual; stdcall;
    function QueryInterface(const IID: TGUID; out Obj): HResult; virtual; stdcall;

    { IDispatch }
    function GetTypeInfoCount(out Count: Integer): HResult; stdcall;
    function GetTypeInfo(Index, LocaleID: Integer; out TypeInfo): HResult; stdcall;
    function GetIDsOfNames(const IID: TGUID; Names: Pointer;
      NameCount, LocaleID: Integer; DispIDs: Pointer): HResult; stdcall;
    function Invoke(DispID: Integer; const IID: TGUID; LocaleID: Integer;
      Flags: Word; var Params; VarResult, ExcepInfo, ArgErr: Pointer): HResult; stdcall;

    { ISupportErrorInfo }
    function InterfaceSupportsErrorInfo(const iid: TIID): HResult; stdcall;

  public
    function SafeCallException(ExceptObject: TObject; ExceptAddr: Pointer): HResult; override;
    property ReferenceCount: Integer read GetReferenceCount;
  end;


  THYObjectAsPlugin = class(THYFakeIDispatch, IHYCrossPlatformInterface, IHYCrossPlatformPlugin)
  private
    fPlugin: TObject;
    fCrossPlatformHost: IHYCrossPlatformHost;
  private

    { IHYCrossPlatformPlugin }
    function get_Host: IHYCrossPlatformHost; safecall;
    procedure set_Host(const value: IHYCrossPlatformHost); safecall;

  protected
    { IUnknown }
    function QueryInterface(const IID: TGUID; out Obj): HResult; override; stdcall;

  public
    constructor Create(aPlugin: TObject);
    property CrossPlatformHost: IHYCrossPlatformHost read fCrossPlatformHost;
  end;

  THYControlAsVisualPlugin = class(THYObjectAsPlugin, IHYCrossPlatformVisualPlugin)
  private
    fControl: TWinControl;

    { IHYCrossPlatformVisualPlugin }
    procedure ShowParented(aParentHandle: Integer); safecall;
    procedure SetSize(aWidth: LongInt; aHeight: LongInt); safecall;
    procedure Hide; safecall;
    procedure Show; safecall;
    function HandleKeyboardAccelerator(const aChar: Word): WordBool; safecall;
    function GetDialogCode: LongInt; safecall;
    function GetHandle: LongInt; safecall;
    function ProcessTabKey(const aForward: WordBool): WordBool; safecall;
    function get_Visible: WordBool; safecall;
    procedure set_Visible(value: WordBool); safecall;

  protected
    function _AddRef: Integer; override; stdcall;
    function _Release: Integer; override; stdcall;
        
  public
    constructor Create(aControl: TWinControl);
  end;

  THYControlAsNonVisualPlugin = class(THYObjectAsPlugin, IHYCrossPlatformNonVisualPlugin)
  private
    fControl: TComponent;

    { IHYCrossPlatformNonVisualPlugin }
    procedure Start; safecall;
    procedure Stop; safecall;
    procedure Pause; safecall;
    procedure Resume; safecall;

  protected
    function _AddRef: Integer; override; stdcall;
    function _Release: Integer; override; stdcall;
       
  public
    constructor Create(aControl: TComponent);
  end;

function HYHandleSafeCallException(aObject:TObject; ExceptObject: TObject; ExceptAddr: Pointer): HResult;

implementation

uses
  Windows, Messages, Dialogs, SysUtils, Forms;

type
  THYWinControlHack = class(TWinControl)
  end;

{ THYFakeIDispatch }

function THYFakeIDispatch._AddRef: Integer;
begin
  result := inherited _AddRef();
end;

function THYFakeIDispatch._Release: Integer;
begin
  result := inherited _Release();
end;

function THYFakeIDispatch.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  result := inherited QueryInterface(IID, Obj);
end;

function THYFakeIDispatch.SafeCallException(ExceptObject: TObject;
  ExceptAddr: Pointer): HResult;
begin
  Result := HYHandleSafeCallException(self, ExceptObject, ExceptAddr);
end;

function THYFakeIDispatch.GetIDsOfNames(const IID: TGUID; Names: Pointer;
  NameCount, LocaleID: Integer; DispIDs: Pointer): HResult;
begin
  result := E_NOTIMPL;
end;

function THYFakeIDispatch.GetReferenceCount: Integer;
begin
  result := FRefCount;
end;

function THYFakeIDispatch.GetTypeInfo(Index, LocaleID: Integer;
  out TypeInfo): HResult;
begin
  result := E_NOTIMPL;
end;

function THYFakeIDispatch.GetTypeInfoCount(out Count: Integer): HResult;
begin
  Count := 0;
  result := S_OK;
end;

function THYFakeIDispatch.InterfaceSupportsErrorInfo(const iid: TIID): HResult;
begin
  if assigned(GetInterfaceEntry(iid)) then
    Result := S_OK
  else
    Result := S_FALSE;
end;

function THYFakeIDispatch.Invoke(DispID: Integer; const IID: TGUID;
  LocaleID: Integer; Flags: Word; var Params; VarResult, ExcepInfo,
  ArgErr: Pointer): HResult;
begin
  result := E_NOTIMPL;
end;

{ THYObjectAsPlugin }

constructor THYObjectAsPlugin.Create(aPlugin: TObject);
begin
  fPlugin := aPlugin;
end;

function THYObjectAsPlugin.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  if GetInterface(IID, Obj) then begin
    Result := 0
  end
  else begin
    if assigned(fPlugin) then begin
      if fPlugin.GetInterface(IID, Obj) then
        result := S_OK
      else
        result := E_NOINTERFACE;
    end
    else
      result := E_NOINTERFACE;
  end;
end;

function THYObjectAsPlugin.get_Host: IHYCrossPlatformHost;
begin
  result := fCrossPlatformHost;
end;

procedure THYObjectAsPlugin.set_Host(const value: IHYCrossPlatformHost);
var
  lHostAware: IHYHostAware;
  lHost: IHYHost;
begin
  fCrossPlatformHost := value;

  if Supports(fPlugin, IHYHostAware, lHostAware) then begin
    if Assigned(value) and Supports(value, IHYHost, lHost) then
      lHostAware.Host := lHost
    else
      lHostAware.Host := THYManagedHostWrapper.Create(value);
  end;
end;

{ THYControlAsVisualPlugin }

constructor THYControlAsVisualPlugin.Create(aControl: TWinControl);
begin
  inherited Create(aControl);
  fControl := aControl;
end;

function THYControlAsVisualPlugin.GetDialogCode: LongInt;
begin
  result := fControl.Perform(WM_GETDLGCODE, 0, 0);
end;

function THYControlAsVisualPlugin.GetHandle: LongInt;
begin
  result := fControl.Handle;
end;

function THYControlAsVisualPlugin.get_Visible: WordBool;
begin
  result := fControl.Visible;
end;

procedure THYControlAsVisualPlugin.Hide;
begin
  fControl.Hide();
end;

function THYControlAsVisualPlugin.ProcessTabKey(const aForward: WordBool): WordBool;
begin
  result := true;
  try
    if THYWinControlHack(fControl).FindNextControl(nil, not aForward, true, false) = GetParentForm(fControl).ActiveControl then begin
      GetParentForm(fControl).ActiveControl := nil;
      result := false;
    end else
      THYWinControlHack(fControl).SelectNext(GetParentForm(fControl).ActiveControl, aForward, true);
  except
    result := false;
  end;
end;

procedure THYControlAsVisualPlugin.SetSize(aWidth, aHeight: Integer);
begin
  fControl.SetBounds(fControl.Left, fControl.Top, aWidth, aHeight);
end;

procedure THYControlAsVisualPlugin.set_Visible(value: WordBool);
begin
  fControl.Visible := value;
end;

procedure THYControlAsVisualPlugin.Show;
begin
  fControl.Show();
end;

procedure THYControlAsVisualPlugin.ShowParented(aParentHandle: Integer);
begin
  fControl.ParentWindow := aParentHandle;
  fControl.Align :=alClient;
  Show();
end;

function THYControlAsVisualPlugin.HandleKeyboardAccelerator(const aChar: Word): WordBool;
begin
  // cloned from TWinControl.CNChar
  result := false;
  if (fControl.Perform(WM_GETDLGCODE, 0, 0) and DLGC_WANTCHARS = 0) and
    (fControl.Perform(CM_DIALOGCHAR,  aChar, 0) <> 0) then result := true;
end;

function THYControlAsVisualPlugin._AddRef: Integer;
{$IFDEF DELPHI5}
var
  Intf: IInterface;
{$ENDIF}
begin
  result := inherited _AddRef;
  {$IFDEF DELPHI5}
  if fControl.GetInterface(IInterface, Intf) then
    Intf._AddRef;
  {$ELSE}
  (fControl as IInterface)._AddRef;
  {$ENDIF}
end;

function THYControlAsVisualPlugin._Release: Integer;
{$IFDEF DELPHI5}
var
  Intf: IInterface;
{$ENDIF}
begin
  result := InterlockedDecrement(fRefCount);
  {$IFDEF DELPHI5}
  if fControl.GetInterface(IInterface, Intf) then
    Intf._Release;
  {$ELSE}
  (fControl as IInterface)._Release;
  {$ENDIF}
end;

{ THYControlAsNonVisualPlugin }

constructor THYControlAsNonVisualPlugin.Create(aControl: TComponent);
begin
  inherited Create(aControl);
  fControl := aControl;
end;

procedure THYControlAsNonVisualPlugin.Pause;
var
  lNonVisualPlugin: IHYNonVisualPlugin;
begin
  if Supports(fControl, IHYNonVisualPlugin, lNonVisualPlugin) then
    lNonVisualPlugin.Pause;
end;

procedure THYControlAsNonVisualPlugin.Resume;
var
  lNonVisualPlugin: IHYNonVisualPlugin;
begin
  if Supports(fControl, IHYNonVisualPlugin, lNonVisualPlugin) then
    lNonVisualPlugin.Resume;
end;

procedure THYControlAsNonVisualPlugin.Start;
var
  lNonVisualPlugin: IHYNonVisualPlugin;
begin
  if Supports(fControl, IHYNonVisualPlugin, lNonVisualPlugin) then
    lNonVisualPlugin.Start;
end;

procedure THYControlAsNonVisualPlugin.Stop;
var
  lNonVisualPlugin: IHYNonVisualPlugin;
begin
  if Supports(fControl, IHYNonVisualPlugin, lNonVisualPlugin) then
    lNonVisualPlugin.Stop;
end;

function THYControlAsNonVisualPlugin._AddRef: Integer;
{$IFDEF DELPHI5}
var
  Intf: IInterface;
{$ENDIF}
begin
  result := inherited _AddRef;
  {$IFDEF DELPHI5}
  if fControl.GetInterface(IInterface, Intf) then
    Intf._AddRef;
  {$ELSE}
  (fControl as IInterface)._AddRef;
  {$ENDIF}
end;

function THYControlAsNonVisualPlugin._Release: Integer;
{$IFDEF DELPHI5}
var
  Intf: IInterface;
{$ENDIF}
begin
  result := InterlockedDecrement(fRefCount);
  {$IFDEF DELPHI5}
  if fControl.GetInterface(IInterface, Intf) then
    Intf._Release;
  {$ELSE}
  (fControl as IInterface)._Release;
  {$ENDIF}
end;


const
  HY_ERROR_ID : TGUID = '{E479A438-2640-41D2-9DC6-1560C1D08B79}';

function StringToWidestring(const aString: string): WideString;
var
  I: Integer;
begin
  SetLength(Result, Length(aString));
  for i := 1 to Length(aString)-1 do
    Result[i] := WideChar(aString[I]);
end;

function HYHandleSafeCallException(aObject:TObject; ExceptObject: TObject; ExceptAddr: Pointer): HResult;
var
  lClassName: string;
  E: TObject;
  CreateError: ICreateErrorInfo;
  ErrorInfo: IErrorInfo;
begin
  Result := E_UNEXPECTED;
  E := ExceptObject;
  if Succeeded(CreateErrorInfo(CreateError)) then begin
    CreateError.SetGUID(HY_ERROR_ID);
    lClassName := aObject.ClassName;
    if MainInstance <> HInstance then
      lClassname := Format('%s in %s',[lClassName,ExtractFileName(GetModuleName(hInstance))]);
    CreateError.SetSource(PWideChar(StringToWidestring(E.ClassName+': '+lClassName)));
    if E is Exception then begin
      CreateError.SetDescription(PWideChar(WideString(Exception(E).Message)));
      CreateError.SetHelpContext(Exception(E).HelpContext);
      if (E is EOleSysError) and (EOleSysError(E).ErrorCode < 0) then
        Result := EOleSysError(E).ErrorCode;
    end;
    if CreateError.QueryInterface(IErrorInfo, ErrorInfo) = S_OK then
      SetErrorInfo(0, ErrorInfo);
  end;
end;

procedure HYSafeCallError(ErrorCode: Integer; ErrorAddr: Pointer);
var
  lSource: WideString;
  ErrorInfo: IErrorInfo;
  lDescription: WideString;
begin
  if GetErrorInfo(0, ErrorInfo) = S_OK then begin
    ErrorInfo.GetDescription(lDescription);
    ErrorInfo.GetSource(lSource);
    raise Exception.Create(lDescription+' ('+lSource+')') at ErrorAddr;
  end
  else begin
    raise Exception.Create('A "safecall" error occured, but the source object did not provide the proper error information. Sorry we cannot be more helpful at this time.') at ErrorAddr;
  end;
end;

initialization
  SafeCallErrorProc := @HYSafeCallError;
finalization
  SafeCallErrorProc := nil;
end.
