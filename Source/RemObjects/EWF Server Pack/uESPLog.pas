unit uESPLog;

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

uses Classes, Contnrs;

type
  TLogType = (ltInformation, ltServerAction, ltError, ltClientAction);

const
  LogTypeStr: array[TLogType] of string = ('Information',
    'Server',
    'Error',
    'Client');
type {--------- TESPLogItem ---------}
  TESPLogItem = class
  private
    fSource: string;
    fDetails: string;
    fTimeStamp: TDateTime;
    fLogType: TLogType;

  protected
    constructor Create(aLogType: TLogType; const aSource, aDetails: string);

  public
    property LogType: TLogType read fLogType;
    property Source: string read fSource;
    property Details: string read fDetails;
    property TimeStamp: TDateTime read fTimeStamp;
  end;

  {--------- TESPLog ---------}
  TLogItemEvent = procedure(anItem: TESPLogItem) of object;
  TFormatOutputEvent = procedure(anItem: TESPLogItem; var Text: string) of object;

  TESPLog = class(TComponent)
  private
    fItems: TObjectList;
    fFlushAt: integer;
    fFlushFileName: string;
    fOnFlush: TNotifyEvent;
    fOnNewItem: TLogItemEvent;
    fOnFormatOutputEvent: TFormatOutputEvent;

    function GetItems(Index: integer): TESPLogItem;
    function GetCount: integer;

  protected

  public
    constructor Create(aOwner: TComponent); override;
    destructor Destroy; override;

    procedure SaveToFile(const aFileName: string);

    procedure Flush;

    procedure Add(aLogType: TLogType; const aSource, aDetails: string); reintroduce;
    procedure Clear;

    property Items[Index: integer]: TESPLogItem read GetItems; default;
    property Count: integer read GetCount;

  published
    property FlushFileName: string read fFlushFileName write fFlushFileName;
    property FlushAt: integer read fFlushAt write fFlushAt;

    property OnFlush: TNotifyEvent read fOnFlush write fOnFlush;
    property OnNewItem: TLogItemEvent read fOnNewItem write fOnNewItem;
    property OnFormatOutput: TFormatOutputEvent read fOnFormatOutputEvent write fOnFormatOutputEvent;
  end;

implementation

uses SysUtils, Forms;

{ TESPLogItem }

constructor TESPLogItem.Create(aLogType: TLogType; const aSource,
  aDetails: string);
begin
  inherited Create;

  fTimeStamp := Now;
  fLogType := aLogType;
  fSource := aSource;
  fDetails := aDetails;
end;

{ TESPLog }

constructor TESPLog.Create(aOwner: TComponent);
begin
  inherited;

  fFlushAt := 500;

  fItems := TObjectList.Create;
end;

destructor TESPLog.Destroy;
begin
  if (fItems.Count > 0) then Flush;

  FreeAndNIL(fItems);

  inherited;
end;

procedure TESPLog.Add(aLogType: TLogType; const aSource, aDetails: string);
var
  item: TESPLogItem;
begin
  item := TESPLogItem.Create(aLogType, aSource, aDetails);
  fItems.Add(item);

  if Assigned(fOnNewItem) then fOnNewItem(item);

  if (Count > fFlushAt) then Flush;
end;

procedure TESPLog.Clear;
begin
  fItems.Clear;
end;

procedure TESPLog.Flush;
var
  fname, dir: string;
begin
  fname := ExtractFileName(fFlushFileName);

  if (Trim(fname) = '') then fname := FormatDateTime('YYMMDD', Now) + '.log';

  dir := ExtractFilePath(fname);
  if (dir = '') then dir := ExtractFilePath(Application.ExeName);

  SaveToFile(dir + fname);

  fItems.Clear;

  if Assigned(fOnFlush) then fOnFlush(Self);
end;

function TESPLog.GetCount: integer;
begin
  result := fItems.Count
end;

function TESPLog.GetItems(Index: integer): TESPLogItem;
begin
  result := TESPLogItem(fItems.Items[Index])
end;

procedure TESPLog.SaveToFile(const aFileName: string);
var
  i: integer;
  tf: textfile;
  str: string;
begin
  AssignFile(tf, aFileName);
  try
    if FileExists(aFileName) then
      Append(tf)
    else
      Rewrite(tf);

    for i := 0 to (Count - 1) do begin
      with Items[i] do
        str := Format('%s %s %s - %s', [TimeToStr(Now), LogTypeStr[LogType], Source, Details]);

      if Assigned(fOnFormatOutputEvent) then fOnFormatOutputEvent(Items[i], str);

      Writeln(tf, str);
    end;

  finally
    CloseFile(tf);
  end;
end;

end.



