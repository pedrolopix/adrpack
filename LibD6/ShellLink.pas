unit ShellLink;

interface

{$I VER.INC}
{$BOOLEVAL OFF}
{$IFDEF _VCL_6_UP}
  {$WARN UNIT_PLATFORM OFF}
  {$WARN SYMBOL_PLATFORM OFF}
{$ENDIF}
{$ifdef _VCL_7_UP}
  {$WARN UNSAFE_TYPE OFF}
  {$WARN UNSAFE_CODE OFF}
  {$WARN UNSAFE_CAST OFF}
{$endif}
{$IFDEF _CPPB_3_UP}
  {$ObjExportAll On}
{$ENDIF}

uses
  Windows, ShlObj, Messages, Classes, Controls, ShellBrowser, SysUtils,Dialogs,
  iniFiles, JamSelectionList, {$ifdef WIN32} Shell_Win32 {$else} Shell_DotNet{$endif};

type
  TJAMPathChanged = record
    Msg: Cardinal;
    FolderPIDL: PItemIDList;
    FilePIDL: PItemIdList;
    Result: Longint;
  end;

  TJamShellLink = class;

  IJamShellControl = interface
    procedure SetShellLink(aValue: TJamShellLink);
    function  GetShellLink: TJamShellLink;
    procedure PathChanged(FolderPIDL: PItemIdList);
    procedure FileChanged(FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
    procedure SelectAll;
    procedure Refresh;
    procedure SmartRefresh;
    function  GoUp: Boolean;
    property ShellLink: TJamShellLink read GetShellLink write SetShellLink;
  end;

  TJamShellControlList = class(TList)
  protected
    function  GetItem(aIndex: Integer): IJamShellControl;
    procedure SetItem(aIndex: Integer; newValue: IJamShellControl);
  public
    procedure Add(ShellControl: IJamShellControl);
    procedure Remove(ShellControl: IJamShellControl);
    property  Items[aIndex: Integer]: IJamShellControl read GetItem write SetItem; default;
  end;

  TJamShellLink = class(TComponent)
  private
    fJamShellControlList: TJamShellControlList;
    FEnabled : Boolean;
    FOnChange: TNotifyEvent;
    FSelectionList : TJamSelectionList;
    fShowParentFolderItem : Boolean;
  protected
    function  GetVersion: String;
    procedure SetVersion(s: String);
  public
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;
    procedure RegisterShellControl(ShellControl: IJamShellControl);
    procedure UnregisterShellControl(ShellControl: IJamShellControl);
    procedure PathChanged(Sender: IJamShellControl; PIDL: PItemIdList);
    procedure SelectAll(Sender: IJAmShellControl);
    procedure Refresh(Sender: IJamShellControl);
    procedure SmartRefresh(Sender: IJamShellControl);
    procedure GoUp(Sender: IJamShellControl);
    procedure FileChanged(Sender: IJamShellControl; FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
    property  SelectionList : TJamSelectionList read FSelectionList;
    property  ShowParentFolderItem: Boolean read fShowParentFolderItem write fShowParentFolderItem default True; // for internal use only
  published
    property Enabled: Boolean read FEnabled write FEnabled default True;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property Version: String read GetVersion write SetVersion stored false;
  end;

procedure Register;

implementation

uses FileCtrl;

procedure TJamShellLink.PathChanged(Sender: IJamShellControl; PIDL: PItemIdList);
var i: integer;
begin
  if not Enabled then exit;
  Enabled := False;
  for i := 0 to fJamShellControlList.Count - 1 do begin    // Iterate
    if Sender <> fJamShellControlList[i] then
      fJamShellControlList[i].PathChanged(PIDL);
  end;    // for
  Enabled := True;
  if Assigned(FOnChange) then FOnChange(Self);
end;

procedure TJamShellLink.SelectAll(Sender: IJamShellControl);
var i: Integer;
begin
  if not Enabled then exit;
  for i := 0 to fJamShellControlList.Count - 1 do begin    // Iterate
    if Sender <> fJamShellControlList[i] then
      fJamShellControlList[i].SelectAll;
  end;    // for
end;//SelectAll

procedure TJamShellLink.Refresh(Sender: IJamShellControl);
var i: Integer;
begin
  if not Enabled then exit;
  for i := 0 to fJamShellControlList.Count - 1 do begin    // Iterate
    if Sender <> fJamShellControlList[i] then
      fJamShellControlList[i].Refresh;
  end;// for
end;//Refresh

procedure TJamShellLink.SmartRefresh(Sender: IJamShellControl);
var i: Integer;
begin
  if not Enabled then exit;
  for i := 0 to fJamShellControlList.Count - 1 do begin    // Iterate
    if Sender <> fJamShellControlList[i] then
      fJamShellControlList[i].SmartRefresh;
  end;// for
end;//SmartRefresh

procedure TJamShellLink.GoUp(Sender: IJamShellControl);
var i: Integer;
begin
  if not Enabled then exit;
  for i := 0 to fJamShellControlList.Count - 1 do begin    // Iterate
    if Sender <> fJamShellControlList[i] then
      if fJamShellControlList[i].GoUp then exit;
  end;// for
  // If no other control performed the GoUp, let the sender do it
  Sender.GoUp;
end;//GoUp

procedure TJamShellLink.FileChanged(Sender: IJamShellControl; FolderPIDL: PItemIdList; FilePIDL: PItemIdList);
var i: Integer;
begin
  if not Enabled then exit;
  Enabled := False;
  for i := 0 to fJamShellControlList.Count - 1 do begin    // Iterate
    if Sender <> fJamShellControlList[i] then
      fJamShellControlList[i].FileChanged(FolderPIDL, FilePIDL);//TOOD: Is this correct?
  end;    // for
  Enabled := True;
  if Assigned(FOnChange) then FOnChange(Self);
end;//FileChanged

procedure TJamShellLink.UnregisterShellControl(ShellControl: IJamShellControl);
begin
  fJamShellControlList.Remove(ShellControl);
end;

procedure TJamShellLink.RegisterShellControl(ShellControl: IJamShellControl);
begin
  fJamShellControlList.Add(ShellControl);
end;

destructor TJamShellLink.Destroy;
begin
  fJamShellControlList.Free;
  FSelectionList.Free;
  inherited Destroy;
end;

constructor TJamShellLink.Create(AOwner: TComponent);
begin
  inherited Create(aOwner);
  fJamShellControlList := TJamShellControlList.Create;
  FEnabled := True;
  FSelectionList := TJamSelectionList.Create(Self);
  fShowParentFolderItem := True;
end;

function TJamShellLink.GetVersion: String;
begin
  Result := ClassName + JAM_COMPONENT_VERSION;
end;//GetVersion

procedure TJamShellLink.SetVersion(s: String);
begin
  // empty
end;//SetVersion

{ TJamShellControlList }

procedure TJamShellControlList.Add(ShellControl: IJamShellControl);
begin
  if IndexOf(Pointer(ShellControl))=-1 then
    inherited Add(Pointer(ShellControl));
end;

function TJamShellControlList.GetItem(aIndex: Integer): IJamShellControl;
begin
  Result := IJamShellControl(inherited Items[aIndex]);
end;

procedure TJamShellControlList.Remove(ShellControl: IJamShellControl);
begin
  inherited Remove(Pointer(ShellControl));
end;

procedure TJamShellControlList.SetItem(aIndex: Integer; newValue: IJamShellControl);
begin
  inherited Items[aIndex] := Pointer(newValue);
end;

procedure Register;
begin
  RegisterComponents('JAM Software', [TJamShellLink]);
end;

end.
