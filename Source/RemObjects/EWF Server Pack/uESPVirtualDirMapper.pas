unit uESPVirtualDirMapper;

{----------------------------------------------------------------------------}
{ RemObjects EWF Server Pack 2.0 - Core Library
{
{ compiler: Delphi 6 and up
{ platform: Win32
{
{ (c)opyright RemObjects Software. All rights reserved.
{
{ Using this code requires a valid license of RemObjects EWF Server Pack 2.0
{ which can be obtained at http://www.remobjects.com.
{----------------------------------------------------------------------------}

{$INCLUDE EWFServerPack.inc}

interface

uses
  Windows,
  SysUtils,
  Messages,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  Menus,
  StdCtrls,
  ExtCtrls,
  uESPConsts;

const
  cRecordLimitForKBDisplay = 1000;

resourcestring
  rsBytes = 'Bytes';
  rsKBytes = 'KB';
  rsDirectory = '[Directory]';

type
  TESPVirtualDirMapper = class;
  TVDirMapps = class;

  TVDirMapp = class(TCollectionItem)
  private
    FLocalDir: string;
    FRemoteDir: string;
    function GetCollection: TVDirMapps;
    procedure SetCollection(const Value: TVDirMapps); reintroduce;
    procedure SetLocalDir(const Value: string);
    procedure SetRemoteDir(const Value: string);
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    procedure Assign(Source: TPersistent); override;
    property Collection: TVDirMapps read GetCollection write SetCollection;
  published
    property LocalDir: string read FLocalDir write SetLocalDir;
    property RemoteDir: string read FRemoteDir write SetRemoteDir;
  end; { TVDirMapp }

  TVDirMapps = class(TCollection)
  private
    fESPVirtualDirMapper: TESPVirtualDirMapper;
    function GetItem(Index: Integer): TVDirMapp;
    procedure SetItem(Index: Integer; const Value: TVDirMapp);
  protected
    function GetOwner: TPersistent; override;
    procedure Update(Item: TCollectionItem); override;
  public
    constructor Create(AOwner: TESPVirtualDirMapper);
    function Add: TVDirMapp;
    function FindItemID(ID: Integer): TVDirMapp;
    function Insert(Index: Integer): TVDirMapp;
    property Items[Index: Integer]: TVDirMapp read GetItem write SetItem; default;
    function Owner: TESPVirtualDirMapper; reintroduce;
  published
  end; { TVDirMapps }

  TESPVirtualDirMapper = class(TComponent)
  private
    FVDirMapps: TVDirMapps;
    procedure SetVDirMapps(const Value: TVDirMapps);
    function GetModuleFileName: string;
  protected
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function DirIsMapped(aRemoteDir: string; var aRootDir: string;
      var ReadSubDirs, AllowDownload: boolean): boolean;
    function RemoteDirToLocalDir(aRemoteDir: string): string;
  published
    property VDirMapps: TVDirMapps read FVDirMapps write SetVDirMapps;
  end; { TESPVirtualDirMapper }


implementation

destructor TESPVirtualDirMapper.Destroy;
begin
  inherited Destroy;
end; { Destroy }

constructor TESPVirtualDirMapper.Create(AOwner: TComponent);
{ Creates an object of type TESPVirtualDirMapper, and initializes properties. }
begin
  inherited Create(AOwner);
  FVDirMapps := TVDirMapps.create(self);
end; { Create }

{ TVDirMapp }

procedure TVDirMapp.Assign(Source: TPersistent);
begin
  if Source is TVDirMapp then begin
    // Copy properties here
    FLocalDir := TVDirMapp(Source).LocalDir;
    FRemoteDir := TVDirMapp(Source).RemoteDir;
    Changed(False);
  end
  else
    inherited Assign(Source);
end;

constructor TVDirMapp.Create(Collection: TCollection);
begin
  inherited;

end;

function TVDirMapp.GetCollection: TVDirMapps;
begin
  result := TVDirMapps(inherited Collection);
end;

function TVDirMapp.GetDisplayName: string;
begin
  result := '"' + FRemoteDir + '" -> "' + FLocalDir + '"';
end;

procedure TVDirMapp.SetCollection(const Value: TVDirMapps);
begin
  inherited Collection := Value;
end;

procedure TVDirMapp.SetLocalDir(const Value: string);
begin
  if Value <> LocalDir then begin
    FLocalDir := Value;
    Changed(False);

    if (FRemoteDir = '') then FRemoteDir := ExtractFileName(FLocalDir);
  end;
end;

procedure TVDirMapp.SetRemoteDir(const Value: string);
begin
  if Value <> RemoteDir then begin
    FRemoteDir := Value;
    Changed(False);
  end;
end;

{ TVDirMapps }

function TVDirMapps.Add: TVDirMapp;
begin
  result := TVDirMapp(inherited Add);
end;

constructor TVDirMapps.Create(AOwner: TESPVirtualDirMapper);
begin
  inherited Create(TVDirMapp);
  fESPVirtualDirMapper := AOwner;
end;

function TVDirMapps.FindItemID(ID: Integer): TVDirMapp;
begin
  result := TVDirMapp(inherited FindItemID(ID));
end;

function TVDirMapps.GetItem(Index: Integer): TVDirMapp;
begin
  result := TVDirMapp(inherited Items[Index]);
end;

function TVDirMapps.GetOwner: TPersistent;
begin
  result := fESPVirtualDirMapper;
end;

function TVDirMapps.Insert(Index: Integer): TVDirMapp;
begin
  result := TVDirMapp(inherited Insert(Index));
end;

function TVDirMapps.Owner: TESPVirtualDirMapper;
var
  AOwner: TPersistent;
begin
  AOwner := inherited Owner;
  if AOwner is TESPVirtualDirMapper then
    result := TESPVirtualDirMapper(AOwner)
  else
    result := nil;
end;

procedure TVDirMapps.SetItem(Index: Integer; const Value: TVDirMapp);
begin
  inherited Items[Index] := Value;
end;

procedure TVDirMapps.Update(Item: TCollectionItem);
begin
  inherited;

end;

{TESPVirtualDirMapper}

function TESPVirtualDirMapper.DirIsMapped(aRemoteDir: string; var aRootDir: string;
  var ReadSubDirs, AllowDownload: boolean): boolean;
var
  I: Integer;
begin
  result := false;

  for I := 0 to FVDirMapps.Count - 1 do {// Iterate} begin
    if SameText(FVDirMapps.Items[i].RemoteDir,
      Copy(aRemoteDir, 1, Length(FVDirMapps.Items[i].RemoteDir))) then begin
      aRootDir := FVDirMapps.Items[i].RemoteDir;

      if (Length(aRemoteDir) = Length(FVDirMapps.Items[i].RemoteDir)) then
        result := true
    end;
  end; // for
end;

procedure TESPVirtualDirMapper.SetVDirMapps(const Value: TVDirMapps);
begin
  FVDirMapps := Value;
end;

function TESPVirtualDirMapper.RemoteDirToLocalDir(aRemoteDir: string): string;
var
  MappedVDirLength: Integer;
  I, j: Integer;
  iRemDir, iRemDirM, iLocDir: string;
begin
  result := '';

  iRemDir := aRemoteDir;
  //Remove first and last slash form RemoteDir
  if Pos('/', iRemDir) = 1 then
    System.Delete(iRemDir, 1, 1);
  if Copy(iRemDir, Length(iRemDir), 1) = '/' then
    System.Delete(iRemDir, Length(iRemDir), Length(iRemDir));

  for I := 0 to FVDirMapps.Count - 1 do // Iterate
  begin
    iRemDirM := FVDirMapps.Items[i].RemoteDir;
    //Remove first and last slash from mapped RemoteDir
    if Pos('/', iRemDirM) = 1 then
      System.Delete(iRemDirM, 1, 1);
    if Copy(iRemDirM, Length(iRemDirM), 1) = '/' then
      System.Delete(iRemDirM, Length(iRemDirM), Length(iRemDirM));

    if SameText(iRemDir, iRemDirM) then //directory is mapped!
    begin
      iLocDir := IncludeTrailingPathDelimiter(FVDirMapps.Items[i].LocalDir);
      if Pos('\', iLocDir) = 1 then
        System.Delete(iLocDir, 1, 1);

      result := ExtractFilePath(GetModuleFileName) + iLocDir;
    end;
  end; // for

  if result = '' then //VDir is not exactly mapped
  begin
    MappedVDirLength := 1000;
    j := -1;
    for I := 0 to FVDirMapps.Count - 1 do begin // Iterate
      iRemDirM := FVDirMapps.Items[i].RemoteDir;
    //Remove first and last slash from mapped RemoteDir
      if Pos('/', iRemDirM) = 1 then
        System.Delete(iRemDirM, 1, 1);
      if Copy(iRemDirM, Length(iRemDirM), 1) = '/' then
        System.Delete(iRemDirM, Length(iRemDirM), Length(iRemDirM));

      if SameText(iRemDirM, Copy(iRemDir, 1, Length(iRemDirM))) then
        if Length(iRemDirM) < MappedVDirLength then begin
          MappedVDirLength := Length(iRemDirM);
          j := i;
        end;
    end; // for
    if j >= 0 then
    begin
      iLocDir := IncludeTrailingPathDelimiter(FVDirMapps.Items[j].LocalDir);
      iRemDirM := FVDirMapps.Items[j].RemoteDir;
      
      if Pos('\', iLocDir) = 1 then
        System.Delete(iLocDir, 1, 1);

      iLocDir := ExtractFilePath(GetModuleFileName) +
        ExcludeTrailingPathDelimiter(iLocDir);

      iRemDir := Copy(iRemDir, Length(iRemDirM) + 1, Length(iRemDir));
      iRemDir := StringReplace(iRemDir, '/', '\', [rfReplaceAll]);

      result := iLocDir + IncludeTrailingPathDelimiter(iRemDir);
    end;
  end;
end;

function TESPVirtualDirMapper.GetModuleFileName: string;
var
  Buffer: array[0..MAX_PATH] of Char;
begin
  SetString(Result, Buffer, Windows.GetModuleFileName(HInstance,
    Buffer, SizeOf(Buffer)));
end;

initialization
finalization
end.

