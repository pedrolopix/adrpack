unit uESPConfig;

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

uses Classes;

type { TESPConfig }
  TESPConfig = class(TPersistent)
  private
    fChanged: boolean;

    fStartAtStartup: boolean;
    fEnableLog: boolean;
    fStartMinimized: boolean;
    fPort: integer;
    fFlushAt: integer;

    procedure SetStartAtStartup(const Value: boolean);
    procedure SetEnableLog(const Value: boolean);
    procedure SetFlushAt(const Value: integer);
    procedure SetPort(const Value: integer);
    procedure SetStartMinimized(const Value: boolean);

  protected

  public
    constructor Create(const aFileName: string = '');

    procedure LoadFromFile(const aFileName: string);
    procedure SaveToFile(const aFileName: string);

  published
    property StartAtStartup: boolean read fStartAtStartup write SetStartAtStartup default false;
    property StartMinimized: boolean read fStartMinimized write SetStartMinimized default false;
    property Port: integer read fPort write SetPort default 8099;
    property EnableLog: boolean read fEnableLog write SetEnableLog default false;
    property FlushAt: integer read fFlushAt write SetFlushAt default 200;

    property Changed: boolean read fChanged;
  end;

implementation

uses INIFiles;

{ TESPConfig }

constructor TESPConfig.Create(const aFileName: string = '');
begin
  fChanged := FALSE;

  if (aFileName <> '') then
    LoadFromFile(aFileName)
  else begin
    fStartAtStartup := FALSE;
    fEnableLog := FALSE;
    fStartMinimized := FALSE;
    fPort := 8099;
    fFlushAt := 200;
  end;
end;

const
  sect_Options = 'Options';

  id_StartAtStartup = 'StartAtStartup';
  id_EnableLog = 'EnableLog';
  id_StartMinimized = 'StartMinimized';
  id_Port = 'Port';
  id_FlushAt = 'FlushAt';

procedure TESPConfig.LoadFromFile(const aFileName: string);
begin
  with TINIFile.Create(aFileName) do try
    fStartAtStartup := ReadBool(sect_Options, id_StartAtStartup, FALSE);
    fEnableLog := ReadBool(sect_Options, id_EnableLog, FALSE);
    fStartMinimized := ReadBool(sect_Options, id_StartMinimized, FALSE);
    fPort := ReadInteger(sect_Options, id_Port, 8099);
    fFlushAt := ReadInteger(sect_Options, id_FlushAt, 200);
  finally
    Free;
  end;

  fChanged := FALSE;
end;

procedure TESPConfig.SaveToFile(const aFileName: string);
begin
  with TINIFile.Create(aFileName) do try
    WriteBool(sect_Options, id_StartAtStartup, fStartAtStartup);
    WriteBool(sect_Options, id_EnableLog, fEnableLog);
    WriteBool(sect_Options, id_StartMinimized, fStartMinimized);
    WriteInteger(sect_Options, id_Port, fPort);
    WriteInteger(sect_Options, id_FlushAt, fFlushAt);
  finally
    Free;
  end;

  fChanged := FALSE;
end;

procedure TESPConfig.SetEnableLog(const Value: boolean);
begin
  if fEnableLog = Value then Exit;
  fEnableLog := Value;
  fChanged := TRUE;
end;

procedure TESPConfig.SetFlushAt(const Value: integer);
begin
  if fFlushAt = Value then Exit;
  fFlushAt := Value;
  fChanged := TRUE;
end;

procedure TESPConfig.SetPort(const Value: integer);
begin
  if fPort = Value then Exit;
  fPort := Value;
  fChanged := TRUE;
end;

procedure TESPConfig.SetStartAtStartup(const Value: boolean);
begin
  if fStartAtStartup = Value then Exit;
  fStartAtStartup := Value;
  fChanged := TRUE;
end;

procedure TESPConfig.SetStartMinimized(const Value: boolean);
begin
  if fStartMinimized = Value then Exit;
  fStartMinimized := Value;
  fChanged := TRUE;
end;

end.

